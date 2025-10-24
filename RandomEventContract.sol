// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // 定义多个不同类型的事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogInfo(string message, uint256 timestamp);
    event UserAction(address indexed user, string action, uint256 amount);

    mapping(address => uint256) public balances;

    constructor() {
        balances[msg.sender] = 1000;
    }

    // 触发Transfer事件的函数
    function transfer(address to, uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        balances[msg.sender] -= amount;
        balances[to] += amount;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, to, amount);
    }

    // 触发LogInfo事件的函数
    function logMessage(string memory message) public {
        emit LogInfo(message, block.timestamp);
    }

    // 触发UserAction事件的函数
    function performAction(string memory action, uint256 amount) public {
        emit UserAction(msg.sender, action, amount);
    }
}