use rohit;


CREATE DATABASE EcommerceDB;

USE EcommerceDB;
USE EcommerceDB;
-- =====================================
-- E-COMMERCE BUSINESS ANALYTICS PROJECT
-- =====================================

-- SECTION 1: BASIC SQL QUERIES

SHOW DATABASES;

SELECT DATABASE();

USE EcommerceDB;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50),
    signup_date DATE
);


CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2),
    cost DECIMAL(10,2)
);


CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);


CREATE TABLE order_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),

    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);


CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_method VARCHAR(30),
    payment_status VARCHAR(30),
    amount DECIMAL(10,2),

    FOREIGN KEY (order_id)
    REFERENCES orders(order_id)
);


CREATE TABLE returns (
    return_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    return_date DATE,
    return_reason VARCHAR(100),

    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);

SHOW TABLES;
DESCRIBE customers;


INSERT INTO customers
(customer_name, email, city, signup_date)
VALUES
('Rahul Sharma', 'rahul@gmail.com', 'Mumbai', '2025-01-10'),
('Amit Verma', 'amit@gmail.com', 'Pune', '2025-01-15'),
('Priya Patel', 'priya@gmail.com', 'Delhi', '2025-02-01'),
('Neha Singh', 'neha@gmail.com', 'Bangalore', '2025-02-10'),
('Rohit Kumar', 'rohit@gmail.com', 'Hyderabad', '2025-02-15'),
('Sneha Gupta', 'sneha@gmail.com', 'Mumbai', '2025-03-01'),
('Vikas Yadav', 'vikas@gmail.com', 'Pune', '2025-03-10'),
('Anjali Mehta', 'anjali@gmail.com', 'Delhi', '2025-03-15'),
('Karan Shah', 'karan@gmail.com', 'Ahmedabad', '2025-04-01'),
('Pooja Joshi', 'pooja@gmail.com', 'Jaipur', '2025-04-10'),
('Arjun Reddy', 'arjun@gmail.com', 'Hyderabad', '2025-04-15'),
('Kavita Rao', 'kavita@gmail.com', 'Bangalore', '2025-05-01'),
('Manish Jain', 'manish@gmail.com', 'Mumbai', '2025-05-10'),
('Riya Das', 'riya@gmail.com', 'Kolkata', '2025-05-15'),
('Suresh Nair', 'suresh@gmail.com', 'Chennai', '2025-06-01'),
('Divya Kapoor', 'divya@gmail.com', 'Delhi', '2025-06-10'),
('Nikhil Roy', 'nikhil@gmail.com', 'Kolkata', '2025-06-15'),
('Simran Kaur', 'simran@gmail.com', 'Chandigarh', '2025-07-01'),
('Akash Mishra', 'akash@gmail.com', 'Lucknow', '2025-07-10'),
('Meera Iyer', 'meera@gmail.com', 'Chennai', '2025-07-15');


INSERT INTO products
(product_name, category, price, cost)
VALUES
('Laptop', 'Electronics', 55000, 42000),
('Smartphone', 'Electronics', 25000, 18000),
('Headphones', 'Electronics', 2000, 900),
('Smart Watch', 'Electronics', 5000, 2800),
('Keyboard', 'Accessories', 1500, 700),
('Mouse', 'Accessories', 800, 350),
('Office Chair', 'Furniture', 7000, 4500),
('Study Table', 'Furniture', 6000, 3800),
('T-Shirt', 'Fashion', 800, 400),
('Jeans', 'Fashion', 1800, 950),
('Shoes', 'Fashion', 3000, 1600),
('Backpack', 'Accessories', 1200, 600),
('Refrigerator', 'Appliances', 30000, 24000),
('Washing Machine', 'Appliances', 22000, 17000),
('Microwave', 'Appliances', 10000, 7200);


