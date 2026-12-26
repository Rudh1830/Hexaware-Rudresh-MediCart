# JIRA Import Guide – Set 1: Online Grocery Delivery App

## Step-by-Step Board Setup
1. **Create Project:** In JIRA, choose **Scrum** template → name it `FreshCart Grocery` (Key: `GRC`).
2. **Create Epics:** Add 3 epics: `Browse and Search`, `Cart and Checkout`, `Delivery Tracking`.
3. **Import CSV:** Go to **Project Settings → System → External System Import → CSV** and upload [`backlog.csv`](./backlog.csv).
4. **Map Columns:**
   - `Issue Type` → Issue Type
   - `Summary` → Summary
   - `Epic` → Epic Link
   - `Priority_MoSCoW` → Labels (or custom Priority field)
   - `Story_Points` → Story Points
   - `Status` → Status (`To Do`, `In Progress`, `In Review`, `Done`)
5. **Configure Board Columns:** Ensure columns match `To Do` | `In Progress` | `In Review` | `Done`.
6. **Add DoR/DoD:** Record Definition of Ready and Definition of Done in a pinned Confluence page or board header note.

## Visual Board Summary (Mermaid)
```mermaid
flowchart LR
  subgraph ToDo["To Do (5)"]
    T1["GRC-7 Slot (3)"]
    T2["GRC-8 Promo (3)"]
    T3["GRC-10 Map (5)"]
    T4["GRC-11 Alerts (3)"]
    T5["GRC-12 Rate (2)"]
  end
  subgraph InProg["In Progress (2)"]
    P1["GRC-3 Filter (3)"]
    P2["GRC-6 Checkout (5)"]
  end
  subgraph InRev["In Review (2)"]
    R1["GRC-2 Search (2)"]
    R2["GRC-9 Timeline (3)"]
  end
  subgraph Done["Done (3)"]
    D1["GRC-1 Category (2)"]
    D2["GRC-4 Details (2)"]
    D3["GRC-5 Cart (3)"]
  end
```

## Capturing the Final Export / Screenshot
- **Screenshot:** Open **Active sprints** (or **Board**) view at 100% zoom, capture the full board showing all 4 columns and story points, and save as `jira_board_set1.png`.
- **CSV Export:** Go to **Issues → Search issues → Export → Export CSV (all fields)** to save the verified JIRA snapshot.
