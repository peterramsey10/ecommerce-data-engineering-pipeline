from config import engine
from logger import logger


def load_dataframe(df, table_name, schema="staging"):

    logger.info(f"Loading {table_name}")

    df.to_sql(
        table_name,
        engine,
        schema=schema,
        if_exists="append",
        index=False
    )

    logger.info(f"{table_name} loaded successfully.")