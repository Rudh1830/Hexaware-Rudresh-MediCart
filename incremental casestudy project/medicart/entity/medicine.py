"""Medicine domain hierarchy and immutable Money value object."""

from __future__ import annotations

from abc import ABC, abstractmethod
from dataclasses import dataclass
from datetime import date, timedelta
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from .prescription import Prescription


@dataclass(frozen=True)
class Money:
    """Immutable value object representing a non-negative monetary amount."""

    amount: float
    currency: str = "INR"

    def __post_init__(self) -> None:
        if self.amount < 0:
            raise ValueError("Money amount cannot be negative.")
        if not self.currency or len(self.currency.strip()) != 3:
            raise ValueError("Currency must be a 3-letter ISO code.")

    def __str__(self) -> str:
        return f"{self.currency} {self.amount:.2f}"


class Medicine(ABC):
    """Abstract base class for all pharmacy medicines."""

    def __init__(
        self,
        medicine_id: int = 0,
        name: str = "",
        manufacturer: str = "",
        price: float = 0.0,
        expiry_date: date | None = None,
    ) -> None:
        self._medicine_id = medicine_id
        self._name = name
        self._manufacturer = manufacturer
        self._price: float = 0.0
        self.price = price  # validates via setter
        self._expiry_date = expiry_date or date.today()

    @property
    def medicine_id(self) -> int:
        return self._medicine_id

    @property
    def name(self) -> str:
        return self._name

    @property
    def manufacturer(self) -> str:
        return self._manufacturer

    @property
    def price(self) -> float:
        return self._price

    @price.setter
    def price(self, value: float) -> None:
        if value < 0:
            raise ValueError(f"Price cannot be negative: {value}")
        self._price = float(value)

    @property
    def price_money(self) -> Money:
        """Return price as an immutable Money value object."""
        return Money(self._price)

    @property
    def expiry_date(self) -> date:
        return self._expiry_date

    def is_expired(self, as_of: date | None = None) -> bool:
        """Return True if the medicine is past its expiry date."""
        ref = as_of or date.today()
        return self._expiry_date < ref

    def is_near_expiry(self, days: int = 30, as_of: date | None = None) -> bool:
        """Return True if the medicine expires within the next `days` days."""
        if days < 0:
            raise ValueError("days must be non-negative.")
        ref = as_of or date.today()
        return ref <= self._expiry_date <= ref + timedelta(days=days)

    @abstractmethod
    def requires_prescription(self) -> bool:
        """Return whether a prescription is required to dispense this medicine."""

    @abstractmethod
    def add_to_cart(self, prescription: Prescription | None = None) -> str:
        """Polymorphic cart validation rule implemented by subclasses."""


class OverTheCounterMedicine(Medicine):
    """Medicine that can be purchased without a doctor's prescription."""

    def requires_prescription(self) -> bool:
        return False

    def add_to_cart(self, prescription: Prescription | None = None) -> str:
        if self.is_expired():
            raise ValueError(f"Cannot add expired OTC medicine '{self._name}' to cart.")
        return f"Added OTC medicine '{self._name}' ({self.price_money}) to cart."


class PrescriptionMedicine(Medicine):
    """Schedule medicine requiring an approved Prescription before dispensing."""

    def requires_prescription(self) -> bool:
        return True

    def verify_prescription(self, prescription: Prescription | None) -> bool:
        """Return True only when a non-null, Approved prescription is supplied."""
        return prescription is not None and prescription.status == "Approved"

    def add_to_cart(self, prescription: Prescription | None = None) -> str:
        if self.is_expired():
            raise ValueError(f"Cannot add expired Rx medicine '{self._name}' to cart.")
        if not self.verify_prescription(prescription):
            raise ValueError(
                f"Rx medicine '{self._name}' requires an Approved prescription."
            )
        return (
            f"Added Rx medicine '{self._name}' ({self.price_money}) "
            f"with Prescription #{prescription.prescription_id}."
        )
