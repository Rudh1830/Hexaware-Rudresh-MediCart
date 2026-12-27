"""Order entity enforcing prescription verification before shipping."""

from __future__ import annotations

from datetime import date

from .customer import Customer
from .medicine import Medicine, Money
from .prescription import Prescription


class Order:
    """Represents a customer order composed of medicines and optional prescription."""

    def __init__(
        self,
        order_id: int = 0,
        customer: Customer | None = None,
        prescription: Prescription | None = None,
        order_date: date | None = None,
        status: str = "Placed",
    ) -> None:
        self._order_id = order_id
        self._customer = customer
        self._prescription = prescription
        self._order_date = order_date or date.today()
        self._status = status
        self._items: list[tuple[Medicine, int]] = []

    @property
    def order_id(self) -> int:
        return self._order_id

    @property
    def customer(self) -> Customer | None:
        return self._customer

    @property
    def prescription(self) -> Prescription | None:
        return self._prescription

    @property
    def status(self) -> str:
        return self._status

    @property
    def items(self) -> list[tuple[Medicine, int]]:
        return list(self._items)

    @property
    def total_amount(self) -> Money:
        """Calculate immutable total order amount."""
        total = sum(med.price * qty for med, qty in self._items)
        return Money(round(total, 2))

    def add_item(self, medicine: Medicine, quantity: int = 1) -> None:
        """Add a medicine item to the order."""
        if quantity <= 0:
            raise ValueError("Quantity must be positive.")
        self._items.append((medicine, quantity))

    def _has_rx_medicine(self) -> bool:
        return any(med.requires_prescription() for med, _ in self._items)

    def hold_for_verification(self) -> None:
        """Place order on hold pending pharmacist prescription approval."""
        self._status = "OnHoldVerification"

    def checkout(self) -> str:
        """Transition order to Shipped only when Rx rules are satisfied."""
        if not self._items:
            raise ValueError("Cannot checkout an empty order.")
        if self._has_rx_medicine() and (
            self._prescription is None or self._prescription.status != "Approved"
        ):
            self.hold_for_verification()
            raise ValueError(
                f"Order #{self._order_id} contains Rx medicine without an Approved prescription; "
                "status set to OnHoldVerification."
            )
        self._status = "Shipped"
        return f"Order #{self._order_id} shipped ({self.total_amount})."
