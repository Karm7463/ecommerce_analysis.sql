-- ============================================================
--  E-COMMERCE SQL DATA ANALYSIS
--  Tool: MySQL
--  Dataset: Ecommerce_SQL_Database (custom)
--  Author: Data Analyst Intern
-- ============================================================


-- ============================================================
-- SECTION 1: DATABASE & TABLE SETUP
-- ============================================================

CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

-- Table: customers
CREATE TABLE IF NOT EXISTS customers (
    customer_id   INT PRIMARY KEY AUTO_INCREMENT,
    name          VARCHAR(100) NOT NULL,
    email         VARCHAR(100) UNIQUE NOT NULL,
    city          VARCHAR(50),
    signup_date   DATE
);

-- Table: products
CREATE TABLE IF NOT EXISTS products (
    product_id    INT PRIMARY KEY AUTO_INCREMENT,
    product_name  VARCHAR(100) NOT NULL,
    category      VARCHAR(50),
    price         DECIMAL(10,2) NOT NULL,
    stock         INT DEFAULT 0
);

-- Table: orders
CREATE TABLE IF NOT EXISTS orders (
    order_id      INT PRIMARY KEY AUTO_INCREMENT,
    customer_id   INT,
    order_date    DATE,
    status        VARCHAR(20) DEFAULT 'pending',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Table: order_items
CREATE TABLE IF NOT EXISTS order_items (
    item_id       INT PRIMARY KEY AUTO_INCREMENT,
    order_id      INT,
    product_id    INT,
    quantity      INT NOT NULL,
    unit_price    DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


-- ============================================================
-- SECTION 2: SAMPLE DATA
-- ============================================================

INSERT INTO customers (name, email, city, signup_date) VALUES
('Aarav Sharma',    'aarav@example.com',   'Delhi',     '2023-01-15'),
('Priya Patel',     'priya@example.com',   'Mumbai',    '2023-02-20'),
('Rohan Mehta',     'rohan@example.com',   'Bangalore', '2023-03-10'),
('Sneha Gupta',     'sneha@example.com',   'Chennai',   '2023-04-05'),
('Karan Singh',     'karan@example.com',   'Delhi',     '2023-05-18'),
('Anjali Verma',    'anjali@example.com',  'Hyderabad', '2023-06-22'),
('Vikram Joshi',    'vikram@example.com',  'Pune',      '2023-07-11'),
('Neha Reddy',      'neha@example.com',    'Mumbai',    '2023-08-30'),
('Amit Kumar',      'amit@example.com',    'Delhi',     '2023-09-14'),
('Divya Nair',      'divya@example.com',   'Kochi',     '2023-10-02');

INSERT INTO products (product_name, category, price, stock) VALUES
('Wireless Mouse',      'Electronics',   799.00,  120),
('Mechanical Keyboard', 'Electronics',  2499.00,   60),
('USB-C Hub',           'Electronics',  1299.00,   85),
('Notebook A5',         'Stationery',    149.00,  300),
('Ballpoint Pen Set',   'Stationery',     99.00,  500),
('Desk Lamp',           'Furniture',     899.00,   45),
('Office Chair',        'Furniture',   8999.00,   20),
('Water Bottle',        'Lifestyle',    499.00,  200),
('Laptop Stand',        'Electronics',  1599.00,   70),
('Sticky Notes Pack',   'Stationery',    199.00,  400);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1,  '2024-01-05', 'delivered'),
(2,  '2024-01-12', 'delivered'),
(3,  '2024-02-08', 'delivered'),
(4,  '2024-02-15', 'shipped'),
(5,  '2024-03-01', 'delivered'),
(6,  '2024-03-18', 'cancelled'),
(7,  '2024-04-02', 'delivered'),
(8,  '2024-04-20', 'pending'),
(9,  '2024-05-05', 'delivered'),
(10, '2024-05-22', 'delivered'),
(1,  '2024-06-10', 'delivered'),
(3,  '2024-06-25', 'shipped'),
(2,  '2024-07-04', 'delivered'),
(5,  '2024-07-19', 'delivered'),
(7,  '2024-08-01', 'pending');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1,  1,  2,   799.00),
(1,  4,  3,   149.00),
(2,  2,  1,  2499.00),
(2,  5,  2,    99.00),
(3,  3,  1,  1299.00),
(3,  9,  1,  1599.00),
(4,  7,  1,  8999.00),
(5,  1,  1,   799.00),
(5,  6,  1,   899.00),
(6,  8,  2,   499.00),
(7,  10, 5,   199.00),
(7,  4,  2,   149.00),
(8,  2,  1,  2499.00),
(9,  1,  3,   799.00),
(9,  3,  1,  1299.00),
(10, 9,  2,  1599.00),
(10, 5,  3,    99.00),
(11, 6,  1,   899.00),
(11, 8,  1,   499.00),
(12, 7,  1,  8999.00),
(13, 2,  2,  2499.00),
(13, 1,  1,   799.00),
(14, 4,  4,   149.00),
(14, 10, 2,   199.00),
(15, 3,  1,  1299.00);


