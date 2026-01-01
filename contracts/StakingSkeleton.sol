// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/*
 * Skeleton staking contract for architecture reference only.
 */

contract StakingSkeleton {
    mapping(address => uint256) public stakedAmount;

    event Staked(address indexed user, uint256 amount);
    event Unstaked(address indexed user, uint256 amount);

    function stake(uint256 amount) external {
        require(amount > 0, "Zero amount");
        stakedAmount[msg.sender] += amount;
        emit Staked(msg.sender, amount);
    }

    function unstake(uint256 amount) external {
        require(stakedAmount[msg.sender] >= amount, "Not enough stake");
        stakedAmount[msg.sender] -= amount;
        emit Unstaked(msg.sender, amount);
    }
}
