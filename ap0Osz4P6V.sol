// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // Define events
    event ValueChanged(address indexed author, uint oldValue, uint newValue);
    event Transfer(address indexed from, address indexed to, uint value);
    event LogMessage(string message, uint timestamp);

    uint public value;

    constructor(uint initialValue) {
        value = initialValue;
        emit ValueChanged(msg.sender, 0, initialValue);
    }

    function updateValue(uint newValue) public {
        uint oldValue = value;
        value = newValue;
        // Trigger the ValueChanged event
        emit ValueChanged(msg.sender, oldValue, newValue);
    }

    function transferValue(address to, uint amount) public {
        // Trigger the Transfer event
        emit Transfer(msg.sender, to, amount);
    }

    function logSomething(string memory message) public {
        // Trigger the LogMessage event
        emit LogMessage(message, block.timestamp);
    }
}