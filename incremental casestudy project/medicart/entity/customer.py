"""Customer entity with composed prescriptions and orders."""

from __future__ import annotations

from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from .order import Order
    from .prescription import Prescription


class Customer:
    """Represents a MediCart pharmacy customer."""

    def __init__(
        self,
        customer_id: int = 0,
        full_name: str = "",
        email: str = "",
        phone: str = "",
    ) -> None:
        self._customer_id = customer_id
        self._full_name = full_name
        self._email: str = ""
        self.email = email
        self._phone = phone
        self._prescriptions: list[Prescription] = []
        self._orders: list[Order] = []

    @property
    def customer_id(self) -> int:
        return self._customer_id

    @property
    def full_name(self) -> str:
        return self._full_name

    @property
    def email(self) -> str:
        return self._email

    @email.setter
    def email(self, value: str) -> None:
        if value and "@" not in value:
            raise ValueError(f"Invalid email address: {value}")
        self._email = value

    @property
    def phone(self) -> str:
        return self._phone

    @property
    def prescriptions(self) -> list[Prescription]:
        return list(self._prescriptions)

    @property
    def orders(self) -> list[Order]:
        return list(self._orders)

    def upload_prescription(self, prescription: Prescription) -> Prescription:
        """Attach a newly uploaded prescription to the customer."""
        self._prescriptions.append(prescription)
        return prescription

    def add_order(self, order: Order) -> None:
        """Record an order placed by this customer."""
        self._orders.append(order)