INSERT INTO orders
(customer_id, order_date, order_status)
VALUES
(1, '2025-01-20', 'Delivered'),
(2, '2025-01-22', 'Delivered'),
(3, '2025-02-05', 'Delivered'),
(4, '2025-02-12', 'Shipped'),
(5, '2025-02-20', 'Delivered'),
(1, '2025-03-05', 'Delivered'),
(6, '2025-03-10', 'Cancelled'),
(7, '2025-03-15', 'Delivered'),
(8, '2025-03-20', 'Delivered'),
(9, '2025-04-02', 'Delivered'),
(10, '2025-04-08', 'Processing'),
(2, '2025-04-15', 'Delivered'),
(11, '2025-04-20', 'Delivered'),
(12, '2025-05-03', 'Delivered'),
(13, '2025-05-10', 'Shipped'),
(14, '2025-05-15', 'Delivered'),
(15, '2025-05-20', 'Delivered'),
(3, '2025-06-02', 'Delivered'),
(16, '2025-06-08', 'Cancelled'),
(17, '2025-06-12', 'Delivered'),
(18, '2025-06-15', 'Delivered'),
(19, '2025-06-18', 'Processing'),
(20, '2025-06-20', 'Delivered'),
(1, '2025-07-01', 'Delivered'),
(5, '2025-07-05', 'Delivered'),
(7, '2025-07-10', 'Shipped'),
(9, '2025-07-15', 'Delivered'),
(11, '2025-07-20', 'Delivered'),
(13, '2025-08-01', 'Processing'),
(15, '2025-08-05', 'Delivered');


INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 55000),
(1, 3, 2, 2000),
(2, 2, 1, 25000),
(2, 5, 1, 1500),
(3, 4, 1, 5000),
(3, 6, 2, 800),
(4, 1, 1, 55000),
(5, 7, 1, 7000),
(5, 12, 2, 1200),
(6, 2, 1, 25000),
(6, 3, 1, 2000),
(7, 10, 1, 1800),
(8, 8, 1, 6000),
(8, 9, 2, 800),
(9, 11, 1, 3000),
(9, 12, 1, 1200),
(10, 13, 1, 30000),
(11, 5, 2, 1500),
(12, 14, 1, 22000),
(12, 6, 1, 800),
(13, 1, 1, 55000),
(14, 15, 1, 10000),
(14, 3, 2, 2000),
(15, 2, 1, 25000),
(16, 10, 2, 1800),
(16, 9, 1, 800),
(17, 7, 1, 7000),
(18, 4, 2, 5000),
(18, 5, 1, 1500),
(19, 13, 1, 30000),
(20, 8, 1, 6000),
(20, 12, 2, 1200),
(21, 11, 1, 3000),
(21, 6, 2, 800),
(22, 14, 1, 22000),
(23, 15, 1, 10000),
(23, 3, 1, 2000),
(24, 1, 1, 55000),
(25, 2, 2, 25000),
(25, 5, 1, 1500),
(26, 7, 1, 7000),
(27, 10, 1, 1800),
(27, 11, 1, 3000),
(28, 4, 1, 5000),
(29, 13, 1, 30000),
(30, 14, 1, 22000);


INSERT INTO payments
(order_id, payment_method, payment_status, amount)
VALUES
(1, 'UPI', 'Successful', 59000),
(2, 'Credit Card', 'Successful', 26500),
(3, 'UPI', 'Successful', 6600),
(4, 'Debit Card', 'Successful', 55000),
(5, 'COD', 'Successful', 9400),
(6, 'UPI', 'Successful', 27000),
(7, 'UPI', 'Failed', 0),
(8, 'Credit Card', 'Successful', 7600),
(9, 'COD', 'Successful', 4200),
(10, 'UPI', 'Successful', 30000),
(11, 'UPI', 'Pending', 3000),
(12, 'Credit Card', 'Successful', 22800),
(13, 'Debit Card', 'Successful', 55000),
(14, 'UPI', 'Successful', 14000),
(15, 'Credit Card', 'Successful', 25000),
(16, 'COD', 'Successful', 4400),
(17, 'UPI', 'Successful', 7000),
(18, 'UPI', 'Successful', 11500),
(19, 'Credit Card', 'Failed', 0),
(20, 'Debit Card', 'Successful', 8400),
(21, 'COD', 'Successful', 4600),
(22, 'UPI', 'Pending', 22000),
(23, 'UPI', 'Successful', 12000),
(24, 'Credit Card', 'Successful', 55000),
(25, 'UPI', 'Successful', 51500),
(26, 'Debit Card', 'Successful', 7000),
(27, 'COD', 'Successful', 4800),
(28, 'UPI', 'Successful', 5000),
(29, 'UPI', 'Pending', 30000),
(30, 'Credit Card', 'Successful', 22000);


