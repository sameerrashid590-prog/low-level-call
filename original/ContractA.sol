// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ContractA {
    uint256 public number;
    address public sender;
    address public contractAddress;

    function useCall(address _target, uint256 _number) public {
        (bool success, ) = _target.call(
            abi.encodeWithSignature(
                "setNumber(uint256)", _number
            )
        );

        require(success, "Call failed");
    }

    function useDelegateCall(address _target, uint256 _number) public {
        (bool success, ) = _target.delegatecall(
            abi.encodeWithSignature(
                "setNumber(uint256)", _number
            )
        );

        require(success, "Delegatecall failed");
    }

    function useStaticCall(address _target) 
        public view returns (uint256)
    {
        (bool success, bytes memory data) = _target.staticcall(
            abi.encodeWithSignature("number()")
        );

        require(success, "Staticcall failed");

        return abi.decode(data, (uint256));
    }
}
