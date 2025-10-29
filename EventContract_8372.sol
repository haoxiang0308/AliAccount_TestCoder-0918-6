// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    event ValueChanged(address indexed changer, uint256 oldValue, uint256 newValue);

    uint256 public value;
    address public owner;

    constructor() {
        owner = msg.sender;
        value = 0;
    }

    // 触发Transfer事件的函数
    function sendTokens(address _to, uint256 _amount) public {
        require(_to != address(0), "Invalid address");
        emit Transfer(msg.sender, _to, _amount);
    }

    // 触发LogMessage事件的函数
    function logSomething(string memory _message) public {
        emit LogMessage(_message, block.timestamp);
    }

    // 触发ValueChanged事件的函数
    function setValue(uint256 _newValue) public {
        uint256 oldValue = value;
        value = _newValue;
        emit ValueChanged(msg.sender, oldValue, _newValue);
    }
}