// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import { HelloWorld } from "./test.sol";
// import { HelloWorld } from "https://github.com/smartcontractkit/Web3_tutorial_Chinese/blob/main/lesson-2/HelloWorld.sol";

contract HellowWorldFactory {
    HelloWorld hw;

    HelloWorld[] hws;

    function createHelloWorld() public {
        hw = new HelloWorld();
        hws.push(hw);
    }

    function getHelloWorldByIndex(uint256 _index) public view returns (HelloWorld) {
        return hws[_index];
    }

    function callSayHelloFromFactory(uint256 _index, uint256 _id) 
        public  
        view 
        returns (string memory) {
            return hws[_index].sayHello(_id);
    } 

    function callSetHelloFromFactory(uint256 _index, string memory newStr, uint256 _id) public {
        hws[_index].setHelloWorld(newStr, _id);
    }
}