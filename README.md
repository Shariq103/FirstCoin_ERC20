# FirstCoin (FTC)

FirstCoin is a simple ERC20-like token implemented in Solidity using the Foundry framework.

This project demonstrates how to **build, test, deploy, and verify a token contract from scratch** without relying on full ERC20 library implementations.

---

## Author

Mohd Shariq

This project demonstrates a hands-on approach to smart contract development through **FirstCoin**, a clean and minimal ERC20-like token built, tested, and deployed using Solidity and Foundry.

---

# About This Project

This smart contract project was **built manually from scratch** as a learning exercise to understand how token systems work internally.

Instead of importing complete ERC20 implementations, the core token logic was written in a **simple and clean form** to clearly demonstrate how token mechanisms work under the hood.

The goal of this project is to make the implementation **easy to read, transparent, and educational** for developers who want to understand the core building blocks of fungible tokens.

This project was also used to practice:

- Writing Solidity smart contracts
- Smart contract architecture
- Unit testing with Foundry
- Deployment scripts
- Contract verification on Base Sepolia

---

# Token Details

| Property       | Value                     |
| -------------- | ------------------------- |
| Name           | First Coin                |
| Symbol         | FTC                       |
| Decimals       | 18                        |
| Initial Supply | 10,000 FTC                |
| Maximum Supply | 30,000 FTC                |
| Standard       | ERC20-like implementation |

---

# Smart Contract Features

## Transfers

Token holders can transfer tokens to other addresses.

```
transfer(address to, uint256 amount)
```

---

## Approvals & Allowances

Allows another address to spend tokens on behalf of the owner.

```
approve(address spender, uint256 amount)
transferFrom(address from, address to, uint256 amount)
```

---

## Minting

Only the **contract owner** can mint new tokens.

Conditions:

- Total supply must not exceed the maximum supply.

```
mint(address to, uint256 amount)
```

---

## Burning

Token holders can permanently destroy their tokens.

This reduces the total supply of the token.

```
burn(uint256 amount)
```

---

# Contract Events

The contract emits several events to track token activity:

| Event    | Description                                |
| -------- | ------------------------------------------ |
| Transfer | Emitted when tokens move between addresses |
| Approval | Emitted when an allowance is set           |
| Minted   | Emitted when new tokens are created        |
| Burned   | Emitted when tokens are destroyed          |

---

# Project Structure

```
MyERC20_Project
│
├── src
│   └── FirstCoin.sol
│
├── test
│   └── FirstCoinTest.sol
│
├── script
│   └── DeployFirstCoin.s.sol
│
├── foundry.toml
└── README.md
```

| Folder       | Description                     |
| ------------ | ------------------------------- |
| src          | Smart contract source code      |
| test         | Unit tests written with Foundry |
| script       | Deployment scripts              |
| foundry.toml | Foundry configuration           |

---

# Testing

Tests are written using **Foundry's forge-std testing library**.

The test suite covers:

- Constructor initialization
- Token transfers
- Approval logic
- transferFrom behavior
- Minting permissions
- Maximum supply protection
- Burning tokens
- Revert conditions

Run tests with:

```
forge test -vv
```

---

# Deployment

The contract can be deployed using a Foundry script.

Example command:

```
forge script script/DeployFirstCoin.s.sol \
--rpc-url $BASE_SEPOLIA_RPC_URL \
--account <your-keystore-account> \
--broadcast \
--verify
```

---

# Verified Contract

Network: **Base Sepolia**

Contract Address:

```
0x82397C8D712114E7d940b800bc9FbC89FD5F1F8b
```

Block Explorer:

https://sepolia.basescan.org/address/0x82397C8D712114E7d940b800bc9FbC89FD5F1F8b

---

# Requirements

- Solidity ^0.8.29
- Foundry
- Git

Install Foundry:

```
curl -L https://foundry.paradigm.xyz | bash
foundryup
```

---

# Security Notice

This project was built for **learning and demonstration purposes**.

Before using this code in production environments consider:

- Full ERC20 standard compliance
- Advanced access control
- Security audits
- Gas optimization

---

# Author

Built using **Solidity + Foundry** as part of learning and exploring smart contract development.
