// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Deposit(address indexed user, uint256 amount, string message);
    event LogValue(uint256 indexed value, string description);
    
    // 存储一些示例数据
    mapping(address => uint256) public balances;
    
    // 触发Transfer事件的函数
    function makeTransfer(address to, uint256 value) external payable {
        require(msg.sender.balance >= value, "Insufficient balance");
        
        // 执行转账逻辑（简化版）
        balances[msg.sender] -= value;
        balances[to] += value;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, to, value);
    }
    
    // 触发Deposit事件的函数
    function deposit(uint256 amount, string memory message) external payable {
        balances[msg.sender] += amount;
        
        // 触发Deposit事件
        emit Deposit(msg.sender, amount, message);
    }
    
    // 触发LogValue事件的函数
    function logValue(uint256 value, string memory description) external {
        // 触发LogValue事件
        emit LogValue(value, description);
    }
    
    // 辅助函数：获取自己的余额
    function getBalance() external view returns (uint256) {
        return balances[msg.sender];
    }
}