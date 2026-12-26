# Day 3 – Set 2: Insurance Claims Portal

## 1. Product Vision Statement
> **For** policyholders of our insurance company  
> **Who** need a transparent, stress-free way to submit claims and follow payouts,  
> **The** *ClaimEase Self-Service Portal*  
> **Is a** web portal  
> **That** enables customers to lodge claims, securely upload supporting documents, and track settlement status end-to-end.  
> **Unlike** email threads and branch visits,  
> **Our product** reduces claim turnaround time through guided forms, instant validation, and proactive status notifications.

---

## 2. Waterfall vs Agile Comparison (Why Agile Suits This Programme)

| Dimension | Waterfall | Agile / Scrum |
|---|---|---|
| **Requirements** | Frozen upfront before build begins. | Evolve as regulatory and customer feedback arrives. |
| **Delivery Cadence** | One big-bang launch after 6–9 months. | Working Increment every 2-week Sprint. |
| **Risk Visibility** | Integration/UX defects surface late. | Surfacing early via Sprint Reviews & automated tests. |
| **Customer Value** | Delayed until full portal is complete. | Claim registration can go live before advanced analytics. |

**Why Agile fits:** An insurance claims portal integrates with policy lookup, document storage, fraud rules, and notification gateways. Delivering vertical slices every Sprint lets compliance officers and real policyholders validate workflows early, preventing costly rework late in the programme.

---

## 3. INVEST Vertical Slicing Review
- **Oversized Story Identified:** *"Build the entire claim submission workflow (form UI, backend API, DB schema, document upload, and email alert)."*
- **Why it failed:** Too large (`> 13` points) and encourages horizontal/technical-layer splitting (UI team vs DB team), delivering zero standalone value.
- **Vertical Slice Fix:** Split into end-to-end user-facing slices across the four Epics:
  - `CLM-1` (Select active policy)
  - `CLM-2` (Enter incident details)
  - `CLM-3` (Submit claim & receive reference number)
  - `CLM-4` (Upload supporting document)
  - `CLM-10` (Receive registration confirmation notification)

---

## 4. Gherkin Acceptance Criteria – Claim Registration (Including Validation Failure)

```gherkin
Feature: Claim Registration

  Scenario: Successful claim registration generates reference ID
    Given I am logged in and select active policy "POL-2026-0041"
    When I enter incident date "2026-10-10", incident type "Vehicle Damage", and description "Rear bumper dent"
    And I click "Submit Claim"
    Then the claim is saved with status "Submitted"
    And a unique reference ID (e.g., "CLM-10042") is displayed on screen

  Scenario: Validation failure for future incident date
    Given I am on the Claim Registration form for policy "POL-2026-0041"
    When I enter an incident date in the future ("2027-01-01") and click "Submit Claim"
    Then the claim is NOT created
    And I see the inline error "Incident date cannot be in the future."
    And all other valid fields remain populated
```

---

## 5. Planning Poker Estimation & Outlier Discussion
- **Scale Used:** Fibonacci (`1, 2, 3, 5, 8, 13`).
- **Outlier Discussion Example (`CLM-5` – Auto-validate uploaded document format & malware scan):**
  - Initial votes ranged from **`3`** (backend dev assuming a simple MIME-type check) to **`13`** (security engineer factoring in antivirus scanning & quarantined S3 buckets).
  - After a 5-minute discussion, the team agreed to use the existing cloud malware-scan webhook and size it at **`8`** Story Points.
- **Total Backlog Size (13 stories):** `2+3+5+5+8+3+2+3+3+2+3+3+5 = 47` Story Points.

---

## 6. One-Page Note: Scrum Roles, Events & Artifacts Used

### Roles
- **Product Owner:** Owns claim-portal vision, prioritizes Must-have regulatory stories, accepts Increments.
- **Scrum Master:** Facilitates ceremonies, shields the team from mid-sprint scope creep, tracks impediments (e.g., sandbox API access).
- **Developers:** Cross-functional engineers (frontend, backend, QA, DevOps) delivering working vertical slices.

### Events (2-Week Sprint)
- **Sprint Planning:** Select top-priority ready stories matching team velocity (~20–24 points) and define the Sprint Goal.
- **Daily Scrum (15 min):** Inspect progress toward the Sprint Goal and flag blockers daily.
- **Sprint Review:** Demo working Claim Registration / Upload / Tracking Increment to compliance & operations stakeholders.
- **Sprint Retrospective:** Identify one concrete process improvement for the next Sprint (e.g., automated test data setup).

### Artifacts
- **Product Backlog:** Ordered list of 13 estimated stories across 4 Epics (`backlog.csv`).
- **Sprint Backlog:** Committed stories for the current Sprint + actionable task breakdown.
- **Increment:** Potentially releasable, DoD-compliant slice of the ClaimEase Portal.

### Definition of Done (DoD)
- Peer-reviewed PR merged to `main` with CI pipeline green.
- Automated unit & API validation tests pass (including negative scenarios).
- Security & PII checks verified (no unmasked policy/bank numbers in logs).
- Staging verification completed against Gherkin AC.
- PO sign-off recorded in Sprint Review.
