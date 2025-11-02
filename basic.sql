  
  --Question 1 
  --   List all products with their category name and supplier name.
-- basically we firts do the inner join (by default join) and then the left join with suppliers so we will get the table\
-- which will have all the things which we require , aliasing product as p and continue for s and c . 

SELECT 
    p.product_id,
    p.product_name,
    c.category_name,
    s.supplier_name
FROM Products p
JOIN Categories c ON p.category_id = c.category_id
LEFT JOIN Suppliers s ON p.supplier_id = s.supplier_id;




  -- Question 2 
  -- Retrieve customers who have placed at least one order (include customer id, name, email and number of orders).
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,  -- joining first and last name as full name 
    c.email,
    COUNT(o.order_id) AS total_orders -- count aggrergate function to count no. of orders 
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id -- joining custommer and order table (inner join)
GROUP BY c.customer_id, c.first_name, c.last_name, c.email; -- we grouping all unique customer id , name and email 
--Basically each row in output will have a customer who place atleast one order and how many orders they have placed 


-- Question 3 
-- For each order, show the order header with the total number of items and total distinct products in that order.
SELECT 
    o.order_id,
    o.customer_id,
    o.order_date,
    SUM(oi.quantity) AS total_items,
    COUNT(DISTINCT oi.product_id) AS total_distinct_products
FROM Orders o
JOIN OrderItems oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.customer_id, o.order_date
ORDER BY o.order_id;
--For each order, we  calculates how many items and how many different products were ordered,
-- by grouping and aggregating the OrderItems table.



  -- Question 4 
  -- Find all orders placed within a given date range (parameters: start_date, end_date) and include order totals.
SELECT 
    o.order_id,
    o.order_date,
    o.customer_id,
    SUM(oi.quantity * oi.prod_price) AS order_total -- basically the total cost of one prod line and then summing them 
FROM Orders o
JOIN OrderItems oi ON o.order_id = oi.order_id
WHERE o.order_date BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY o.order_id, o.order_date, o.customer_id
ORDER BY o.order_date;

-- It retrieves all orders placed between two given dates , the dates above and 
-- shows each order’s total value by summing the price × quantity of all items in that order