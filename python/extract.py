from logger import logger
import pandas as pd
import os

RAW_DATA_FOLDER = "data/raw"


def extract_csv(filename):

    file_path = os.path.join(RAW_DATA_FOLDER, filename)

    logger.info(f"Reading {filename}")

    df = pd.read_csv(file_path)

    logger.info(f"{len(df)} rows loaded.")

    return df