// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;

contract Counter {
    uint256 private count;

    event Incremented(address indexed who, uint256 newValue);
    event Decremented(address indexed who, uint256 newValue);
    event Reset(address indexed who);

    function get() external view returns (uint256) {
        return count;
    }

    function inc() external {
        count += 1;
        emit Incremented(msg.sender, count);
    }

    function dec() external {
        require(count > 0, "Counter: underflow");
        count -= 1;
        emit Decremented(msg.sender, count);
    }

    function reset() external {
        count = 0;
        emit Reset(msg.sender);
    }
}
