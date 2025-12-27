![alt text](<Screenshot 2025-12-27 at 3.31.51 PM.png>)

# Decentralized Lending Protocol (Move | Aptos)

A minimal **decentralized lending smart contract** written in **Move** for the **Aptos blockchain**, featuring a simple **interest-rate negotiation agent**.

This project is designed to demonstrate **basic smart contract structure and logic**, not full production-grade lending mechanics.

---

## 📌 Overview
- Built using the **Move programming language**
- Designed for the **Aptos blockchain**
- Implements a simple on-chain lending pool
- Includes a lightweight interest-rate negotiation mechanism
- Limited to **two core functions** for clarity and simplicity

---

## 🧠 Core Concept
When a lender supplies liquidity to the pool, they may propose a **lower interest rate**.  
If the proposed rate is more favorable than the current rate, the pool **updates its interest rate automatically**.

This behavior simulates a basic **negotiation agent** within a decentralized lending protocol.

---

## 🧩 Smart Contract Components

### Module
```
MyModule::DecentralizedLending
```

### Structs

#### `LoanPool`
- `total_liquidity`: Total funds deposited into the pool
- `interest_rate`: Current negotiated interest rate

---

## ⚙️ Functions

### `create_pool`
Creates a new lending pool with an initial interest rate.

**Parameters:**
- `owner`: Signer creating the pool
- `interest_rate`: Initial interest rate for lending

---

### `lend_with_negotiation`
Allows a lender to deposit funds into the pool and propose a new interest rate.

**Parameters:**
- `lender`: Signer providing liquidity
- `pool_owner`: Address of the pool owner
- `amount`: Amount of tokens to lend
- `proposed_rate`: Proposed interest rate

---

## 🚧 Limitations
- No borrowing or repayment logic
- No collateral or liquidation mechanism
- Simplified negotiation logic
- No access control or input validation
- Not audited for security

---

## ⚠️ Disclaimer
This project is provided **for educational and demonstration purposes only**.

While the contract may compile successfully, it is **not suitable for production use** without:
- Additional features
- Thorough testing
- Independent security audits

---

## 📄 License
MIT License
