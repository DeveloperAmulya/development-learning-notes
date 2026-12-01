-- inserting records into customers table 
INSERT INTO customers (
    first_name,
    last_name,
    email,
    phone,
    city,
    state,
    country
)
SELECT
    'Customer' || n,
    'User' || n,
    'customer' || n || '@example.com',
    '9' || LPAD(n::TEXT, 9, '0'),
    (ARRAY[
        'Hyderabad', 'Bangalore', 'Chennai',
        'Mumbai', 'Pune', 'Delhi',
        'Vijayawada', 'Kochi', 'Jaipur', 'Warangal'
    ])[((n - 1) % 10) + 1],
    (ARRAY[
        'Telangana', 'Karnataka', 'Tamil Nadu',
        'Maharashtra', 'Maharashtra', 'Delhi',
        'Andhra Pradesh', 'Kerala', 'Rajasthan', 'Telangana'
    ])[((n - 1) % 10) + 1],
    'India'
FROM generate_series(1, 2000) AS n;

SELECT COUNT(*) AS total_customers
FROM customers;

select * from customers;

-- inserting records into product table
INSERT INTO products (
    product_name,
    category,
    sku,
    price,
    stock_quantity,
    is_active
)
SELECT
    'Product ' || n,
    (ARRAY[
        'Electronics',
        'Accessories',
        'Audio',
        'Wearables',
        'Home Appliances'
    ])[((n - 1) % 5) + 1],
    'SKU' || LPAD(n::TEXT, 5, '0'),
    (500 + (n * 137 % 50000))::NUMERIC(10,2),
    (n * 17 % 200),
    CASE WHEN n % 10 = 0 THEN FALSE ELSE TRUE END
FROM generate_series(1, 500) AS n;

SELECT COUNT(*) AS total_products
FROM products;

select * from products;


--inserting records into orders
INSERT INTO orders (
    customer_id,
    order_date,
    order_status,
    total_amount
)
SELECT
    (1 + floor(random() * 2000))::BIGINT,
    CURRENT_TIMESTAMP - (random() * 365 * INTERVAL '1 day'),
    (ARRAY[
        'Pending',
        'Processing',
        'Shipped',
        'Delivered',
        'Cancelled'
    ])[1 + floor(random() * 5)::INTEGER],
    (100 + random() * 49900)::NUMERIC(12,2)
FROM generate_series(1, 5000);

SELECT COUNT(*) AS total_orders
FROM orders;

select * from orders;

--inserting records into order items table
INSERT INTO order_items (
    order_id,
    product_id,
    quantity,
    unit_price,
    subtotal
)
SELECT
    o.order_id,
    p.product_id,
    q.quantity,
    p.price,
    (q.quantity * p.price)::NUMERIC(12,2)
FROM orders o
CROSS JOIN LATERAL (
    SELECT product_id, price
    FROM products
    ORDER BY random()
    LIMIT 3
) p
CROSS JOIN LATERAL (
    SELECT (1 + floor(random() * 5))::INTEGER AS quantity
) q;

SELECT product_id, price
FROM products
ORDER BY random()
LIMIT 3;

select count(unit_price) from order_items;

-- insert records into payments
INSERT INTO payments (
    order_id,
    payment_method,
    payment_status,
    payment_amount,
    payment_date,
    transaction_reference
)
SELECT
    order_id,
    (ARRAY[
        'UPI',
        'Credit Card',
        'Debit Card',
        'Net Banking',
        'Cash On Delivery'
    ])[1 + (n % 5)],
    (ARRAY[
        'Completed',
        'Pending',
        'Failed',
        'Refunded'
    ])[1 + (n % 4)],
    total_amount,
    CURRENT_TIMESTAMP - (random() * 365 * INTERVAL '1 day'),
    'TXN' || LPAD(n::TEXT, 6, '0')
FROM (
    SELECT
        order_id,
        total_amount,
        ROW_NUMBER() OVER (ORDER BY order_id) AS n
    FROM orders
    ORDER BY order_id
    LIMIT 3000
) AS payment_data;

SELECT COUNT(*) AS total_payments
FROM payments;

SELECT 'customers' AS table_name, COUNT(*) AS total_records FROM customers
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'payments', COUNT(*) FROM payments;