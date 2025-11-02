
-- this is the schema , which i have tried normalising tilll 3 nf 

-- for first nf -> Each cell contains only one value and no multiple value in any single col , atomic attributes

-- for 2nd nf  -> Almost all tables uses a single column primary key  so partial dependency doesn’t exist

-- for 3 nf -> must be in 2nd and no transitive dependency 
-- tranitive dependency means ,  a  non key column depends on another non key column, 
--                               instead of depending directly on the primary key



CREATE TABLE Categories (
    category_id SERIAL PRIMARY KEY,  -- serial in postgre is auto increment of sql 
    category_name VARCHAR(100) NOT NULL UNIQUE, -- no two categories can have same name(unique)
    description TEXT
);


CREATE TABLE Suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    contact_email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    address TEXT
);


CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category_id INT NOT NULL, -- linking product and category via the categoiry id (we can say foreign key)
    supplier_id INT,
    prod_price INT NOT NULL CHECK (prod_price >= 0),
    description TEXT,
    CONSTRAINT fk_category FOREIGN KEY (category_id) REFERENCES Categories(category_id), -- by this we ensure cateegoryid is there in category 
    CONSTRAINT fk_supplier FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id) -- same here with supplier 
);


CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    address TEXT
);


CREATE TABLE Orders ( -- storing ordwr details placed by the customer
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP, -- records date and time when order is created 
    amount FLOAT NOT NULL,
    CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);


CREATE TABLE OrderItems ( -- many products can be there in one order 
    order_item_id SERIAL PRIMARY KEY, -- unique id , auto increment
    order_id INT NOT NULL, -- we link this id to the order 
    product_id INT NOT NULL, -- which prod is part of order 
    quantity INT NOT NULL CHECK (quantity > 0),
    prod_price INT NOT NULL CHECK (prod_price >= 0),
    CONSTRAINT fk_order FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    CONSTRAINT fk_product FOREIGN KEY (product_id) REFERENCES Products(product_id),
    UNIQUE(order_id, product_id)
);


CREATE TABLE Inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL, -- which prod is there in  inventory 
    stock_quantity INT NOT NULL CHECK (stock_quantity >= 0),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

