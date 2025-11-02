-- Intermediate (aggregation, grouping, subqueries, window functions)


-- Question 5 
-- Top 10 best-selling products by quantity sold (all-time).
SELECT 
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM OrderItems oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC -- descending order sorting
LIMIT 10; -- for top 10 we used limit 



-- Question 6
-- Monthly revenue and number of orders for the last 12 months.
SELECT 
    TO_CHAR(DATE_TRUNC('month', o.order_date), 'YYYY-MM') AS month, -- rounds each date down to the first day of its month
    SUM(oi.quantity * oi.prod_price) AS monthly_revenue, -- calculatign monthly revenue per month 
    COUNT(DISTINCT o.order_id) AS orders_count
FROM Orders o
JOIN OrderItems oi ON o.order_id = oi.order_id
WHERE o.order_date >= (CURRENT_DATE - INTERVAL '12 months') -- filter only last 12 months 
GROUP BY DATE_TRUNC('month', o.order_date) 
ORDER BY month; 

-- Question 7 
-- For each customer, compute total spend and rank customers by spend (highest first).
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(oi.quantity * oi.prod_price) AS total_spent,
    RANK() OVER (ORDER BY SUM(oi.quantity * oi.prod_price) DESC) AS rank_by_spend -- using window function 
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN OrderItems oi ON o.order_id = oi.order_id -- joining all 3 tables 
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY rank_by_spend; -- ranks in desecnding order of spend 
-- in rank function basically we two rows get the same rank then the third one gets skipped and it gets alloted rank after skipped 
-- eg if someone gets 2 ,2 rank two rows , so for third row it will get 4th rank , 4rd rank gets skipped 
-- while dense rank does not skip ranks 

-- Question 8 
-- Identify products currently below their reorder level (inventory low) and list supplier contact details.
SELECT 
    p.product_id,
    p.product_name,
    i.stock_quantity,
    s.supplier_name,
    s.contact_name,
    s.contact_email,
    s.phone
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
JOIN Suppliers s ON p.supplier_id = s.supplier_id
WHERE i.stock_quantity < 50 -- running low less than 50 (filtering those only)
ORDER BY i.stock_quantity ASC; -- stock quantity in ascending order 



