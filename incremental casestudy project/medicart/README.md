# MediCart Online Pharmacy System (Sprint 1 & Sprint 2)

Layered Python 3.13 + MySQL 8 implementation of the **MediCart** incremental case study.

## Schema Naming Standardisation
- Spec spelling `Warehous` was standardised to **`Warehouse`**.
- Spec spelling `Order` was standardised to **`Orders`** to avoid colliding with the SQL reserved keyword `ORDER`.

## Running the Sprint 2 Domain Demo
```bash
python "incremental casestudy project/medicart/main/domain_demo.py"
```

## Evaluation Q&A Notes
1. **Why is `entity/` free of SQL/DB imports?** Keeps business rules testable without a running MySQL server and enforces clean separation of concerns for Sprint 3/4 DAO persistence.
2. **Why use `Medicine` as an ABC with `OverTheCounterMedicine` & `PrescriptionMedicine`?** Allows runtime polymorphism (`for med in medicines:`) with zero `isinstance` branching.
3. **Why is `Money` a `@dataclass(frozen=True)`?** Prevents accidental mutation of monetary values after construction and validates non-negative amounts upfront.
4. **Why generate 210 `Stock` rows via `CROSS JOIN`?** Deterministically populates every `(Warehouse, Medicine)` pair while respecting all foreign keys and unique constraints.
