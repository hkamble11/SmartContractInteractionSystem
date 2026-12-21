// SPDX-License-Identifier: MIT

pragma solidity ^0.8.26;

import "./BankAccount.sol";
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

        uint256 interest = (accounts[msg.sender].balance * interestRate * timePassed) / (100 * 365 days);

        return interest;
    }
}