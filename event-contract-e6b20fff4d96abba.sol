// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // Define events
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    
    uint256 public value;
    mapping(address => uint256) public balances;
    
    constructor(uint256 initialValue) {
        value = initialValue;
        emit ValueChanged(msg.sender, 0, initialValue);
        emit LogMessage("Contract initialized", block.timestamp);
    }
    
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        
        // Trigger the ValueChanged event
        emit ValueChanged(msg.sender, oldValue, newValue);
        emit LogMessage("Value updated", block.timestamp);
    }
    
    function transfer(address to, uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        balances[msg.sender] -= amount;
        balances[to] += amount;
        
        // Trigger the Transfer event
        emit Transfer(msg.sender, to, amount);
        emit LogMessage("Transfer executed", block.timestamp);
    }
    
    function deposit(uint256 amount) public {
        balances[msg.sender] += amount;
        emit LogMessage("Deposit made", block.timestamp);
    }
}