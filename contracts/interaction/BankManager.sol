// SPDX-License-Identifier: MIT

pragma solidity ^0.8.26;

import "./AccountInterface.sol";

contract BankManager {

    address public currentAccount;
    address public savingAccount;

    constructor(address _currentAccount, address _savingAccount) {
    currentAccount = _currentAccount;
    savingAccount = _savingAccount;
    }



    //
   function checkCurrentAccountBalance(address customer) external view returns (uint256) {
    AccountInterface account = AccountInterface(currentAccount);
    return account.checkBalance(customer);
}

    function checkSavingAccountBalance(address customer) external view returns (uint256) {
    AccountInterface account = AccountInterface(savingAccount);
    return account.checkBalance(customer);
}

}   