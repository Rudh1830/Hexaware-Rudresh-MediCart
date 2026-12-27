# MediCart Entity-Relationship Diagram (Sprint 1)

```mermaid
erDiagram
    Customer ||--o{ Prescription : uploads
    Customer ||--o{ Orders : places
    Prescription ||--o{ Orders : authorizes
    Warehouse ||--o{ Stock : stores
    Medicine ||--o{ Stock : stocked_as

    Customer {
        int customer_id PK
        varchar full_name
        varchar email UK
        varchar phone
    }
    Warehouse {
        int warehouse_id PK
        varchar warehouse_name
        varchar city
    }
    Medicine {
        int medicine_id PK
        varchar name
        varchar manufacturer
        enum medicine_type
        decimal price
        date expiry_date
    }
    Stock {
        int stock_id PK
        int warehouse_id FK
        int medicine_id FK
        int quantity_available
    }
    Prescription {
        int prescription_id PK
        int customer_id FK
        varchar doctor_name
        date issued_date
        enum status
    }
    Orders {
        int order_id PK
        int customer_id FK
        int prescription_id FK
        decimal total_amount
        enum status
    }
```
