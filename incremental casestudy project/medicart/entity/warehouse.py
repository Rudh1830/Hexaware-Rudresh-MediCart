"""Warehouse entity managing medicine stock levels."""

from __future__ import annotations


class Warehouse:
    """Represents a fulfillment warehouse holding medicine stock."""

    def __init__(
        self,
        warehouse_id: int = 0,
        name: str = "",
        city: str = "",
    ) -> None:
        self._warehouse_id = warehouse_id
        self._name = name
        self._city = city
        self._stock: dict[int, int] = {}  # medicine_id -> quantity_available

    @property
    def warehouse_id(self) -> int:
        return self._warehouse_id

    @property
    def name(self) -> str:
        return self._name

    @property
    def city(self) -> str:
        return self._city

    @property
    def stock(self) -> dict[int, int]:
        return dict(self._stock)

    def set_stock(self, medicine_id: int, quantity: int) -> None:
        """Set stock quantity for a medicine; must be non-negative."""
        if quantity < 0:
            raise ValueError(f"Stock quantity cannot be negative: {quantity}")
        self._stock[medicine_id] = quantity

    def get_quantity(self, medicine_id: int) -> int:
        return self._stock.get(medicine_id, 0)

    def reserve_stock(self, medicine_id: int, quantity: int) -> None:
        """Reserve stock for an order without dropping below zero."""
        if quantity <= 0:
            raise ValueError("Reserve quantity must be positive.")
        available = self.get_quantity(medicine_id)
        if available - quantity < 0:
            raise ValueError(
                f"Insufficient stock for medicine #{medicine_id}: "
                f"requested {quantity}, available {available}."
            )
        self._stock[medicine_id] = available - quantity

    def release_stock(self, medicine_id: int, quantity: int) -> None:
        """Release previously reserved stock back to the warehouse."""
        if quantity <= 0:
            raise ValueError("Release quantity must be positive.")
        self._stock[medicine_id] = self.get_quantity(medicine_id) + quantity
