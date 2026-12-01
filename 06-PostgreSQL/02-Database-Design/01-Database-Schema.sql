CREATE TABLE customers(
customer_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
first_name VARCHAR(100) NOT NULL,
last_name VARCHAR(100) NOT NULL,
email VARCHAR(255) UNIQUE NOT NULL,
phone VARCHAR(20),
city VARCHAR(100),
state VARCHAR(100),
country VARCHAR(100) DEFAULT 'India',
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

select * from customers;

select column_name, data_type, is_nullable from information_schema.columns
where table_name = 'customers'
ORDER BY ordinal_position;

CREATE TABLE products(
product_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
product_name VARCHAR(200) NOT NULL,
category VARCHAR(100) NOT NULL,
sku varchar(50) unique not null,
price NUMERIC(10,2) NOT NULL CHECK (price>=0),
stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
is_active BOOLEAN DEFAULT TRUE,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
select table_name from information_schema.tables 
where table_schema = 'public';


create table orders(
order_id bigint generated always as identity primary key,
customer_id bigint not null,
order_date timestamp default current_timestamp,
order_status varchar(30) not null default 'pending',
total_amount numeric(12,2) not null check(total_amount>=0),

constraint fk_orders_customer foreign key(customer_id)
references customers(customer_id),

constraint chk_order_status 
check(order_status in('pending', 'processing', 'shipped', 'delivered', 'cancelled'))
);

select column_name, data_type, is_nullable from information_schema.columns where
table_name = 'orders';

create table order_items(
order_item_id bigint generated always as identity primary key,
order_id bigint not null,
product_id bigint not null,
quantity integer not null check(quantity >0),
unit_price numeric(12,2) not null check(unit_price>=0),
subtotal numeric(12,2) not null check(subtotal >=0),

constraint fk_order_items_order foreign key(order_id)
references orders(order_id),

constraint fk_product_item_products foreign key(product_id)
references products(product_id)

);

select column_name, data_type, is_nullable from 
information_schema.columns 
where table_name = 'order_items';

create table payments(
payment_id bigint generated always as identity primary key,
order_id bigint unique not null,
payment_method varchar(30) not null,
payment_status varchar(30) not null,
payment_amount numeric(12,2) not null check(payment_amount>0),
payment_date timestamp default current_timestamp,
transaction_reference varchar(100) unique,

constraint fk_payments_orders 
foreign key(order_id)
references orders(order_id),

constraint chk_payment_method 
check(payment_method in('UPI', 'Credit Card', 'Debit Card', 'Net Banking', 'Cash On Delivery')),

constraint chk_payment_status
check(payment_status in('Pending', 'Completed', 'Failed', 'Refunded'))
);

SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'payments'
ORDER BY ordinal_position;


select table_name from information_schema.tables
where table_schema = 'public'
and table_type = 'BASE TABLE' 
order by table_name;


insert into customers(first_name, last_name, email, phone, city, state, country)
VALUES
('Rahul', 'Sharma', 'rahul@gmail.com', '9876543210', 'Hyderabad', 'Telangana', 'India'),
('Priya', 'Reddy', 'priya@gmail.com', '9876543211', 'Bangalore', 'Karnataka', 'India'),
('Arjun', 'Kumar', 'arjun@gmail.com', '9876543212', 'Chennai', 'Tamil Nadu', 'India'),
('Sneha', 'Patel', 'sneha@gmail.com', '9876543213', 'Mumbai', 'Maharashtra', 'India'),
('Kiran', 'Rao', 'kiran@gmail.com', '9876543214', 'Vijayawada', 'Andhra Pradesh', 'India'),
('Ananya', 'Gupta', 'ananya@gmail.com', '9876543215', 'Delhi', 'Delhi', 'India'),
('Vikram', 'Singh', 'vikram@gmail.com', '9876543216', 'Pune', 'Maharashtra', 'India'),
('Divya', 'Nair', 'divya@gmail.com', '9876543217', 'Kochi', 'Kerala', 'India'),
('Manoj', 'Verma', 'manoj@gmail.com', '9876543218', 'Jaipur', 'Rajasthan', 'India'),
('Kavya', 'Reddy', 'kavya@gmail.com', '9876543219', 'Warangal', 'Telangana', 'India');

select * from customers;

insert into products
(product_name, category, sku, price, stock_quantity, is_active)
values
('Laptop', 'Electronics', 'ELEC001', 55000.00, 25, TRUE),
('Wireless Mouse', 'Accessories', 'ACC001', 750.00, 100, TRUE),
('Mechanical Keyboard', 'Accessories', 'ACC002', 2500.00, 50, TRUE),
('Smartphone', 'Electronics', 'ELEC002', 35000.00, 40, TRUE),
('Headphones', 'Audio', 'AUD001', 1800.00, 75, TRUE),
('Smart Watch', 'Wearables', 'WEAR001', 4500.00, 30, TRUE),
('Monitor', 'Electronics', 'ELEC003', 12000.00, 20, TRUE),
('USB Cable', 'Accessories', 'ACC003', 250.00, 200, TRUE),
('Bluetooth Speaker', 'Audio', 'AUD002', 3200.00, 35, TRUE),
('Laptop Stand', 'Accessories', 'ACC004', 999.00, 60, TRUE);

Select * from products;

ALTER TABLE orders
DROP CONSTRAINT chk_order_status;

ALTER TABLE orders
ADD CONSTRAINT chk_order_status
CHECK (
    order_status IN (
        'Pending',
        'Processing',
        'Shipped',
        'Delivered',
        'Cancelled'
    )
);

SELECT
    conname,
    pg_get_constraintdef(oid)
FROM pg_constraint
WHERE conrelid = 'orders'::regclass
AND contype = 'c';

insert into orders
(customer_id, order_status, total_amount)
values(1, 'Delivered', 55750.00),
(2, 'Shipped', 35000.00),
(3, 'Processing', 6800.00),
(4, 'Delivered', 12000.00),
(5, 'Pending', 4500.00),
(1, 'Delivered', 3200.00),
(6, 'Cancelled', 1800.00),
(7, 'Shipped', 999.00),
(8, 'Processing', 55000.00),
(2, 'Pending', 750.00);

select * from orders;

SELECT o.order_id, o.customer_id, o.order_status,
p.product_id, p.product_name, p.price
FROM orders o, products p;

INSERT INTO order_items
(order_id, product_id, quantity, unit_price, subtotal)
VALUES
(2, 1, 1, 55000.00, 55000.00),
(3, 2, 1, 750.00, 750.00),
(4, 3, 1, 2500.00, 2500.00),
(5, 4, 1, 35000.00, 35000.00),
(6, 5, 1, 1800.00, 1800.00),
(7, 6, 1, 4500.00, 4500.00),
(8, 7, 1, 12000.00, 12000.00),
(9, 8, 1, 250.00, 250.00),
(10, 9, 1, 3200.00, 3200.00),
(11, 10, 1, 999.00, 999.00);

SELECT * FROM order_items
ORDER BY order_item_id;

INSERT INTO payments
(order_id, payment_method, payment_status, payment_amount, transaction_reference)
VALUES
(2, 'UPI', 'Completed', 55750.00, 'TXN10001'),
(3, 'Credit Card', 'Completed', 35000.00, 'TXN10002'),
(4, 'Debit Card', 'Completed', 6800.00, 'TXN10003'),
(5, 'Net Banking', 'Completed', 12000.00, 'TXN10004'),
(6, 'UPI', 'Pending', 4500.00, 'TXN10005'),
(7, 'Credit Card', 'Completed', 3200.00, 'TXN10006'),
(8, 'Cash On Delivery', 'Pending', 1800.00, NULL),
(9, 'UPI', 'Completed', 999.00, 'TXN10008'),
(10, 'Debit Card', 'Failed', 55000.00, 'TXN10009'),
(11, 'UPI', 'Completed', 750.00, 'TXN10010');

SELECT * FROM payments
ORDER BY payment_id;


SELECT 'customers' AS table_name, COUNT(*) AS total_records FROM customers
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'payments', COUNT(*) FROM payments;

TRUNCATE TABLE
    payments,
    order_items,
    orders,
    products,
    customers
RESTART IDENTITY CASCADE;