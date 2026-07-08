-- ===========================================
-- Drop Existing Tables
-- ===========================================

DROP TABLE IF EXISTS staging.stg_payments;
DROP TABLE IF EXISTS staging.stg_orders;
DROP TABLE IF EXISTS staging.stg_products;
DROP TABLE IF EXISTS staging.stg_customers;

-- ===========================================
-- Customers
-- ===========================================

CREATE TABLE staging.stg_customers
(
    customer_id INT,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    signup_date DATE
);

-- ===========================================
-- Products
-- ===========================================

CREATE TABLE staging.stg_products
(
    product_id INT,
    product_name VARCHAR(255),
    category VARCHAR(100),
    price NUMERIC(10,2)
);

-- ===========================================
-- Orders
-- ===========================================

CREATE TABLE staging.stg_orders
(
    order_id INT,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    status VARCHAR(50)
);

-- ===========================================
-- Payments
-- ===========================================

CREATE TABLE staging.stg_payments
(
    payment_id INT,
    order_id INT,
    payment_method VARCHAR(50),
    amount NUMERIC(10,2),
    payment_date DATE
);