// SPDX-License-Identifier: MIT
// comment: this is my first smart prokect

pragma solidity ^0.8.20;

contract SimpleStorage {
    uint storedData;

    function set(uint x) public {
        storedData = x;
    }

    function get() public view returns (uint) {
        return storedData;
    }

}