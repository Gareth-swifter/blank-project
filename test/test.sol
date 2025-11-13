// SPDX-License-Identifier: MIT
// comment: this is my first smart prokect

pragma solidity ^0.8.20;


// struct
// array
// mapping

contract HelloWorld {
    // bool boolVar = true;
    
    // uint8 uint8Var = 2^8-1;

    // int intVar = 256;

    // bytes32 byte32Var = "Hello World!";
    string strVar = "Hello World";
    // bytes byteVar = '1';

    // fixed fixedVar;

    // address addrVar = 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4;

    // function get() public view returns (uint) {
    // function test() public pure returns (bool) {
    //     return ~int256(0) == int256(-1);
    // }

    struct Info {
        string phrase;
        uint256 id;
        address addr;
    }

    Info[] infos;
    mapping(uint256 => Info) infoMapping;

    function sayHello(uint256 _id) public view returns (string memory) {
        // for(uint256 i = 0; i < infos.length; i++) {
        //     Info memory info = infos[i];
        //     if(info.id == _id) {
        //         return addInfo(info.phrase);
        //     }
        // }
        Info memory _info = infoMapping[_id];
        if (_info.addr != address(0x0)){
            return addInfo(_info.phrase);
        } else {
            return addInfo(strVar);
        }
    }

    function setHelloWorld(string memory newStr, uint256 _id) public {
        Info memory info = Info(newStr, _id, msg.sender);
        // infos.push(info);
        infoMapping[_id] = info;
    }

    function addInfo(string memory helloWorldStr) internal pure returns (string memory) {
        return string.concat(helloWorldStr, " from Frank's contract");
    }

    function testExternalFunction() external pure returns (string memory) {
        return "external function";
    }

    function testPublichFunction() public  pure returns (string memory) {
        return "publich function";
    }

    function testPrivateFunction() private  pure returns (string memory) {
        string memory exStr = testPublichFunction();
        return string.concat("private function", exStr);
    }
}