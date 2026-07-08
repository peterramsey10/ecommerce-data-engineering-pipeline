-- ===========================================
-- Reporting Views
-- ===========================================

CREATE OR REPLACE VIEW warehouse.v_sales_summary AS

SELECT

COUNT(*) total_orders,

SUM(amount) total_revenue,

AVG(amount) average_order_value,

COUNT(DISTINCT customer_id) total_customers

FROM warehouse.fact_sales;


------------------------------------------------
-- Monthly Revenue
------------------------------------------------

CREATE OR REPLACE VIEW warehouse.v_monthly_sales AS

SELECT

d.year,

d.month,

SUM(f.amount) AS revenue,

COUNT(f.order_id) AS total_orders

FROM warehouse.fact_sales f

JOIN warehouse.dim_dates d

ON f.order_date=d.full_date

GROUP BY

d.year,

d.month

ORDER BY

d.year,

d.month;

------------------------------------------------
-- Product Performance
------------------------------------------------

CREATE OR REPLACE VIEW warehouse.v_product_sales AS

SELECT

p.product_name,

p.category,

SUM(f.amount) revenue,

SUM(f.quantity) units_sold

FROM warehouse.fact_sales f

JOIN warehouse.dim_products p

ON f.product_id=p.product_id

GROUP BY

p.product_name,

p.category

ORDER BY

revenue DESC;

------------------------------------------------
-- Customer Revenue
------------------------------------------------

CREATE OR REPLACE VIEW warehouse.v_customer_sales AS

SELECT

c.customer_id,

c.first_name,

c.last_name,

SUM(f.amount) revenue,

COUNT(f.order_id) total_orders

FROM warehouse.fact_sales f

JOIN warehouse.dim_customers c

ON f.customer_id=c.customer_id

GROUP BY

c.customer_id,

c.first_name,

c.last_name

ORDER BY

revenue DESC;