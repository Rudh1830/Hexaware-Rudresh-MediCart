"""Console demo for MediCart Sprint 2 OOP domain model (no database required)."""

from __future__ import annotations

from datetime import date, timedelta
from pathlib import Path
import sys

# Ensure 'medicart' package is importable when executed directly
PROJECT_ROOT = Path(__file__).resolve().parent.parent.parent
if str(PROJECT_ROOT) not in sys.path:
    sys.path.insert(0, str(PROJECT_ROOT))

from medicart.entity import (
    Customer,
    Medicine,
    Money,
    Order,
    OverTheCounterMedicine,
    Prescription,
    PrescriptionMedicine,
    Warehouse,
)


def main() -> None:
    print("=== MediCart Sprint 2 OOP Domain Demo ===")

    # 1. Create domain entities
    customer = Customer(1, "Rudresh S", "rudresh@medicart.in", "9800001001")
    warehouse = Warehouse(1, "WH-Chennai", "Chennai")

    otc = OverTheCounterMedicine(101, "Paracetamol 500mg", "Apollo", 35.0, date.today() + timedelta(days=180))
    rx_med = PrescriptionMedicine(201, "Amoxicillin 500mg", "Cipla", 145.0, date.today() + timedelta(days=20))
    medicines: list[Medicine] = [otc, rx_med]

    warehouse.set_stock(otc.medicine_id, 50)
    warehouse.set_stock(rx_med.medicine_id, 10)

    # 2. Runtime polymorphism over shared Medicine list (NO isinstance checks)
    print("\n--- Polymorphism Demo ---")
    for med in medicines:
        print(
            f"{med.name} | price={med.price_money} | rx_required={med.requires_prescription()} "
            f"| near_expiry_30d={med.is_near_expiry(30)} | expired={med.is_expired()}"
        )

    # 3. Prescription workflow & double-approval guard
    rx = customer.upload_prescription(Prescription(1, customer.customer_id, "Dr. Rao"))
    rx.approve()
    print(f"\nPrescription #{rx.prescription_id} status: {rx.status}")
    try:
        rx.approve()
    except ValueError as exc:
        print(f"[Expected Error - Double Approval] {exc}")

    # 4. Negative price validation
    try:
        otc.price = -10.0
    except ValueError as exc:
        print(f"[Expected Error - Negative Price] {exc}")

    # 5. Stock reserve/release & negative stock guard
    warehouse.reserve_stock(rx_med.medicine_id, 4)
    print(f"Stock after reserve (rx_med): {warehouse.get_quantity(rx_med.medicine_id)}")
    try:
        warehouse.reserve_stock(rx_med.medicine_id, 20)
    except ValueError as exc:
        print(f"[Expected Error - Negative Stock] {exc}")
    warehouse.release_stock(rx_med.medicine_id, 2)
    print(f"Stock after release (rx_med): {warehouse.get_quantity(rx_med.medicine_id)}")

    # 6. Unverified Rx order checkout blocked vs valid approved checkout
    unverified_order = Order(1001, customer, prescription=None)
    unverified_order.add_item(rx_med, 1)
    try:
        unverified_order.checkout()
    except ValueError as exc:
        print(f"[Expected Error - Unverified Rx Checkout] {exc} (status={unverified_order.status})")

    approved_order = Order(1002, customer, prescription=rx)
    approved_order.add_item(otc, 2)
    approved_order.add_item(rx_med, 1)
    print(approved_order.checkout())
    print(f"Immutable Money check: {Money(215.0)}")


if __name__ == "__main__":
    main()
