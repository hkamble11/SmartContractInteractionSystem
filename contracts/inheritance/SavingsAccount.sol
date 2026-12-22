// SPDX-License-Identifier: MIT

pragma solidity ^0.8.26;

import "./BankAccount.sol";
import "../libraries/BankUtils.sol";
contract SavingAccount is BankAccount {

    uint256 public interestRate = 5;

    // Deposit
    function deposit() public payable override {
        super.deposit();
    }

    // Withdraw
    function withdraw(uint amount) public override {
        super.withdraw(amount);
    }

    // Calculate interest
    function getInterestRate() public view returns (uint256) {
        uint256 timePassed = block.timestamp - accounts[msg.sender].depositTime;
      return BankUtils.calculateInterest(accounts[msg.sender].balance, interestRate, timePassed);

    }
}