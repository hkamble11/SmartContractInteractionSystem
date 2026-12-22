# Smart Contract Interaction System

A beginner-friendly Solidity project demonstrating inheritance, interfaces, and communication between multiple smart contracts.

## Overview

This project implements a basic banking system with separate Current Account and Saving Account contracts. A BankManager contract interacts with both account contracts through a shared interface.

## Smart Contracts

- **BankAccount:** Base contract managing customer registration, deposits, withdrawals, and balances.
- **CurrentAccount:** Inherits BankAccount and implements minimum balance requirements and transaction fees.
- **SavingAccount:** Inherits BankAccount and explores interest calculation based on time.
- **AccountInterface:** Defines common functions for contract-to-contract interaction.
- **BankManager:** Stores deployed account contract addresses and retrieves customer balances through the interface.

## Concepts Practised

- Solidity inheritance
- Interfaces and implementation
- Function overriding (`virtual` and `override`)
- Contract-to-contract interaction
- Mappings and structures
- Modifiers and access control
- Payable functions
- Ether transfers using `call`
- Timestamp-based calculations
- Constructor initialization

## Technology Stack

- Solidity `^0.8.26`
- Remix IDE / VS Code

## Project Purpose

The goal is to understand how multiple Solidity contracts can be organized, inherit functionality, and communicate with each other using interfaces.

## Status

Learning project — under development.