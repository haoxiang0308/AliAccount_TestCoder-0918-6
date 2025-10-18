// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event UserRegistered(address indexed user, string name);
    event TransferOccurred(address indexed from, address indexed to, uint256 amount);

    uint256 public value;
    mapping(address => string) public userNames;

    constructor() {
        value = 0;
    }

    // 触发ValueChanged事件的函数
    function setValue(uint256 _newValue) public {
        uint256 oldValue = value;
        value = _newValue;
        emit ValueChanged(msg.sender, oldValue, _newValue);
    }

    // 触发UserRegistered事件的函数
    function registerUser(string memory _name) public {
        userNames[msg.sender] = _name;
        emit UserRegistered(msg.sender, _name);
    }

    // 触发TransferOccurred事件的函数
    function transfer(address _to, uint256 _amount) public {
        require(_to != address(0), "Invalid address");
        emit TransferOccurred(msg.sender, _to, _amount);
    }
}