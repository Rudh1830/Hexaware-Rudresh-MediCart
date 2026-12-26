# JIRA Import Guide – Set 2: Insurance Claims Portal

## Step-by-Step Setup
1. **Create Project:** Scrum template → Name: `ClaimEase Portal` (Key: `CLM`).
2. **Create 4 Epics:** `Claim Registration`, `Document Upload`, `Claim Tracking`, `Settlement Notifications`.
3. **Import CSV:** Upload [`backlog.csv`](./backlog.csv) via **External System Import → CSV**.
4. **Map Columns:** Map `Issue Type`, `Summary`, `Epic` → Epic Link, `Story_Points` → Story Points, `Status` → Status.
5. **Board Columns:** `To Do` | `In Progress` | `In Review` | `Done`.

## Visual Board Summary (Mermaid)
```mermaid
flowchart LR
  subgraph ToDo["To Do (6)"]
    T1["CLM-5 Scan (8)"]
    T2["CLM-6 Replace (3)"]
    T3["CLM-9 Queries (3)"]
    T4["CLM-11 Alerts (3)"]
    T5["CLM-12 Prefs (3)"]
    T6["CLM-13 Payout (5)"]
  end
  subgraph InProg["In Progress (2)"]
    P1["CLM-4 Upload (5)"]
    P2["CLM-8 Timeline (3)"]
  end
  subgraph InRev["In Review (2)"]
    R1["CLM-3 Submit (5)"]
    R2["CLM-7 List (2)"]
  end
  subgraph Done["Done (3)"]
    D1["CLM-1 Policy (2)"]
    D2["CLM-2 Details (3)"]
    D3["CLM-10 Confirm (2)"]
  end
```

## Capturing the Final Export
- Export board snapshot via **Issues → Search → Export CSV (all fields)** and screenshot the **Board** view as `jira_board_set2.png`.
