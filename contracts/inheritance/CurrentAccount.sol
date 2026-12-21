// SPDX-License-Identifier: MIT

pragma solidity ^0.8.26;

import "./BankAccount.sol";

// Current Account Contract 
contract CurrentAccount is BankAccount {
    
    uint256 public minimumBalance = 1 ether;    
    uint256 public fee = 0.1 ether;
    function deposit() public payable override {
        super.deposit();
    }
    function withdraw(uint amount) public override {
        if(amount + fee <= accounts[msg.sender].balance) {
            if(accounts[msg.sender].balance - amount - fee >= minimumBalance ){
                accounts[msg.sender].balance -= fee;
                bank.balance += fee;
                super.withdraw(amount);
            }else {revert("check teh Balance you need 1 ether ");
            }}else{revert("check teh Balance ");
        }  
    }
}

