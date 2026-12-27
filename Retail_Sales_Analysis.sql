CREATE DATABASE retail_sales_analysis_db;

USE retail_sales_analysis_db;
SELECT DATABASE();

USE retail_sales_analysis_db;

CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100),
    gender VARCHAR(20),
    age INT,
    city VARCHAR(50),
    state VARCHAR(50),
    signup_date DATE
);

CREATE TABLE products (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    cost_price DECIMAL(10,2),
    selling_price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    order_date DATE,
    customer_id VARCHAR(20),
    product_id VARCHAR(20),
    quantity INT,
    discount DECIMAL(10,2),
    payment_mode VARCHAR(50),
    store_city VARCHAR(50)
);

SHOW TABLES;

USE retail_sales_analysis_db;

SELECT COUNT(*) AS total_customers
FROM customers;


USE retail_sales_analysis_db;
SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_products
FROM products;

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT *
FROM orders
LIMIT 10;

USE retail_sales_analysis_db;

SELECT 'customers' AS table_name,
       COUNT(*) AS total_records
FROM customers

UNION ALL

SELECT 'products',
       COUNT(*)
FROM products

UNION ALL

SELECT 'orders',
       COUNT(*)
FROM orders;

SELECT *
FROM orders
ORDER BY order_date DESC
LIMIT 10;

SELECT DISTINCT category
FROM products;

SELECT DISTINCT sub_category
FROM products;

SELECT COUNT(DISTINCT category) AS total_categories
FROM products;

SELECT DISTINCT category
FROM products;

SELECT DISTINCT sub_category
FROM products;

SELECT COUNT(DISTINCT category) AS total_categories
FROM products;

SELECT 
    category,
    COUNT(*) AS total_products
FROM products
GROUP BY category;

SELECT 
    category,
    COUNT(*) AS total_products
FROM products
GROUP BY category;

SELECT
    category,
    COUNT(*) AS total_products
FROM products
GROUP BY category
ORDER BY total_products DESC;

SELECT
    AVG(selling_price) AS average_selling_price
FROM products;

SELECT
    AVG(selling_price) AS average_selling_price
FROM products;

SELECT MAX(selling_price) AS highest_price
FROM products;

SELECT MAX(selling_price) AS highest_price
FROM products;
SELECT MIN(selling_price) AS lowest_price
FROM products;

SELECT SUM(selling_price) AS total_selling_price
FROM products;
SELECT
    MAX(selling_price) AS highest_price
FROM products;


SELECT
    product_name,
    selling_price
FROM products
ORDER BY selling_price DESC
LIMIT 1;


SELECT
    payment_mode,
    COUNT(*) AS total_orders
FROM orders
GROUP BY payment_mode
ORDER BY total_orders DESC;

SELECT
    payment_mode,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage
FROM orders
GROUP BY payment_mode
ORDER BY total_orders DESC;

SELECT
    SUM(quantity) AS total_quantity_sold
FROM orders;

SELECT
    SUM(
        o.quantity * p.selling_price *
        (1 - o.discount / 100)
    ) AS total_revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id;
    
    
    
    
