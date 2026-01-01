// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PausablePattern {
    bool public paused;

    modifier whenNotPaused() {
        require(!paused, "Contract paused");
        _;
    }

    function _pause() internal {
        paused = true;
    }

    function _unpause() internal {
        paused = false;
    }
}
