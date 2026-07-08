import time

from extract import extract_csv
from transform import *
from validate import validate_dataframe
from load import load_dataframe
from sql_runner import run_all_sql
from logger import logger
from run_sql import execute_sql_file

start = time.time()

logger.info("Starting ETL Pipeline")

customers = extract_csv("customers.csv")
products = extract_csv("products.csv")
orders = extract_csv("orders.csv")
payments = extract_csv("payments.csv")

validate_dataframe(customers, "Customers")
validate_dataframe(products, "Products")
validate_dataframe(orders, "Orders")
validate_dataframe(payments, "Payments")

customers = clean_customers(customers)
products = clean_products(products)
orders = clean_orders(orders)
payments = clean_payments(payments)


execute_sql_file("sql/01_create_schema.sql")
execute_sql_file("sql/02_create_staging_tables.sql")


load_dataframe(customers, "stg_customers")
load_dataframe(products, "stg_products")
load_dataframe(orders, "stg_orders")
load_dataframe(payments, "stg_payments")

execute_sql_file("sql/03_clean_data.sql")
execute_sql_file("sql/04_create_dimensions.sql")
execute_sql_file("sql/05_create_fact_table.sql")
execute_sql_file("sql/06_constraints.sql")
execute_sql_file("sql/07_views.sql")


elapsed = round(time.time() - start, 2)

logger.info(f"Pipeline finished successfully in {elapsed} seconds.")

