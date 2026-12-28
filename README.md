# Hexaware-Rudresh-MediCart

Organized solutions for the **Hexaware Mavericks Segue 2026 – Python Track** daily assignments (Days 1–10) and the **MediCart Online Pharmacy** incremental case study.

---

## Daily Assessments (`daily assesment/`)

| Day | Topic | Sets | Key Artifacts |
| :--- | :--- | :--- | :--- |
| **Day 1** | Problem Solving & DSA I | Retail Order Desk, Retail Banking Transaction Review, Hospital Appointment Desk | Python solutions & READMEs |
| **Day 2** | Problem Solving & DSA II | E-Commerce Catalogue & Traffic, Insurance Claims Processing, Logistics Network & Delivery | Python solutions & READMEs |
| **Day 3** | Agile & Scrum Foundations | Online Grocery (`D3S1`), Insurance Claims (`D3S2`), Hospital Booking (`D3S3`) | [DoR_DoD.md](daily%20assesment/Day-03-Agile-Scrum/DoR_DoD.md), backlog docs, live Jira boards |
| **Day 4** | Doing Scrum (Sprint Simulation) | Digital Wallet (`D4S1`), Airline Check-in (`D4S2`), E-Learning Platform (`D4S3`) | [DoR_DoD.md](daily%20assesment/Day-04-Doing-Scrum/DoR_DoD.md), sprint docs, active Jira sprints |
| **Day 5** | Databases, Normalisation & DDL | Retail Inventory & Reviews, Bank Branch Accounts, Hospital Patient Records | `schema.sql`, `seed_data.sql` |
| **Day 6** | Functions, Aggregation, Grouping & Joins | Retail Sales Reporting, Insurance Policy Reporting, Telecom Usage & Billing | `schema_and_seed.sql`, `reports.sql` |
| **Day 7** | Joins, Subqueries & Lookups | Logistics Shipment Analysis, Bank Loan Portfolio, Retail Returns & Refunds | `schema_and_seed.sql`, `advanced_reports.sql` |
| **Day 8** | CTEs, Window Functions & Transactions | Bank Funds Transfer, Airline Seat Booking, Retail Inventory Reservation | `schema_and_seed.sql`, CTE/window & transaction scripts |
| **Day 9** | Views, Stored Procedures, Functions & Cursors | Retail, Insurance, Telecom | `schema_and_seed.sql`, `views.sql`, `procedures.sql`, `cursor.sql` |
| **Day 10** | Triggers & Change Streams | Retail Price, Bank Balance, Hospital Beds | `schema_and_seed.sql`, `triggers.sql`, `test_evidence.sql` |

### Live Jira Boards (Days 3 & 4)
Site: `kce-team-hexa.atlassian.net`

| Project | Key | Board |
| :--- | :--- | :--- |
| Day 3 Set 1 – Online Grocery | `D3S1` | [Board 3](https://kce-team-hexa.atlassian.net/jira/software/projects/D3S1/boards/3) |
| Day 3 Set 2 – Insurance Claims | `D3S2` | [Board 4](https://kce-team-hexa.atlassian.net/jira/software/projects/D3S2/boards/4) |
| Day 3 Set 3 – Hospital Booking | `D3S3` | [Board 5](https://kce-team-hexa.atlassian.net/jira/software/projects/D3S3/boards/5) |
| Day 4 Set 1 – Digital Wallet | `D4S1` | [Board 6](https://kce-team-hexa.atlassian.net/jira/software/projects/D4S1/boards/6) |
| Day 4 Set 2 – Airline Check-in | `D4S2` | [Board 7](https://kce-team-hexa.atlassian.net/jira/software/projects/D4S2/boards/7) |
| Day 4 Set 3 – E-Learning | `D4S3` | [Board 8](https://kce-team-hexa.atlassian.net/jira/software/projects/D4S3/boards/8) |

---

## Incremental Case Study — MediCart (`incremental casestudy project/medicart/`)

Layered **Python 3.13 + MySQL 8** implementation of the MediCart Online Pharmacy System (`entity/`, `dao/`, `exception/`, `util/`, `main/`, `sql/`, `docs/`, `tests/`).

- **Sprint 1 — Database & Docs:** Normalized MySQL schema (`01_schema_mysql.sql`), deterministic `CROSS JOIN` seed data (`02_seed_mysql.sql`), constraint verification (`03_verify_constraints.sql`), and ER diagram (`docs/er_diagram.md`).
- **Sprint 2 — OOP Domain Model:** Pure Python entities (`Customer`, `Medicine` ABC, `OverTheCounterMedicine`, `PrescriptionMedicine`, `Prescription`, `Order`, `Warehouse`, immutable `Money`) with zero SQL/DB imports.

### Running the Sprint 2 Domain Demo
```powershell
python "incremental casestudy project\medicart\main\domain_demo.py"
```

---

## SQL Setup Note
Every SQL assessment set from **Day 5 to Day 10** includes self-contained table creation and sample data scripts (`schema.sql` + `seed_data.sql` for Day 5, `schema_and_seed.sql` for Days 6–10). Run the schema/seed script first before executing the report, transaction, procedure, or trigger scripts.
