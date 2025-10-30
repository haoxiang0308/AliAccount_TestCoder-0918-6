// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BalanceMapping {
    // Mapping to store balances for addresses
    mapping(address => uint256) public balances;
    
    // Optional: mapping to store multiple balances per address (for more complex scenarios)
    mapping(address => mapping(uint256 => uint256)) public multiBalances;

    // Function to set a balance for an address
    function setBalance(address _addr, uint256 _balance) public {
        balances[_addr] = _balance;
    }

    // Function to get the balance of an address
    function getBalance(address _addr) public view returns (uint256) {
        return balances[_addr];
    }

    // Function to increase balance
    function increaseBalance(address _addr, uint256 _amount) public {
        balances[_addr] += _amount;
    }

    // Function to decrease balance
    function decreaseBalance(address _addr, uint256 _amount) public {
        require(balances[_addr] >= _amount, "Insufficient balance");
        balances[_addr] -= _amount;
    }
    
    // Function to set balance in multiBalances mapping
    function setMultiBalance(address _addr, uint256 _id, uint256 _balance) public {
        multiBalances[_addr][_id] = _balance;
    }
    
    // Function to get balance from multiBalances mapping
    function getMultiBalance(address _addr, uint256 _id) public view returns (uint256) {
        return multiBalances[_addr][_id];
    }
}