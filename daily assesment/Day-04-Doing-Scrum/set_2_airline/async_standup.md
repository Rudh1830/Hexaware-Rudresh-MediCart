# Day 4 – Set 2: Distributed Team Async Stand-up

## Written Async Stand-up (IST – India & EST – US East)

- **Dev A (IST, 09:30 IST):**
  - *Yesterday:* Completed `AIR-1` PNR lookup API.
  - *Today:* Reviewing `AIR-2` seat-map response schema.
  - *Blocker:* None.
- **Dev B (IST, 09:45 IST):**
  - *Yesterday:* Built mock payment stub for `AIR-5`.
  - *Today:* Wiring retry logic for seat upgrade checkout.
  - *Blocker:* External sandbox still returning `503` (tracked in `IMP-04`).
- **Dev C (EST, 09:00 EST):**
  - *Yesterday:* Verified `AIR-4` QR code generation on iOS/Android.
  - *Today:* Adding automated negative tests for `AIR-3` concurrent seat selection.
  - *Blocker:* Needs latest `AIR-2` mock JSON from Dev A (linked in Slack thread).

## Async vs Live Stand-up Comparison

| Factor | Written Async Stand-up | Live 15-min Stand-up |
|---|---|---|
| **Time-Zone Fit** | Excellent — zero late-night calls. | Hard when gap > 6 hrs. |
| **Written Audit Trail** | Built-in, searchable history. | Relies on manual notes. |
| **Real-Time Problem Solving** | Slower turnaround for blockers. | Immediate clarification & swarming. |
| **Best Practice** | Use async daily + 1–2 short live syncs per week for blockers. | Ideal for co-located or overlapping teams. |
