-- ===========================================
-- Create Dimension Tables
-- ===========================================

CREATE SCHEMA IF NOT EXISTS warehouse;

DROP TABLE IF EXISTS warehouse.dim_customers CASCADE;
DROP TABLE IF EXISTS warehouse.dim_products CASCADE;
DROP TABLE IF EXISTS warehouse.dim_dates CASCADE;

------------------------------------------------
-- Customer Dimension
------------------------------------------------

CREATE TABLE warehouse.dim_customers AS

SELECT
customer_id,
first_name,
last_name,
email,
city,
country,
signup_date

FROM clean.customers;

ALTER TABLE warehouse.dim_customers
ADD PRIMARY KEY (customer_id);

------------------------------------------------
-- Product Dimension
------------------------------------------------

CREATE TABLE warehouse.dim_products AS

SELECT
product_id,
product_name,
category,
price

FROM clean.products;

ALTER TABLE warehouse.dim_products
ADD PRIMARY KEY (product_id);

------------------------------------------------
-- Date Dimension
------------------------------------------------

CREATE TABLE warehouse.dim_dates AS

SELECT DISTINCT

order_date AS full_date,

EXTRACT(YEAR FROM order_date)::INT AS year,

EXTRACT(MONTH FROM order_date)::INT AS month,

EXTRACT(DAY FROM order_date)::INT AS day,

TO_CHAR(order_date,'Month') AS month_name,

EXTRACT(QUARTER FROM order_date)::INT AS quarter

FROM clean.orders;

ALTER TABLE warehouse.dim_dates
ADD PRIMARY KEY (full_date);