// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PaymentContract {
    address payable public owner;
    uint256 public totalBalance;

    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function to receive Ether
    function deposit() public payable {
        require(msg.value > 0, "Value must be greater than 0");
        totalBalance += msg.value;
    }

    // Another payable function that accepts payment with a message
    function payForService() public payable {
        require(msg.value >= 0.01 ether, "Minimum payment is 0.01 ether");
        totalBalance += msg.value;
    }

    // Function to withdraw funds (only owner)
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        uint256 amount = address(this).balance;
        totalBalance = 0;
        owner.transfer(amount);
    }

    // Function to check contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Fallback function to receive Ether
    fallback() external payable {
        totalBalance += msg.value;
    }

    // Receive function to handle plain Ether transfers
    receive() external payable {
        totalBalance += msg.value;
    }
}