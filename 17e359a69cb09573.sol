// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RandomContract {
    uint256 public balance;

    constructor() {
        balance = 0;
    }

    function deposit() public payable {
        require(msg.value > 0, "Value must be greater than 0");
        balance += msg.value;
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}