-- ============================================================
-- SECTION 3: BASIC SELECT, WHERE, ORDER BY, GROUP BY
-- ============================================================

-- Q3-1: All delivered orders, newest first
SELECT
    o.order_id,
    c.name        AS customer_name,
    o.order_date,
    o.status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.status = 'delivered'
ORDER BY o.order_date DESC;

-- Q3-2: Total revenue per product category
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- Q3-3: Number of orders per customer city
SELECT
    c.city,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY total_orders DESC;


-- ============================================================
-- SECTION 4: JOINS  (INNER, LEFT, RIGHT)
-- ============================================================

-- Q4-1: INNER JOIN — customers who have placed at least one order
SELECT
    c.customer_id,
    c.name,
    c.city,
    COUNT(o.order_id) AS order_count
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name, c.city
ORDER BY order_count DESC;

-- Q4-2: LEFT JOIN — all customers including those with no orders
SELECT
    c.customer_id,
    c.name,
    c.city,
    COALESCE(COUNT(o.order_id), 0) AS order_count
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name, c.city
ORDER BY order_count DESC;

-- Q4-3: RIGHT JOIN — all orders with customer details (shows orphan orders if any)
SELECT
    o.order_id,
    o.order_date,
    o.status,
    c.name  AS customer_name,
    c.city
FROM customers c
RIGHT JOIN orders o ON c.customer_id = o.customer_id
ORDER BY o.order_id;

-- Q4-4: Full order detail — items, product names, quantities, prices
SELECT
    o.order_id,
    c.name          AS customer_name,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS line_total
FROM orders o
INNER JOIN customers   c  ON o.customer_id  = c.customer_id
INNER JOIN order_items oi ON o.order_id     = oi.order_id
INNER JOIN products    p  ON oi.product_id  = p.product_id
ORDER BY o.order_id;


-- ============================================================
-- SECTION 5: AGGREGATE FUNCTIONS (SUM, AVG)
-- ============================================================

-- Q5-1: Total revenue from all delivered orders
SELECT
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status = 'delivered';

-- Q5-2: Average order value across all orders
SELECT
    AVG(order_total) AS avg_order_value
FROM (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
) AS order_totals;

-- Q5-3: Average Revenue Per User (ARPU)
--       ARPU = Total Revenue / Number of Unique Customers
SELECT
    SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT o.customer_id) AS arpu
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status != 'cancelled';

-- Q5-4: Top 5 highest-spending customers
SELECT
    c.customer_id,
    c.name,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
JOIN orders      o  ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
WHERE o.status != 'cancelled'
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 5;

-- Q5-5: Monthly revenue trend
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(oi.quantity * oi.unit_price)   AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'delivered'
GROUP BY month
ORDER BY month;


-- ============================================================
-- SECTION 6: SUBQUERIES
-- ============================================================

-- Q6-1: Customers who spent more than the average customer spend
SELECT
    c.name,
    sub.total_spent
FROM customers c
JOIN (
    SELECT
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS total_spent
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status != 'cancelled'
    GROUP BY o.customer_id
) AS sub ON c.customer_id = sub.customer_id
WHERE sub.total_spent > (
    SELECT AVG(customer_total)
    FROM (
        SELECT
            o.customer_id,
            SUM(oi.quantity * oi.unit_price) AS customer_total
        FROM orders o
        JOIN order_items oi ON o.order_id = oi.order_id
        WHERE o.status != 'cancelled'
        GROUP BY o.customer_id
    ) AS avg_sub
)
ORDER BY sub.total_spent DESC;

