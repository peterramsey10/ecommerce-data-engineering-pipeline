-- ===========================================
-- Clean Layer
-- ===========================================

CREATE SCHEMA IF NOT EXISTS clean;

DROP TABLE IF EXISTS clean.customers;
DROP TABLE IF EXISTS clean.products;
DROP TABLE IF EXISTS clean.orders;
DROP TABLE IF EXISTS clean.payments;

------------------------------------------------
-- Customers
------------------------------------------------

CREATE TABLE clean.customers AS
SELECT DISTINCT
    customer_id,
    first_name,
    last_name,
    email,
    city,
    country,
    signup_date
FROM staging.stg_customers
WHERE customer_id IS NOT NULL;

------------------------------------------------
-- Products
------------------------------------------------

CREATE TABLE clean.products AS
SELECT DISTINCT
    product_id,
    product_name,
    category,
    price
FROM staging.stg_products
WHERE price > 0;

------------------------------------------------
-- Orders
------------------------------------------------

CREATE TABLE clean.orders AS
SELECT DISTINCT
    order_id,
    customer_id,
    product_id,
    quantity,
    order_date,
    status
FROM staging.stg_orders
WHERE quantity > 0;

------------------------------------------------
-- Payments
------------------------------------------------

CREATE TABLE clean.payments AS
SELECT DISTINCT
    payment_id,
    order_id,
    payment_method,
    amount,
    payment_date
FROM staging.stg_payments
WHERE amount >= 0;