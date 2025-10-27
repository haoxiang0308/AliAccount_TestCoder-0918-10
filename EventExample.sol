// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);

    uint256 public value;

    constructor(uint256 initialValue) {
        value = initialValue;
        emit ValueChanged(msg.sender, 0, initialValue);
    }

    // 修改值并触发事件
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        emit ValueChanged(msg.sender, oldValue, newValue);
    }

    // 触发转账事件
    function makeTransfer(address to, uint256 amount) public {
        emit Transfer(msg.sender, to, amount);
    }

    // 记录日志事件
    function logMessage(string memory message) public {
        emit LogMessage(message, block.timestamp);
    }

    // 获取当前值
    function getValue() public view returns (uint256) {
        return value;
    }
}