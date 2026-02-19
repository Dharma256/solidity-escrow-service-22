// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Solidity_Escrow_Service_22
/// @notice A (2, 3) Stake smart contract for solidity-escrow-service-22
/// @author Generated for Dharma256
contract Solidity_Escrow_Service_22 {
    string public constant NAME = "Solidity_Escrow_Service_22";
    string public constant VERSION = "1.0.0";
    address public owner;

    event Initialized(address indexed owner);
    event StakeOccurred(address indexed user, uint256 value);

    constructor() {
        owner = msg.sender;
        emit Initialized(owner);
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not authorized");
        _;
    }

    function Stake(uint256 value) external {
        emit StakeOccurred(msg.sender, value);
    }

    function withdraw() external onlyOwner {
        payable(owner).transfer(address(this).balance);
    }

    receive() external payable {}
}