INSERT INTO returns
(order_id, product_id, return_date, return_reason)
VALUES
(1, 3, '2025-01-25', 'Damaged Product'),
(3, 6, '2025-02-10', 'Wrong Product'),
(5, 12, '2025-02-25', 'Not As Expected'),
(9, 11, '2025-04-10', 'Size Issue'),
(12, 6, '2025-04-20', 'Defective Product'),
(16, 10, '2025-05-20', 'Size Issue'),
(20, 12, '2025-06-18', 'Damaged Product'),
(27, 11, '2025-07-20', 'Not As Expected');


SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_products
FROM products;

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT COUNT(*) AS total_order_items
FROM order_items;

SELECT COUNT(*) AS total_payments
FROM payments;

SELECT COUNT(*) AS total_returns
FROM returns;

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_products
FROM products;

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT
SUM(quantity * unit_price) AS total_revenue
FROM order_items;

SELECT
c.customer_name,
SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 5;

SELECT
p.product_name,
SUM(oi.quantity) AS total_sold
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_sold DESC;

SELECT
MONTH(order_date) AS month_number,
SUM(oi.quantity * oi.unit_price) AS monthly_sales
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY MONTH(order_date)
ORDER BY month_number;


-- SECTION 2: ADVANCED SQL QUERIES
WITH customer_sales AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_spent
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT *
FROM customer_sales
ORDER BY total_spent DESC
LIMIT 5;

SELECT
    product_name,
    price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

SELECT
    product_name,
    category,
    price,
    RANK() OVER (
        PARTITION BY category
        ORDER BY price DESC
    ) AS product_rank
FROM products;

WITH ranked_products AS (
    SELECT
        product_name,
        category,
        price,
        DENSE_RANK() OVER (
            PARTITION BY category
            ORDER BY price DESC
        ) AS product_rank
    FROM products
)
SELECT *
FROM ranked_products
WHERE product_rank <= 3;

WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
),
sales_comparison AS (
    SELECT
        sales_month,
        revenue,
        LAG(revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM monthly_sales
)
SELECT
    sales_month,
    revenue,
    previous_month_revenue,
    ROUND(
        (revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,
        2
    ) AS growth_percentage
FROM sales_comparison;

SELECT
    c.customer_id,
    c.customer_name,
    DATEDIFF(
        '2025-09-01',
        MAX(o.order_date)
    ) AS recency,
    COUNT(DISTINCT o.order_id) AS frequency,
    SUM(oi.quantity * oi.unit_price) AS monetary
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name;

SELECT *
FROM customers
WHERE customer_name IS NULL
   OR email IS NULL
   OR city IS NULL
   OR signup_date IS NULL;
   
   SELECT
    email,
    COUNT(*) AS duplicate_count
FROM customers
GROUP BY email
HAVING COUNT(*) > 1;

SELECT *
FROM products
WHERE price <= 0
   OR cost <= 0;
   
   SELECT
    o.order_id,
    o.customer_id
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- SECTION 3: DATA QUALITY AND KPI ANALYSIS
SELECT
    payment_status,
    COUNT(*) AS total_payments
FROM payments
GROUP BY payment_status;

SELECT
    return_reason,
    COUNT(*) AS total_returns
FROM returns
GROUP BY return_reason
ORDER BY total_returns DESC;

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

SELECT
    product_name,
    price,
    cost,
    (price - cost) AS profit_per_unit
FROM products
ORDER BY profit_per_unit DESC;

SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT o.customer_id) AS total_customers,
    SUM(oi.quantity * oi.unit_price) AS gross_revenue,
    SUM(oi.quantity) AS total_units_sold
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id;
    
    SELECT
    o.order_id,
    SUM(oi.quantity * oi.unit_price) AS order_amount,
    p.amount AS payment_amount,
    p.payment_status
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY
    o.order_id,
    p.amount,
    p.payment_status
HAVING order_amount <> payment_amount;

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

SELECT
    payment_status,
    COUNT(*) AS total_payments,
    SUM(amount) AS total_payment_amount
FROM payments
GROUP BY payment_status
ORDER BY total_payments DESC;

SELECT
    o.order_id,
    o.order_status,
    SUM(oi.quantity * oi.unit_price) AS order_amount,
    p.amount AS payment_amount,
    p.payment_status
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY
    o.order_id,
    o.order_status,
    p.amount,
    p.payment_status
HAVING order_amount <> payment_amount
ORDER BY o.order_id;

WITH order_totals AS (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS gross_amount
    FROM order_items
    GROUP BY order_id
),
returned_totals AS (
    SELECT
        r.order_id,
        SUM(oi.quantity * oi.unit_price) AS returned_amount
    FROM returns r
    JOIN order_items oi
        ON r.order_id = oi.order_id
        AND r.product_id = oi.product_id
    GROUP BY r.order_id
)
SELECT
    SUM(ot.gross_amount) AS gross_revenue,
    SUM(COALESCE(rt.returned_amount, 0)) AS returned_value,
    SUM(
        ot.gross_amount - COALESCE(rt.returned_amount, 0)
    ) AS net_revenue
FROM orders o
JOIN order_totals ot
    ON o.order_id = ot.order_id
JOIN payments p
    ON o.order_id = p.order_id
LEFT JOIN returned_totals rt
    ON o.order_id = rt.order_id
WHERE o.order_status = 'Delivered'
  AND p.payment_status = 'Successful';
  
  SELECT
    p.category,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS gross_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
JOIN payments pay
    ON o.order_id = pay.order_id
WHERE o.order_status = 'Delivered'
  AND pay.payment_status = 'Successful'
GROUP BY p.category
ORDER BY gross_revenue DESC;

SELECT
    p.product_name,
    p.category,
    COUNT(*) AS total_returns
FROM returns r
JOIN products p
    ON r.product_id = p.product_id
GROUP BY
    p.product_name,
    p.category
ORDER BY total_returns DESC;

USE EcommerceDB;

WITH returned_items AS (
    SELECT
        r.order_id,
        r.product_id,
        SUM(oi.quantity * oi.unit_price) AS returned_value
    FROM returns r
    JOIN order_items oi
        ON r.order_id = oi.order_id
        AND r.product_id = oi.product_id
    GROUP BY
        r.order_id,
        r.product_id
)
SELECT
    o.order_id,
    o.order_date,
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    c.customer_name,
    c.city,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,

    (oi.quantity * oi.unit_price) AS gross_sales,

    COALESCE(ri.returned_value, 0) AS returned_value,

    CASE
        WHEN o.order_status = 'Delivered'
         AND pay.payment_status = 'Successful'
        THEN
            (oi.quantity * oi.unit_price)
            - COALESCE(ri.returned_value, 0)
        ELSE 0
    END AS net_revenue,

    o.order_status,
    pay.payment_method,
    pay.payment_status

FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN payments pay
    ON o.order_id = pay.order_id
LEFT JOIN returned_items ri
    ON o.order_id = ri.order_id
    AND oi.product_id = ri.product_id

ORDER BY o.order_date, o.order_id;



-- SECTION 4: BUSINESS INSIGHTS

-- 1. Top Revenue Generating Products

SELECT
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_name
ORDER BY total_revenue DESC;

-- 2. Category-wise Revenue Analysis

SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN orders o
    ON oi.order_id = o.order_id
JOIN payments pay
    ON o.order_id = pay.order_id
WHERE o.order_status = 'Delivered'
AND pay.payment_status = 'Successful'
GROUP BY p.category
ORDER BY total_revenue DESC;

-- 3. Monthly Sales Analysis

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'Delivered'
AND p.payment_status = 'Successful'
GROUP BY sales_month
ORDER BY sales_month;

-- 4. Payment Method Analysis

SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_payment_amount
FROM payments
WHERE payment_status = 'Successful'
GROUP BY payment_method
ORDER BY total_payment_amount DESC;

-- 5. Customer Order Frequency Analysis

SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC;

-- 6. Repeat Customer Analysis

SELECT
    COUNT(*) AS repeat_customers
FROM (
    SELECT
        customer_id
    FROM orders
    GROUP BY customer_id
    HAVING COUNT(order_id) > 1
) AS customer_orders;

-- 7. Average Order Value Analysis

SELECT
    ROUND(AVG(amount), 2) AS average_order_value
FROM payments
WHERE payment_status = 'Successful';

-- 8. Top Revenue Generating Customers

SELECT
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'Delivered'
AND p.payment_status = 'Successful'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC;

-- 9. Top 5 Cities by Revenue

SELECT
    c.city,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN payments p
    ON o.order_id = p.order_id
WHERE o.order_status = 'Delivered'
AND p.payment_status = 'Successful'
GROUP BY c.city
ORDER BY total_revenue DESC
LIMIT 5;

-- 10. Order Delivery Analysis

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;
























