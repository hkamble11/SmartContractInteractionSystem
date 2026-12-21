// SPDX-License-Identifier: MIT

pragma solidity ^0.8.26;


contract BankAccount {
     // Struct 
    struct Account {
        uint256 balance;
        bool isActive;
        uint256 depositTime;
    }
    // --- ---
    address public bankOwner;
    struct Bank {
        address owner;
        string bankName;
        uint256 balance;
    }
    Bank public bank;
    // Map
    mapping(address => Account) public accounts;

    // Modifier
    modifier onlyRegistered() {
        require(accounts[msg.sender].isActive, "Account not registered");
    _;
    }
    // Constructor 
    constructor () {
        bankOwner = msg.sender;
    }
    // Fucntions 
    function createBAnkDetails(string memory _bankName) external {
        require(bankOwner == msg.sender, "You ar no the owner");
        require(bytes(_bankName).length > 0, "Bank name required");
        bank.owner = bankOwner;
        bank.bankName = _bankName;
    }
    // Create Account ---
    function createAccount() external {
        require(!accounts[msg.sender].isActive, "Already have account");
        accounts[msg.sender] = Account(0, true, 0);       
    }
    // Deposit --- 
    function deposit() public payable virtual onlyRegistered{
        if(msg.value <= 0) {revert("Amount must be Greatr then zero");}
        accounts[msg.sender].balance += msg.value;

        accounts[msg.sender].depositTime = block.timestamp;
    }

    // withdrawl ----
    function withdraw(uint amount) public virtual onlyRegistered {
        require(amount <=  accounts[msg.sender].balance, "Insufficient balance");
        require(amount > 0, "More then zero nned to enter");
        
        accounts[msg.sender].balance -= amount;
        
        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "Transfer Failed");

    }

    // checkBalance
    function checkBalance() external view onlyRegistered returns(uint) {
        return accounts[msg.sender].balance;
    }
}

