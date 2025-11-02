-- TOOK HELP FROM GOOGLE AND YT TO GET THE SOLUTION 


--Question 11
CREATE OR REPLACE VIEW monthly_revenue_summary AS -- now with this view i can directly run SELECT * FROM monthly_revenue_summary;

SELECT -- char formates to plain string 
    TO_CHAR(DATE_TRUNC('month', o.order_date), 'YYYY-MM') AS month, -- same date of the month start date (truncated to first day of month)
    SUM(oi.quantity * oi.prod_price) AS revenue,
    COUNT(DISTINCT o.order_id) AS orders_count -- count unique orders in month 
FROM Orders o
JOIN OrderItems oi ON o.order_id = oi.order_id
GROUP BY DATE_TRUNC('month', o.order_date) -- group all orders of same month 
ORDER BY month;

---Question 12 
-- Trigger function to automatically update order amount whenever any prod is added 
CREATE OR REPLACE FUNCTION update_order_amount() RETURNS TRIGGER AS $$ -- this defines the trigger function 
BEGIN                                   
    UPDATE Orders
    SET amount = (SELECT SUM(quantity*prod_price) FROM OrderItems WHERE order_id = NEW.order_id)
    WHERE order_id = NEW.order_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Attach trigger to OrderItems for INSERT, UPDATE, DELETE
CREATE TRIGGER trg_order_amount -- trigger creation and attachment 
AFTER INSERT OR UPDATE OR DELETE ON OrderItems -- it links the function to order item table 
FOR EACH ROW
EXECUTE FUNCTION update_order_amount(); -- executing the function 




--Question 13  adding indexes for faster query based retrival 

CREATE INDEX idx_orderitems_product ON OrderItems(product_id); -- speeding up product based 

CREATE INDEX idx_orders_order_date ON Orders(order_date); -- speeds up date based filtering 


--Question 15 
-- Inventory already has: CHECK (stock_quantity >= 0)
-- OrderItems already has: CHECK (prod_price >= 0, quantity > 0)
-- still here the implementation of it 

-- Prevent negative inventory
ALTER TABLE Inventory
ADD CONSTRAINT chk_inventory_nonnegative
CHECK (stock_quantity >= 0);

-- Prevent inserting order items with negative price
ALTER TABLE OrderItems
ADD CONSTRAINT chk_orderitems_price_positive
CHECK (prod_price >= 0);


