from sqlalchemy import text
from config import engine
from logger import logger


def execute_sql_file(file_path):

    logger.info(f"Running {file_path}")

    with open(file_path, encoding="utf-8") as file:
        sql = file.read()

    with engine.begin() as conn:
        conn.execute(text(sql))

    logger.info("Finished.")