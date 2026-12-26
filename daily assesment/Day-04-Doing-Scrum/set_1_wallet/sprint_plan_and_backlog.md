# Day 4 – Set 1: Digital Wallet – Sprint Plan & Backlog

## 1. Velocity Calculation
- Previous 3 Sprint velocities: **21, 24, 23** Story Points
- Sum: `21 + 24 + 23 = 68`
- Average Velocity: `68 / 3 = 22.67` Story Points
- **Committed Sprint Capacity:** **22 Story Points** (rounded down conservatively so the team maintains a slight buffer for mid-sprint risk and leaves zero half-done work).

## 2. Measurable Sprint Goal
> Deliver core peer-to-peer wallet transfers, instant balance updates, and transaction receipts so **100% of test transfers complete in under 3 seconds** with accurate ledger reconciliation by the end of Sprint 4.

## 3. Selected Sprint Backlog (22 Story Points)

| Key | User Story | Priority | Points | Status (Start) |
|---|---|---|---|---|
| `WAL-1` | As a user, I want to add money to my wallet via UPI/card so I can fund transfers. | Must | 3 | To Do |
| `WAL-2` | As a user, I want to send money to another wallet user by phone number. | Must | 5 | To Do |
| `WAL-3` | As a user, I want my wallet balance to update atomically after each transfer. | Must | 5 | To Do |
| `WAL-4` | As a user, I want a downloadable transaction receipt after a transfer. | Should | 3 | To Do |
| `WAL-5` | As a user, I want to filter my transaction history by date range. | Should | 3 | To Do |
| `WAL-6` | As a user, I want to set a custom wallet nickname/avatar. | Could | 3 | To Do |
| **Total** | | | **22** | |

## 4. Task Hour Breakdown (3 Selected Stories)

### `WAL-1` – Add Money to Wallet (3 pts = 14 hrs)
- Design UPI/card top-up UI screen: `3 hrs`
- Implement `/api/wallet/topup` endpoint & validation: `4 hrs`
- Integrate mock payment callback handler: `3 hrs`
- Write unit & integration tests: `3 hrs`
- Code review & staging check: `1 hr`

### `WAL-2` – Send Money by Phone Number (5 pts = 24 hrs)
- Build recipient lookup & transfer form UI: `5 hrs`
- Implement transfer validation (balance, self-transfer block): `6 hrs`
- Implement idempotency key handling: `4 hrs`
- Automated API & UI tests (incl. insufficient balance): `6 hrs`
- Code review & documentation: `3 hrs`

### `WAL-3` – Atomic Balance Update (5 pts = 22 hrs)
- Implement DB transaction with row-level lock: `6 hrs`
- Add ledger debit/credit audit rows: `5 hrs`
- Concurrency stress test (double-spend simulation): `6 hrs`
- Peer review & PR merge: `3 hrs`
- Staging verification: `2 hrs`
