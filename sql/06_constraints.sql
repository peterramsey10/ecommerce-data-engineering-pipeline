-- ===========================================
-- Foreign Keys
-- ===========================================

ALTER TABLE warehouse.fact_sales
ADD CONSTRAINT fk_customer
FOREIGN KEY(customer_id)
REFERENCES warehouse.dim_customers(customer_id);



ALTER TABLE warehouse.fact_sales
ADD CONSTRAINT fk_product
FOREIGN KEY(product_id)
REFERENCES warehouse.dim_products(product_id);



ALTER TABLE warehouse.fact_sales
ADD CONSTRAINT fk_date
FOREIGN KEY(order_date)
REFERENCES warehouse.dim_dates(full_date);


CREATE INDEX idx_customer
ON warehouse.fact_sales(customer_id);

CREATE INDEX idx_product
ON warehouse.fact_sales(product_id);

CREATE INDEX idx_date
ON warehouse.fact_sales(order_date);