// SPDX-License-Identifier: MIT

pragma solidity ^0.8.26;

library BankUtils{
    // 
    function isValidAmount(uint256 amount) internal pure returns (bool) {
    return amount > 0;
}
function calculateInterest(
    uint256 balance,
    uint256 rate,
    uint256 time
) internal pure returns (uint256) {
    return (balance * rate * time) / (100 * 365 days);
}
}