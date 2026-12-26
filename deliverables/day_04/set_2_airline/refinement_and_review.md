# Day 4 – Set 2: Backlog Refinement & Sprint Review Script

## 1. Refinement Session (Next Sprint's Top 5 Stories)
1. `AIR-7` – Add extra baggage during check-in (**5 pts**, Ready)
2. `AIR-8` – Multi-passenger group check-in (**13 pts → Too large! Split vertically below**)
3. `AIR-9` – Special meal selection (**2 pts**, Ready)
4. `AIR-10` – Passport / visa document scan (**8 pts**, Ready)
5. `AIR-11` – SMS gate-change alert (**3 pts**, Ready)

### Vertical Split & Re-Estimate (`AIR-8`, originally 13 pts)
- `AIR-8a`: Check in up to 4 passengers on one PNR with auto-assigned seats (**5 pts**)
- `AIR-8b`: Allow each passenger in the group to choose adjacent seats individually (**5 pts**)
- *Result:* Both slices are independent, testable, and deliver user value separately (total `10 pts` vs ambiguous `13 pts`).

---

## 2. Sprint Review Agenda (45 min)
1. **0–5 min:** Welcome & Sprint Goal recap (`24 pts` committed).
2. **5–25 min:** Live demo of completed stories vs Acceptance Criteria.
3. **25–35 min:** Stakeholder feedback & discussion on `AIR-5` sandbox outage.
4. **35–45 min:** Backlog reprioritisation for next Sprint.

### Demo Script vs Acceptance Criteria
- **`AIR-1` (PNR Lookup):** Enter valid PNR `AB12CD` + last name → booking loads; enter invalid PNR → inline error displayed.
- **`AIR-2` & `AIR-3` (Seat Map & Selection):** Select open seat `14C` → seat locks and marks `OCCUPIED`.
- **`AIR-4` & `AIR-6` (Boarding Pass & Email):** Download PDF QR pass and verify confirmation email arrives within 30s.
