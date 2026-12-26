-- Day 9 - Set 1: Stored Procedure, Scalar Function & Inline TVF
USE RetailFulfilmentDB;
GO

CREATE OR ALTER PROCEDURE dbo.usp_PlaceOrder
    @CustomerId  INT,
    @ProductId   INT,
    @Qty         INT,
    @OrderNumber VARCHAR(30) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @Price DECIMAL(10,2), @NewOrderId INT;

    BEGIN TRY
        BEGIN TRAN;

        SELECT @Price = unit_price
        FROM dbo.Products WITH (UPDLOCK, HOLDLOCK)
        WHERE product_id = @ProductId AND stock_qty >= @Qty;

        IF @Price IS NULL
            THROW 51001, 'Insufficient stock or invalid product.', 1;

        SET @OrderNumber = CONCAT('ORD-', FORMAT(SYSUTCDATETIME(), 'yyyyMMddHHmmssfff'));

        INSERT INTO dbo.Orders (order_number, customer_id, order_status)
        VALUES (@OrderNumber, @CustomerId, 'PENDING');

        SET @NewOrderId = SCOPE_IDENTITY();

        INSERT INTO dbo.OrderLines (order_id, product_id, quantity, unit_price)
        VALUES (@NewOrderId, @ProductId, @Qty, @Price);

        UPDATE dbo.Products
        SET stock_qty = stock_qty - @Qty
        WHERE product_id = @ProductId;

        COMMIT TRAN;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRAN;
        THROW;
    END CATCH
END;
GO

-- Scalar function: order total with tax
CREATE OR ALTER FUNCTION dbo.fn_OrderTotalWithTax (
    @OrderId INT,
    @TaxRate DECIMAL(5,4) = 0.18
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @SubTotal DECIMAL(12,2);
    SELECT @SubTotal = ISNULL(SUM(quantity * unit_price), 0)
    FROM dbo.OrderLines
    WHERE order_id = @OrderId;
    RETURN ROUND(@SubTotal * (1 + @TaxRate), 2);
END;
GO

-- Inline Table-Valued Function (iTVF): customer's orders
CREATE OR ALTER FUNCTION dbo.fn_CustomerOrders (@CustomerId INT)
RETURNS TABLE
AS
RETURN (
    SELECT
        o.order_id,
        o.order_number,
        o.order_status,
        o.order_date,
        dbo.fn_OrderTotalWithTax(o.order_id, 0.18) AS total_with_tax
    FROM dbo.Orders o
    WHERE o.customer_id = @CustomerId
);
GO

-- Verification
DECLARE @OutOrd VARCHAR(30);
EXEC dbo.usp_PlaceOrder @CustomerId = 101, @ProductId = 1, @Qty = 2, @OrderNumber = @OutOrd OUTPUT;
SELECT @OutOrd AS CreatedOrderNumber;
SELECT dbo.fn_OrderTotalWithTax(1, 0.18) AS Order1TotalWithTax;
SELECT * FROM dbo.fn_CustomerOrders(101);
