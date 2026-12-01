-- create table for customer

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

-- create table for products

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

--create table for orders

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

-- create table for order items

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


-- create table for payments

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

-- check all tables created or not 

select table_name from information_schema.tables
where table_schema = 'public'
and table_type = 'BASE TABLE' 
order by table_name;