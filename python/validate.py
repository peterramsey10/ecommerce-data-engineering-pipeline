def validate_dataframe(df, table_name):

    print(f"\nChecking {table_name}")

    print("------------------------")

    print(f"Rows : {len(df)}")

    print(f"Columns : {len(df.columns)}")

    print(f"Missing Values :")

    print(df.isnull().sum())

    print("------------------------")