# JIRA Import Guide – Set 3: Hospital Appointment Booking App

## Step-by-Step Setup
1. **Create Project:** Scrum template → Name: `CareSlot Hospital App` (Key: `HSP`).
2. **Create 4 Epics:** `Booking`, `Rescheduling and Cancellation`, `Reminders`, `Doctor Schedule Management`.
3. **Import CSV:** Upload [`backlog.csv`](./backlog.csv) via **External System Import → CSV**.
4. **Map Columns:** `Issue Type`, `Summary`, `Epic` → Epic Link, `Story_Points` → Story Points, `Status` → Status.
5. **Board Columns:** `To Do` | `In Progress` | `In Review` | `Done`.

## Visual Board Summary (Mermaid)
```mermaid
flowchart LR
  subgraph ToDo["To Do (5)"]
    T1["HSP-7 Policy (2)"]
    T2["HSP-8 Reminders (5)"]
    T3["HSP-9 Prefs (2)"]
    T4["HSP-11 Leave (3)"]
    T5["HSP-12 Roster (2)"]
  end
  subgraph InProg["In Progress (2)"]
    P1["HSP-3 Concurrency (5)"]
    P2["HSP-6 Reschedule (5)"]
  end
  subgraph InRev["In Review (2)"]
    R1["HSP-4 History (2)"]
    R2["HSP-10 Schedule (3)"]
  end
  subgraph Done["Done (3)"]
    D1["HSP-1 Search (2)"]
    D2["HSP-2 Book (3)"]
    D3["HSP-5 Cancel (2)"]
  end
```

## Capturing the Final Screenshot / Export
- Capture the full **Board** view showing columns and story points as `jira_board_set3.png`.
- Export via **Issues → Search → Export CSV (all fields)** for backup.
