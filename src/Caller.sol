// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Receiver {
    uint256 public value;
    address public lastSender;
    function set(uint256 next) external {
        value = next;
        lastSender = msg.sender;
    }
}

contract Caller {
    function write(Receiver target, uint256 next) external {
        require(address(target).code.length != 0, "Missing receiver");
        (bool ok,) = address(target).call(abi.encodeCall(Receiver.set, (next)));
        require(ok, "Receiver reverted");
    }
}
