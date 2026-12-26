-- Day 8 - Set 3: Retail Inventory Reservation Transaction
DECLARE @OrderId   INT = 9001,
        @CustId    INT = 101,
        @ProductId INT = 501,
        @Qty       INT = 5,
        @Price     DECIMAL(10,2) = 299.00;

BEGIN TRY
    BEGIN TRAN;

    UPDATE products
    SET stock_qty = stock_qty - @Qty
    WHERE product_id = @ProductId AND stock_qty >= @Qty;

    IF @@ROWCOUNT = 0
        THROW 50020, 'Insufficient stock; reservation rolled back.', 1;

    INSERT INTO orders (order_id, customer_id, order_date, status)
    VALUES (@OrderId, @CustId, GETDATE(), 'RESERVED');

    INSERT INTO order_lines (order_id, product_id, quantity, unit_price)
    VALUES (@OrderId, @ProductId, @Qty, @Price);

    COMMIT TRAN;
    PRINT 'Inventory reserved successfully.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRAN;
    THROW;
END CATCH;

