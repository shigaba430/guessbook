#Decentralized Guestbook on Stacks

A decentralized **Guestbook Smart Contract** built with **Clarity** and deployed on the **Stacks blockchain**.  
This contract allows users to **sign the guestbook, update or clear their messages**, and view all participants’ signatures — all securely stored on-chain.

---

Features

- ✍️ **Sign Guestbook** — Add your personalized on-chain message.
- 🕒 **Timestamped Entries** — Each message includes the block height when it was written.
- 🔁 **Update or Clear Message** — Modify or delete your signature anytime.
- 👀 **Read Messages** — View your or other users' messages.
- 👥 **List of Signers** — Retrieve all registered signers.
- 📊 **Contract Stats** — View total signers and contract activity info.

---

Smart Contract Overview

This project demonstrates **data storage, user interaction, and map usage** in Clarity.  
It’s ideal for beginners who want to learn how to build user-interactive smart contracts on the Stacks blockchain using **Clarinet**.

### Key Functions

| Function | Type | Description |
|-----------|------|-------------|
| `sign` | Public | Adds or updates a message for the current user. |
| `get-signature` | Read-only | Retrieves a user’s message and timestamp. |
| `update-signature` | Public | Updates an existing signature message. |
| `clear-signature` | Public | Deletes the user’s message. |
| `get-total-signatures` | Read-only | Returns total number of users who have signed. |
| `list-signers` | Read-only | Lists all users who have signed. |
| `is-signed?` | Read-only | Checks whether a user has signed. |
| `get-contract-stats` | Read-only | Returns summary stats (total signers, latest block). |


