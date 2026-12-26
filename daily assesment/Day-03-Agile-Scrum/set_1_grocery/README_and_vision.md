# Day 3 – Set 1: Online Grocery Delivery Application

## 1. Product Vision Statement
> **For** busy urban and suburban households of our regional supermarket chain  
> **Who** need fresh groceries delivered accurately and quickly without visiting the store,  
> **The** *FreshCart Grocery Delivery App*  
> **Is a** mobile and web ordering platform  
> **That** lets customers browse live store inventory, check out effortlessly, and track deliveries in real time.  
> **Unlike** phone orders or walk-in shopping,  
> **Our product** guarantees transparent pricing, slot-based fulfillment, and live order visibility from aisle to doorstep.

---

## 2. Scrum Roles & One Anti-Pattern Each

| Scrum Role | Accountability | Anti-Pattern to Avoid |
|---|---|---|
| **Product Owner (PO)** | Maximizes product value, manages and orders the Product Backlog, defines clear acceptance criteria and vision. | **Anti-pattern – "Feature Factory / Proxy PO":** Acting only as a ticket-taker for stakeholders without saying *no* or prioritizing by value, or changing sprint scope mid-sprint. |
| **Scrum Master (SM)** | Coaches the team on Scrum, removes impediments, facilitates events, protects the team from interruptions. | **Anti-pattern – "Taskmaster / Mini-PM":** Assigning tasks to developers in Daily Scrum, tracking individual hours, or turning Scrum ceremonies into status-report meetings. |
| **Developers** | Cross-functional team that creates a usable, Done Increment every Sprint, owns estimation and technical quality. | **Anti-pattern – "Siloed Handoffs":** Working strictly in isolated layers (e.g., backend dev waits for DB dev, QA tests only at the end) instead of swarming to finish vertical stories. |

---

## 3. Epics & User Stories (12 Stories across 3 Epics)
- **Epic 1:** Browse and Search (`GRC-1` to `GRC-4`)
- **Epic 2:** Cart and Checkout (`GRC-5` to `GRC-8`)
- **Epic 3:** Delivery Tracking (`GRC-9` to `GRC-12`)

See [`backlog.csv`](./backlog.csv) for the full JIRA-ready table with MoSCoW priority, Fibonacci story points, and status.

---

## 4. INVEST Audit & Rewrites (Minimum 2)

| Story | I | N | V | E | S | T | Status |
|---|---|---|---|---|---|---|---|
| GRC-1 (Category browse) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| GRC-2 (Keyword search) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| GRC-3 (Filter & sort) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| GRC-4 (Product details) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| GRC-5 (Add/update cart) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| GRC-6 (Checkout & pay) | ⚠️ | ✅ | ✅ | ❌ | ❌ | ⚠️ | **Fail → Rewrite** |
| GRC-7 (Delivery slot) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| GRC-8 (Promo code) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| GRC-9 (Order status) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| GRC-10 (Live rider map) | ✅ | ✅ | ✅ | ✅ | ✅ | ⚠️ | **Fail → Rewrite** |
| GRC-11 (SMS/push alerts) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |
| GRC-12 (Rate delivery) | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | Pass |

### Rewrites
1. **GRC-6 (Failed: Too large / not Small or Estimable)**
   - *Before:* "As a shopper, I want to complete checkout with address, delivery slot, promo code, and payment so that I get my groceries."
   - *After:* "As a shopper, I want to place an order using my saved address and a supported payment method (UPI/card/COD) so that my order is confirmed in under 1 minute." (Slot selection & promo codes split into `GRC-7` and `GRC-8`.)
2. **GRC-10 (Failed: Not Testable)**
   - *Before:* "As a shopper, I want to track my delivery driver accurately so that I know when they arrive."
   - *After:* "As a shopper, I want to see the driver's live map pin refreshed every 15 seconds with an ETA window (±5 minutes) once the order status is *Out for Delivery*, so that I can be available at my door."

---

## 5. Gherkin Acceptance Criteria (5 Stories, Including Negative Scenario)

1. **GRC-2 – Keyword Search**
   ```gherkin
   Scenario: Valid keyword search returns matching products
     Given I am on the FreshCart home screen
     When I search for "milk"
     Then I see all in-stock products whose name or tag contains "milk"
     And out-of-stock items are clearly marked "Unavailable"
   ```
2. **GRC-5 – Add / Update Cart**
   ```gherkin
   Scenario: Update quantity in cart recalculates subtotal
     Given I have 1 pack of "Organic Eggs" priced at Rs. 90 in my cart
     When I increase the quantity to 3
     Then the cart shows quantity 3 and updates the line subtotal to Rs. 270
   ```
3. **GRC-6 – Checkout & Payment (Negative Scenario)**
   ```gherkin
   Scenario: Payment declined prevents order confirmation
     Given I have valid items in my cart and selected a delivery slot
     When I submit payment with a declined card
     Then no order is created in "Confirmed" status
     And I see the message "Payment failed. Please retry or choose another payment method."
     And my cart items remain intact
   ```
4. **GRC-8 – Apply Promo Code**
   ```gherkin
   Scenario: Valid promo code applies discount
     Given my cart total is Rs. 600 and minimum spend for "FRESH50" is Rs. 500
     When I apply promo code "FRESH50"
     Then Rs. 50 is deducted from the payable total
   ```
5. **GRC-11 – Delivery Status Alerts**
   ```gherkin
   Scenario: Push notification sent on dispatch
     Given my order status changes from "Packed" to "Out for Delivery"
     When the dispatch event is recorded
     Then a push notification containing my order ID and ETA is delivered within 30 seconds
   ```

---

## 6. Planning Poker Estimation & Reference Story Rationale

- **Reference Story Chosen:** `GRC-5` (Add/update/remove items in cart) = **3 Story Points**.
  - *Why:* It touches UI, API, and cart state persistence—well-understood by every developer with low uncertainty—making it the ideal baseline to size smaller (`1–2`) and larger (`5–8`) stories relatively.
- **Scale Used:** Fibonacci (`1, 2, 3, 5, 8, 13`).
- **Total Backlog Size:** `2+2+3+2+3+5+3+3+3+5+3+2 = 36` Story Points.

---

## 7. Definition of Ready (DoR) & Definition of Done (DoD)

### Definition of Ready (DoR)
- Story follows *"As a / I want / So that"* format and links to an Epic.
- Passes the INVEST checklist.
- At least one positive and one negative Gherkin acceptance criterion are attached.
- Dependencies and UI/API contracts are identified.
- Estimated in Fibonacci story points by the team during refinement.

### Definition of Done (DoD)
- Code is peer-reviewed and merged to `main` via pull request.
- Unit and integration tests pass with no regressions.
- All Gherkin acceptance criteria are verified in staging.
- No critical/high defects remain open.
- Product Owner accepts the story in Sprint Review.
- Documentation / API specs are updated.
