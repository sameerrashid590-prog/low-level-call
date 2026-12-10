// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ContractB {
    uint256 public number;
    address public sender;
    address public contractAddress;

    function setNumber(uint256 _number) public {
        number = _number;
        sender = msg.sender;
        contractAddress = address(this);
    }
}
