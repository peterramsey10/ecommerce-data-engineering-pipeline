import pandas as pd


def clean_customers(df):

    df = df.drop_duplicates(subset="customer_id")

    return df


def clean_orders(df):

    df = df[df["quantity"] > 0]

    return df


def clean_products(df):

    df = df[df["price"] > 0]

    return df


def clean_payments(df):

    df = df[df["amount"] >= 0]

    return df