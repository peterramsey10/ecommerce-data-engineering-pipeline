import os

from run_sql import execute_sql_file

SQL_FOLDER = "sql"

SQL_FILES = [

    "create_schema.sql",

    "create_staging_tables.sql",

    "clean_data.sql",

    "create_dimensions.sql",

    "create_fact_table.sql",

    "constraints.sql",

    "views.sql"

]

def run_all_sql():

    for file in SQL_FILES:

        execute_sql_file(
            os.path.join(SQL_FOLDER, file)
        )