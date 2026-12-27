"""Prescription entity enforcing valid approval/rejection state transitions."""

from __future__ import annotations

from datetime import date


class Prescription:
    """Represents a doctor's prescription uploaded by a customer."""

    VALID_STATUSES = ("Pending", "Approved", "Rejected")

    def __init__(
        self,
        prescription_id: int = 0,
        customer_id: int = 0,
        doctor_name: str = "",
        issued_date: date | None = None,
        status: str = "Pending",
    ) -> None:
        if status not in self.VALID_STATUSES:
            raise ValueError(f"Invalid prescription status: {status}")
        self._prescription_id = prescription_id
        self._customer_id = customer_id
        self._doctor_name = doctor_name
        self._issued_date = issued_date or date.today()
        self._status = status

    @property
    def prescription_id(self) -> int:
        return self._prescription_id

    @property
    def customer_id(self) -> int:
        return self._customer_id

    @property
    def doctor_name(self) -> str:
        return self._doctor_name

    @property
    def issued_date(self) -> date:
        return self._issued_date

    @property
    def status(self) -> str:
        return self._status

    def approve(self) -> None:
        """Approve a Pending prescription; reject double approval."""
        if self._status == "Approved":
            raise ValueError(
                f"Prescription #{self._prescription_id} is already Approved."
            )
        if self._status == "Rejected":
            raise ValueError(
                f"Prescription #{self._prescription_id} was Rejected and cannot be Approved."
            )
        self._status = "Approved"

    def reject(self) -> None:
        """Reject a Pending prescription."""
        if self._status == "Approved":
            raise ValueError(
                f"Prescription #{self._prescription_id} is Approved and cannot be Rejected."
            )
        self._status = "Rejected"
