// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PaymentContract {
    address payable public owner;
    uint256 public totalBalance;

    // Event to emit when funds are received
    event PaymentReceived(address sender, uint256 amount);
    event FundsWithdrawn(address receiver, uint256 amount);

    // Constructor to set the owner
    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function to receive Ether
    function pay() public payable {
        require(msg.value > 0, "Amount must be greater than 0");
        
        totalBalance += msg.value;
        
        emit PaymentReceived(msg.sender, msg.value);
    }

    // Alternative payable fallback function
    fallback() external payable {
        pay();
    }

    // Function to withdraw funds - only owner can call
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        require(address(this).balance > 0, "No funds to withdraw");
        
        uint256 amount = address(this).balance;
        totalBalance = 0;
        
        (bool success, ) = owner.call{value: amount}("");
        require(success, "Transfer failed");
        
        emit FundsWithdrawn(owner, amount);
    }

    // Function to get contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Function to get owner
    function getOwner() public view returns (address) {
        return owner;
    }
}