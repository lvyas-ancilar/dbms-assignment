
INSERT INTO Categories (category_name, description) VALUES
('Electronics', 'Electronic gadgets and devices'),
('Furniture', 'Home and office furniture'),
('Clothing', 'Apparel and accessories'),
('Groceries', 'Everyday food items'),
('Stationery', 'Office and school supplies');

INSERT INTO Suppliers (supplier_name, contact_name, contact_email, phone, address) VALUES
('TechWorld', 'Leo Messi', 'leo@techworld.com', '9999000001', 'Barcelona'),
('HomeStyle', 'CR7', 'cr7@homestyle.com', '9999000002', 'Madrid'),
('WearHub', 'Malay Patel', 'malay@wearhub.com', '9999000003', 'Ahmedabad'),
('FreshKart', 'Kuldeep Verma', 'kuldeep@freshkart.com', '9999000004', 'Lucknow'),
('PaperPlus', 'Harsh Jain', 'harsh@paperplus.com', '9999000005', 'Indore');


INSERT INTO Products (product_name, category_id, supplier_id, prod_price, description) VALUES
('Smartphone', 1, 1, 25000, 'Android smartphone with 6GB RAM'),
('Office Chair', 2, 2, 5000, 'Ergonomic mesh chair'),
('T-Shirt', 3, 3, 800, 'Cotton round-neck T-shirt'),
('Rice 5kg Pack', 4, 4, 400, 'Premium basmati rice'),
('Notebook', 5, 5, 50, 'A4 size ruled notebook');


INSERT INTO Customers (first_name, last_name, email, phone, address) VALUES
('Lavesh', 'Vyas', 'lavesh@example.com', '9000011111', 'Udaipur'),
('Ankush', 'Sharma', 'ankush@example.com', '9000011112', 'Delhi'),
('Malay', 'Patel', 'malay@example.com', '9000011113', 'Ahmedabad'),
('Kuldeep', 'Verma', 'kuldeep@example.com', '9000011114', 'Lucknow'),
('Harsh', 'Jain', 'harsh@example.com', '9000011115', 'Indore');


INSERT INTO Orders (customer_id, amount, order_date) VALUES
(1, 30000, '2025-10-01 10:00:00'),  
(2, 5800, '2025-10-05 11:00:00'),   
(3, 850, '2025-10-07 14:00:00'),   
(4, 450, '2025-10-09 09:00:00'),    
(5, 5100, '2025-10-10 16:00:00');   -- since trigger is there which we had in the code so it can aumatically do the amount 


INSERT INTO OrderItems (order_id, product_id, quantity, prod_price) VALUES
(1, 1, 1, 25000),   -- Lavesh bought a Smartphone
(1, 5, 10, 50),     -- Lavesh bought 10 Notebooks
(2, 2, 1, 5000),    -- Ankush bought a Chair
(3, 3, 1, 800),     -- Malay bought a T-shirt
(4, 4, 1, 400),     -- Kuldeep bought Rice
(5, 2, 1, 5000),    -- Harsh bought Chair
(5, 5, 2, 50);      -- Harsh bought 2 Notebooks


INSERT INTO Inventory (product_id, stock_quantity) VALUES
(1, 50),
(2, 40),
(3, 200),
(4, 100),
(5, 500);
