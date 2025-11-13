// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

// 1. 创建一个收款函数
// 2. 记录投资人并且查看
// 3. 在锁定期内，达到目标值，生成商可以提款
// 4. 在锁定期内，没有达到目标值，投资人可以退款

// payable 表名这个函数可以接收主网上的原生通证（native token），比如ETH
contract FundMe {
    mapping (address => uint256) public fundersToAmount;

    uint256 constant MINIMUM_VALUE = 1 * 10 ** 18; //USD

    AggregatorV3Interface internal dataFeed;

    uint256 constant TARGET = 2 * 10 ** 18;

    address public owner;

    // 构造函数
    constructor() {
        /**
        * Network: Sepolia
        * Aggregator: ETH/USD
        * Address: 0x694AA1769357215DE4FAC081bf1f309aDC325306
        */
        dataFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
        owner = msg.sender;
    }

    function fund() external payable {
        require(convertEthToUsd(msg.value) >= MINIMUM_VALUE, "Send more ETH");
        fundersToAmount[msg.sender] = msg.value;
    }

    /**
    * Returns the latest answer.
    */
    function getChainlinkDataFeedLatestAnswer() public view returns (int256) {
        // prettier-ignore
        (
        /* uint80 roundId */
        ,
        int256 answer,
        /*uint256 startedAt*/
        ,
        /*uint256 updatedAt*/
        ,
        /*uint80 answeredInRound*/
        ) = dataFeed.latestRoundData();
        return answer;
    }

    function convertEthToUsd(uint256 ethAmount) internal view returns(uint256) {
        // (ETH amouont) * (ETH price) = (ETH value)
        uint256 ethPrice = uint256(getChainlinkDataFeedLatestAnswer());
        return ethAmount * ethPrice / (10 ** 8);
    }

    function transferOwnership(address newOwner) public {
        require(msg.sender == owner, "this function can only be called by owner");
        owner = newOwner;
    }

    function getFund() external {
        require(convertEthToUsd(address(this).balance/* wei */) >= TARGET, "Target is not reached");
        require(msg.sender == owner, "this function can only be called by owner");
        // transfer: 纯转账，transfer ETH and revert if tx failed
        // - addr.transfer(value)
        payable(msg.sender).transfer(address(this).balance);
        // send: 纯转账
        // call: 转账过程中调用一个函数或者写一些数据，官方建议
    }

}