-- Q6-2: Products that have never been ordered
SELECT
    product_id,
    product_name,
    category,
    price
FROM products
WHERE product_id NOT IN (
    SELECT DISTINCT product_id FROM order_items
);

-- Q6-3: Most popular product by quantity sold
SELECT
    product_name,
    category,
    total_qty_sold
FROM (
    SELECT
        p.product_name,
        p.category,
        SUM(oi.quantity) AS total_qty_sold
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY p.product_id, p.product_name, p.category
) AS product_sales
ORDER BY total_qty_sold DESC
LIMIT 1;


-- ============================================================
-- SECTION 7: HAVING CLAUSE
-- ============================================================

-- Q7-1: Categories with total revenue > 10,000
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
HAVING total_revenue > 10000
ORDER BY total_revenue DESC;

-- Q7-2: Customers who have placed more than 1 order
SELECT
    c.name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING total_orders > 1
ORDER BY total_orders DESC;


-- ============================================================
-- SECTION 8: VIEWS
-- ============================================================

-- View 1: Customer revenue summary
CREATE OR REPLACE VIEW vw_customer_revenue AS
SELECT
    c.customer_id,
    c.name          AS customer_name,
    c.city,
    COUNT(DISTINCT o.order_id)           AS total_orders,
    SUM(oi.quantity * oi.unit_price)     AS lifetime_value,
    AVG(oi.quantity * oi.unit_price)     AS avg_item_spend
FROM customers c
JOIN orders      o  ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
WHERE o.status != 'cancelled'
GROUP BY c.customer_id, c.name, c.city;

-- View 2: Product performance summary
CREATE OR REPLACE VIEW vw_product_performance AS
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price,
    COALESCE(SUM(oi.quantity), 0)                          AS units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0)          AS total_revenue
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category, p.price;

-- View 3: Monthly sales dashboard
CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m')   AS month,
    COUNT(DISTINCT o.order_id)           AS total_orders,
    COUNT(DISTINCT o.customer_id)        AS unique_customers,
    SUM(oi.quantity * oi.unit_price)     AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'delivered'
GROUP BY month
ORDER BY month;

-- Query the views
SELECT * FROM vw_customer_revenue      ORDER BY lifetime_value DESC;
SELECT * FROM vw_product_performance   ORDER BY total_revenue  DESC;
SELECT * FROM vw_monthly_sales;


-- ============================================================
-- SECTION 9: NULL HANDLING
-- ============================================================

-- Q9-1: Replace NULL city with 'Unknown'
SELECT
    customer_id,
    name,
    COALESCE(city, 'Unknown') AS city
FROM customers;

-- Q9-2: Orders with missing customer info (NULL safe join check)
SELECT
    o.order_id,
    o.order_date,
    IFNULL(c.name, 'Guest / Deleted User') AS customer_name
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id;

-- Q9-3: Filter out rows where critical fields are NULL
SELECT *
FROM order_items
WHERE unit_price IS NOT NULL
  AND quantity   IS NOT NULL;


-- ============================================================
-- SECTION 10: INDEXES FOR QUERY OPTIMIZATION
-- ============================================================

-- Index on foreign keys (speeds up JOIN operations)
CREATE INDEX IF NOT EXISTS idx_orders_customer    ON orders(customer_id);
CREATE INDEX IF NOT EXISTS idx_order_items_order  ON order_items(order_id);
CREATE INDEX IF NOT EXISTS idx_order_items_product ON order_items(product_id);

-- Index on frequently filtered columns
CREATE INDEX IF NOT EXISTS idx_orders_status      ON orders(status);
CREATE INDEX IF NOT EXISTS idx_orders_date        ON orders(order_date);
CREATE INDEX IF NOT EXISTS idx_products_category  ON products(category);

-- EXPLAIN example — check how MySQL uses indexes
EXPLAIN
SELECT
    c.name,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
JOIN orders      o  ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
WHERE o.status = 'delivered'
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC;


-- ============================================================
-- END OF FILE
-- ============================================================
