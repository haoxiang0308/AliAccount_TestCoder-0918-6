// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event LogMessage(string message, uint256 timestamp);

    // 合约所有者
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    // 触发Transfer事件的函数
    function makeTransfer(address to, uint256 value) public {
        require(to != address(0), "Invalid address");
        emit Transfer(msg.sender, to, value);
        
        // 触发另一个事件
        emit LogMessage("Transfer executed", block.timestamp);
    }

    // 触发Approval事件的函数
    function approve(address spender, uint256 value) public {
        emit Approval(msg.sender, spender, value);
        
        // 触发另一个事件
        emit LogMessage("Approval executed", block.timestamp);
    }

    // 触发自定义事件的函数
    function logCustomMessage(string memory message) public {
        emit LogMessage(message, block.timestamp);
    }
}