import pandas as pd
from sqlalchemy import create_engine
from pathlib import Path

# ==========================
# Database Connection
# ==========================
DB_USER = "postgres"
DB_PASSWORD = "Petsey21"
DB_HOST = "localhost"
DB_PORT = "5432"
DB_NAME = "ecommerce_dw"

engine = create_engine(
    f"postgresql+psycopg2://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
)

# ==========================
# Load Function
# ==========================
def load_csv(file_path, table_name):

    print(f"Loading {file_path}...")

    df = pd.read_csv(file_path)

    df.to_sql(
        table_name,
        engine,
        schema="staging",
        if_exists="append",
        index=False
    )

    print(f"✓ {table_name} loaded successfully!")


BASE_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = BASE_DIR / "data" / "raw"
load_csv(DATA_DIR / "customers.csv", "stg_customers")
load_csv(DATA_DIR / "products.csv", "stg_products")
load_csv(DATA_DIR / "orders.csv", "stg_orders")
load_csv(DATA_DIR / "payments.csv", "stg_payments")

