# Day 3 – Set 3: Hospital Appointment Booking Application

## 1. Product Vision Statement
> **For** patients and doctors of our multi-speciality hospital group  
> **Who** need fast, reliable scheduling with minimal phone queues and no-shows,  
> **The** *CareSlot Hospital App*  
> **Is a** mobile application  
> **That** lets patients book, reschedule, and cancel doctor appointments while receiving automated reminders and enabling doctors to manage their schedules.  
> **Unlike** manual call-center bookings,  
> **Our product** prevents double-booking, cuts missed appointments through timely reminders, and keeps clinician calendars accurate in real time.

---

## 2. Stakeholder-to-Scrum Role Mapping

| Stakeholder | Mapped Role | Key Responsibility |
|---|---|---|
| Hospital Operations Manager | **Product Owner** | Owns backlog priority, balances patient UX vs clinic throughput. |
| Agile Delivery Coach | **Scrum Master** | Facilitates Scrum events, resolves blockers, coaches team. |
| Mobile, Backend, QA & DevOps Engineers | **Developers** | Build, test, and release working increments every Sprint. |
| Patients | **Customer** | End-users who search doctors, book/reschedule/cancel, receive reminders. |
| Doctors & Reception Staff | **Customer (Internal)** | Manage schedules, mark leave/slots, rely on accurate bookings. |

---

## 3. INVEST Review & Rewrites (Independent / Testable)

| Story | Issue Found | Rewrite |
|---|---|---|
| **HSP-2 (Book slot)** | Originally depended on payment gateway story being finished first (failed **Independent**). | Rewrote to confirm the appointment immediately with *Pay at Hospital* option so booking works independently of online payment. |
| **HSP-8 (Reminders)** | Originally stated *"send helpful reminders so patients don't forget"* (failed **Testable**). | Rewrote to *"send a push/SMS reminder 24 hours and 2 hours before the appointment containing doctor name, department, and slot time."* |

---

## 4. Gherkin Acceptance Criteria – Booking & Cancellation

```gherkin
Feature: Appointment Booking and Cancellation

  Scenario: Successful appointment booking
    Given Dr. Rao has an available slot on "2026-10-20" at "10:30"
    When I select the slot and tap "Confirm Booking"
    Then the appointment is saved with status "Confirmed"
    And the "10:30" slot is immediately hidden from other patients

  Scenario: Slot already taken (Negative / Concurrency Case)
    Given another patient just booked Dr. Rao's "2026-10-20 10:30" slot
    When I tap "Confirm Booking" for the same slot
    Then my booking is rejected with message "This slot was just taken. Please pick another time."
    And the screen refreshes to show remaining available slots

  Scenario: Cancel appointment frees the slot
    Given I have a confirmed appointment on "2026-10-20" at "10:30"
    When I tap "Cancel Appointment" and confirm
    Then the appointment status changes to "Cancelled"
    And Dr. Rao's "10:30" slot becomes available for other patients immediately
```

---

## 5. Business Value vs Effort & Story Points vs Hours

### Value vs Effort Priority Matrix
- **Quick Wins (High Value, Low Effort → Do First):** `HSP-1` (Search doctors), `HSP-2` (Book slot), `HSP-5` (Cancel appointment), `HSP-10` (Doctor availability view).
- **Big Bets (High Value, High Effort → Plan Carefully):** `HSP-3` (Prevent double-booking concurrency lock), `HSP-6` (Reschedule atomically), `HSP-8` (24h/2h reminders).
- **Fill-ins (Low/Med Value, Low Effort → Later):** `HSP-4` (Booking history), `HSP-9` (Snooze/opt-out reminder).

### Why a Story Point ≠ an Hour
- **Story Points** measure **relative effort, complexity, and uncertainty** (comparing a story to a known reference story like `HSP-2 = 3 pts`).
- **Hours** measure **wall-clock time**, which varies wildly between a senior and junior developer.
- Using points prevents misleading hour-based commitments and lets the team track real **velocity** across Sprints.

---

## 6. Definition of Ready (DoR) & Definition of Done (DoD) — 6+ Items Each

### Definition of Ready (DoR)
1. Story is written in *"As a / I want / So that"* format and linked to an Epic.
2. Passes the INVEST checklist (independent, small, testable).
3. Positive and negative Gherkin acceptance criteria are documented.
4. UI wireframes or API contract notes are attached.
5. External dependencies (SMS gateway, auth) are identified and cleared.
6. Estimated in Fibonacci story points via Planning Poker by the team.

### Definition of Done (DoD)
1. Code is peer-reviewed via pull request and merged to `main`.
2. Automated unit and integration tests pass in CI.
3. All Gherkin acceptance criteria (including *slot already taken*) pass in staging.
4. No critical or high-severity defects remain open.
5. Security, privacy, and accessibility checks are completed.
6. Release notes / API documentation updated and Product Owner accepts the story.
