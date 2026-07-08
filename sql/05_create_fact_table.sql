-- ===========================================
-- Create Fact Table
-- ===========================================

DROP TABLE IF EXISTS warehouse.fact_sales CASCADE;

CREATE TABLE warehouse.fact_sales AS

SELECT

o.order_id,

o.customer_id,

o.product_id,

o.order_date,

o.quantity,

p.amount

FROM clean.orders AS o

JOIN clean.payments AS p

ON o.order_id=p.order_id;

ALTER TABLE warehouse.fact_sales

ADD PRIMARY KEY(order_id);