SELECT
    SUM(
        o.quantity * p.selling_price *
        (1 - o.discount / 100)
    ) AS total_revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id;
    
    SELECT
    ROUND(
        SUM(o.quantity * p.selling_price *
        (1 - o.discount / 100.0))
        / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM orders o
JOIN products p
    ON o.product_id = p.product_id;
    
    SELECT
    ROUND(
        SUM(o.quantity * p.selling_price *
        (1 - o.discount / 100.0))
        / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value
FROM orders o
JOIN products p
    ON o.product_id = p.product_id;
    
    SELECT
    p.category,
    ROUND(
        SUM(o.quantity * p.selling_price *
        (1 - o.discount / 100.0)),
        2
    ) AS total_revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

SELECT
    p.sub_category,
    ROUND(
        SUM(
            o.quantity *
            (p.selling_price - p.cost_price) *
            (1 - o.discount / 100.0)
        ), 2
    ) AS total_profit
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.sub_category
ORDER BY total_profit DESC;

SELECT
    c.customer_id,
    c.customer_name,
    ROUND(
        SUM(
            o.quantity * p.selling_price *
            (1 - o.discount / 100.0)
        ), 2
    ) AS total_revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
JOIN customers c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC
LIMIT 10;


SELECT
    p.product_id,
    p.product_name,
    SUM(o.quantity) AS total_quantity_sold
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;

SELECT
    p.product_id,
    p.product_name,
    SUM(o.quantity) AS total_quantity_sold
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold ASC
LIMIT 5;

SELECT
    MONTH(o.order_date) AS month_number,
    MONTHNAME(o.order_date) AS month_name,
    ROUND(
        SUM(
            o.quantity * p.selling_price *
            (1 - o.discount / 100.0)
        ), 2
    ) AS total_revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
WHERE YEAR(o.order_date) = 2025
GROUP BY
    MONTH(o.order_date),
    MONTHNAME(o.order_date)
ORDER BY month_number;

SELECT
    MONTHNAME(o.order_date) AS month_name,
    ROUND(
        SUM(
            o.quantity * p.selling_price *
            (1 - o.discount / 100.0)
        ), 2
    ) AS total_revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
WHERE YEAR(o.order_date) = 2025
GROUP BY MONTH(o.order_date), MONTHNAME(o.order_date)
ORDER BY total_revenue DESC
LIMIT 1;

SELECT
    o.store_city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(
        SUM(
            o.quantity * p.selling_price *
            (1 - o.discount / 100.0)
        ), 2
    ) AS total_revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
GROUP BY o.store_city
ORDER BY total_revenue DESC;

SELECT
    payment_mode,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage_share
FROM orders
GROUP BY payment_mode
ORDER BY total_orders DESC;

SELECT
    p.product_id,
    p.product_name,
    ROUND(
        SUM(
            o.quantity *
            (
                p.selling_price * (1 - o.discount / 100.0)
                - p.cost_price
            )
        ), 2
    ) AS total_profit
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
HAVING total_profit < 0
ORDER BY total_profit ASC;

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT o.order_id) > 5
ORDER BY total_orders DESC;

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL;

SELECT
    p.product_id,
    p.product_name
FROM products p
LEFT JOIN orders o
    ON p.product_id = o.product_id
WHERE o.product_id IS NULL;

SELECT
    p.category,
    ROUND(AVG(o.discount), 2) AS average_discount
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY average_discount DESC;

SELECT
    order_id,
    order_date,
    customer_id,
    discount
FROM orders
WHERE discount > (
    SELECT AVG(discount)
    FROM orders
)
ORDER BY discount DESC;

SELECT
    p1.product_id,
    p1.product_name,
    p1.category,
    p1.selling_price
FROM products p1
WHERE p1.selling_price > (
    SELECT AVG(p2.selling_price)
    FROM products p2
    WHERE p2.category = p1.category
)
ORDER BY p1.category, p1.selling_price DESC;

			
            
            
            SELECT
    CASE
        WHEN age < 25 THEN 'Below 25'
        WHEN age BETWEEN 25 AND 34 THEN '25-34'
        WHEN age BETWEEN 35 AND 44 THEN '35-44'
        ELSE '45 and above'
    END AS age_group,
    COUNT(*) AS total_customers
FROM customers
GROUP BY age_group
ORDER BY age_group;

SELECT
    CASE
        WHEN age < 25 THEN 'Below 25'
        WHEN age BETWEEN 25 AND 34 THEN '25-34'
        WHEN age BETWEEN 35 AND 44 THEN '35-44'
        ELSE '45 and above'
    END AS age_group,
    COUNT(*) AS total_customers
FROM customers
GROUP BY age_group
ORDER BY age_group;


SELECT
    CASE
        WHEN c.age < 25 THEN 'Below 25'
        WHEN c.age BETWEEN 25 AND 34 THEN '25-34'
        WHEN c.age BETWEEN 35 AND 44 THEN '35-44'
        ELSE '45 and above'
    END AS age_group,
    ROUND(
        SUM(o.quantity * p.selling_price *
        (1 - o.discount / 100)), 2
    ) AS total_revenue
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN products p
    ON o.product_id = p.product_id
GROUP BY age_group
ORDER BY age_group;

SELECT
    c.gender,
    ROUND(
        SUM(o.quantity * p.selling_price *
        (1 - o.discount / 100)), 2
    ) AS total_revenue
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN products p
    ON o.product_id = p.product_id
GROUP BY c.gender
ORDER BY total_revenue DESC;


SELECT DISTINCT
    c.customer_id,
    c.customer_name,
    c.signup_date
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE c.signup_date >= '2024-01-01'
  AND c.signup_date < '2025-01-01'
  AND o.order_date >= '2025-01-01'
  AND o.order_date < '2026-01-01'
ORDER BY c.customer_id;


SELECT
    DAYNAME(order_date) AS weekday,
    COUNT(*) AS total_orders
FROM orders
GROUP BY DAYNAME(order_date)
ORDER BY total_orders DESC;

SELECT
    QUARTER(o.order_date) AS quarter,
    ROUND(
        SUM(o.quantity * p.selling_price *
        (1 - o.discount / 100)), 2
    ) AS total_revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
WHERE YEAR(o.order_date) = 2025
GROUP BY QUARTER(o.order_date)
ORDER BY quarter;

SELECT
    MAX(selling_price) AS second_highest_price
FROM products
WHERE selling_price < (
    SELECT MAX(selling_price)
    FROM products
);

SELECT
    p.category,
    p.product_name,
    ROUND(
        SUM(o.quantity * p.selling_price *
        (1 - o.discount / 100)), 2
    ) AS total_revenue,
    RANK() OVER (
        PARTITION BY p.category
        ORDER BY SUM(
            o.quantity * p.selling_price *
            (1 - o.discount / 100)
        ) DESC
    ) AS product_rank
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.category, p.product_id, p.product_name;


CREATE VIEW sales_summary AS
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    ROUND(
        SUM(o.quantity * p.selling_price *
        (1 - o.discount / 100)), 2
    ) AS monthly_revenue
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m');

SELECT
    sales_month,
    monthly_revenue,
    SUM(monthly_revenue) OVER (
        ORDER BY sales_month
    ) AS running_total
FROM sales_summary
ORDER BY sales_month;

