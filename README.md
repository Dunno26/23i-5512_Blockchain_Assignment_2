
## Project Overview

A **decentralized event ticketing system** built on **Sepolia testnet** using:
- **Solidity** smart contract
- **HTML/CSS/JavaScript** frontend
- **ethers.js** for wallet interaction
- **MetaMask** integration

Users can:
- Book unique tickets
- Prevent double-booking
- View ticket details by ID
- See real-time stats

---

## Smart Contract: `EventTicketRegistry.sol`

### Functions
| Function | Type | Purpose |
|--------|------|--------|
| `bookTicket()` | Write | Books a ticket (ID, event, holder, seat) |
| `getTicket()` | Read | Returns event, holder, and seat |
| `isTicketBooked()` | Read | Checks if ticket exists |
| `getTotalBooked()` | Read | Returns total tickets booked |

### Events
- `TicketBooked(uint256 indexed ticketId, string eventName, string holderName, uint256 seatNumber)`

### Deployment
- **Network:** Sepolia Testnet
- **Address:** `0xD35318A51Ff56a7D6e8ddCc4045d8f52336B008f`
- **Compiler:** Solidity `0.8.20`
- **License:** MIT
- **Etherscan:** [View Contract](https://sepolia.etherscan.io/address/0xD35318A51Ff56a7D6e8ddCc4045d8f52336B008f)

---

## Frontend: `index.html`

- **Single HTML file** with embedded:
  - **CSS** (Cyberpunk neon theme)
  - **JavaScript** (ethers.js + MetaMask)
- **Responsive grid layout**
- **Glassmorphism cards** with hover effects
- **Real-time feedback** with Etherscan links

---

