--Table Creation--

-- Category Table (Fact Table)
-- category_id,	category_name

CREATE TABLE category(
category_id INT PRIMARY KEY,
category_name VARCHAR(20)
)



-- Customer Table  (Fact Table)
-- Customer ID,	first_name,	last_name,	state

CREATE TABLE customer(
customer_id INT PRIMARY KEY,
first_name  VARCHAR(12),
last_name VARCHAR(20),	
state VARCHAR(20),
address VARCHAR(20) DEFAULT ('XXXXX')
)


-- Sellers Table  (Fact Table)
-- seller_id, seller_name, origin

CREATE TABLE seller(
seller_id INT PRIMARY KEY, 
seller_name VARCHAR(25), 
origin VARCHAR(10)
)


-- Products Table  (Dim Table - FK(category_id    Category table)  )
-- product_id, product_name, price, cogs, category_id

CREATE TABLE product(
product_id INT PRIMARY KEY, 
product_name VARCHAR(50),
price FLOAT,
cogs FLOAT, 
category_id INT,   -- fk
CONSTRAINT product_fk_category FOREIGN KEY(category_id) REFERENCES category(category_id)  
)


-- Orders Table  (Dim Table - FK(customer_id    Customer table,  seller_id    Sellers table)  )
-- order_id, order_date, customer_id, seller_id, order_status


CREATE TABLE orders(
order_id INT PRIMARY KEY, 
order_date DATE, 
customer_id INT, -- fk
seller_id INT,   -- fk
order_status VARCHAR(12),
CONSTRAINT orders_fk_customer FOREIGN KEY(customer_id) REFERENCES customer(customer_id),
CONSTRAINT orders_fk_seller FOREIGN KEY(seller_id) REFERENCES seller(seller_id)
)



-- Order_Items Table  (Dim Table - FK(order_id     Orders table, product_id    product table)  )
-- order_item_id, order_id,	product_id,	quantity, price_per_unit


CREATE TABLE order_item(
order_item_id INT PRIMARY KEY, 
order_id INT,   -- fk
product_id INT, -- fk
quantity INT,   
price_per_unit FLOAT,
CONSTRAINT orderitem_fk_order FOREIGN KEY(order_id) REFERENCES orders(order_id),
CONSTRAINT orderitem_fk_product FOREIGN KEY(product_id) REFERENCES product(product_id)
)



-- Payment Table  (Dim Table - FK(order_id    Orders table)  )
-- payment_id, order_id, payment_date, payment_status


CREATE TABLE payment(
payment_id INT PRIMARY KEY, 
order_id INT,     -- fk
payment_date DATE, 
payment_status VARCHAR(20),
CONSTRAINT payment_fk_order FOREIGN KEY(order_id) REFERENCES orders(order_id)  
)


-- Inventory Table  (Dim Table - FK(product_id    product table, warehouse_id    !!!!!)  )
-- inventory_id, product_id, stock,	warehouse_id, last_stock_date

CREATE TABLE inventory(
inventory_id INT PRIMARY KEY, 
product_id INT,   -- fk 
stock INT,	
warehouse_id INT, 
last_stock_date DATE,
CONSTRAINT inventory_fk_product FOREIGN KEY(product_id) REFERENCES product(product_id)  
)



-- Shipping Table  (Dim Table - FK(order_id    Orders table)  )
-- shipping_id, order_id, shipping_date, return_date, shipping providers, delivery_status


CREATE TABLE shipping(
shipping_id INT PRIMARY KEY, 
order_id INT,   -- fk 
shipping_date DATE,	 
return_date DATE,
shipping_providers VARCHAR(10),
delivery_status VARCHAR(10),
CONSTRAINT shipping_fk_orders FOREIGN KEY(order_id) REFERENCES orders(order_id)  
)




-- DROP TABLE category
-- DROP TABLE customer
-- DROP TABLE order_item
-- DROP TABLE orders
-- DROP TABLE product
-- DROP TABLE seller
-- DROP TABLE inventory
-- DROP TABLE shipping