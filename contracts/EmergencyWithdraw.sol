// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/*
 * Emergency withdraw pattern.
 * Used in DeFi contracts to protect funds.
 */

contract EmergencyWithdraw {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    function emergencyWithdrawETH() external onlyOwner {
        payable(owner).transfer(address(this).balance);
    }

    receive() external payable {}
}
