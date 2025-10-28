// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ContractWithEvents {
    // 定义事件
    event ValueUpdated(address indexed user, uint256 oldValue, uint256 newValue, uint256 timestamp);
    event FundsTransferred(address indexed from, address indexed to, uint256 amount);
    event LogAction(string action, address indexed actor);

    uint256 public currentValue;
    mapping(address => uint256) public balances;

    constructor(uint256 initialVal) {
        currentValue = initialVal;
        // 在构造函数中触发事件
        emit ValueUpdated(msg.sender, 0, initialVal, block.timestamp);
    }

    // 更新值的函数，会触发ValueUpdated事件
    function updateValue(uint256 newVal) public {
        uint256 oldVal = currentValue;
        currentValue = newVal;
        
        // 触发事件，将更改记录到区块链上
        emit ValueUpdated(msg.sender, oldVal, newVal, block.timestamp);
    }

    // 模拟转账函数，触发FundsTransferred事件
    function transferFunds(address recipient, uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        balances[msg.sender] -= amount;
        balances[recipient] += amount;
        
        // 触发转账事件
        emit FundsTransferred(msg.sender, recipient, amount);
    }

    // 记录操作的函数，触发LogAction事件
    function performAction(string memory action) public {
        emit LogAction(action, msg.sender);
    }

    // 存入资金
    function deposit(uint256 amount) public {
        balances[msg.sender] += amount;
        emit LogAction("Deposit", msg.sender);
    }
}