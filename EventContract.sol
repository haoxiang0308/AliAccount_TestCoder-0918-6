// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // Define events
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    
    // State variables
    mapping(address => uint256) public balances;
    mapping(address => mapping(address => uint256)) public allowances;
    
    constructor() {
        balances[msg.sender] = 1000;
    }
    
    // Function that triggers events
    function transfer(address _to, uint256 _value) public {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // Trigger the Transfer event
        emit Transfer(msg.sender, _to, _value);
        
        // Trigger a LogMessage event
        emit LogMessage("Transfer executed", block.timestamp);
    }
    
    function approve(address _spender, uint256 _value) public {
        allowances[msg.sender][_spender] = _value;
        
        // Trigger the Approval event
        emit Approval(msg.sender, _spender, _value);
    }
    
    function transferFrom(address _from, address _to, uint256 _value) public {
        require(allowances[_from][msg.sender] >= _value, "Allowance exceeded");
        require(balances[_from] >= _value, "Insufficient balance");
        
        balances[_from] -= _value;
        balances[_to] += _value;
        allowances[_from][msg.sender] -= _value;
        
        // Trigger the Transfer event
        emit Transfer(_from, _to, _value);
        
        // Trigger a LogMessage event
        emit LogMessage("TransferFrom executed", block.timestamp);
    }
}