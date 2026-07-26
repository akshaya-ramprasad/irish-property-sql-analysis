"""
Setup script — loads Irish Property Price Register CSV into SQLite
Run this once before executing any SQL queries

Usage: python setup.py
"""

import sqlite3
import pandas as pd
import os

CSV_FILE = "PPR-ALL.csv"
DB_FILE  = "ppr.db"

def load_data():
    print("Loading Property Price Register data...")

    df = pd.read_csv(
        CSV_FILE,
        encoding="latin-1",
        parse_dates=["Date of Sale (dd/mm/yyyy)"],
        dayfirst=True,
        dtype={"Price (€)": str}
    )

    # Clean column names
    df.columns = [
        "date_of_sale", "address", "postal_code", "county",
        "price", "not_full_market_price", "vat_exclusive",
        "description", "property_size"
    ]

    # Clean price column
    df["price"] = (
        df["price"]
        .str.replace("€", "", regex=False)
        .str.replace(",", "", regex=False)
        .str.strip()
        .astype(float)
    )

    # Clean county names
    df["county"] = df["county"].str.strip().str.title()

    # Format date
    df["date_of_sale"] = df["date_of_sale"].dt.strftime("%Y-%m-%d")

    print(f"Loaded {len(df):,} records")
    print(f"Date range: {df['date_of_sale'].min()} to {df['date_of_sale'].max()}")
    print(f"Counties: {df['county'].nunique()}")

    # Write to SQLite
    conn = sqlite3.connect(DB_FILE)
    df.to_sql("property_sales", conn, if_exists="replace", index=False)
    conn.execute("CREATE INDEX IF NOT EXISTS idx_county ON property_sales(county)")
    conn.execute("CREATE INDEX IF NOT EXISTS idx_date ON property_sales(date_of_sale)")
    conn.execute("CREATE INDEX IF NOT EXISTS idx_price ON property_sales(price)")
    conn.commit()
    conn.close()

    print(f"Database created: {DB_FILE}")
    print("Ready to run queries.")

if __name__ == "__main__":
    if not os.path.exists(CSV_FILE):
        print(f"ERROR: {CSV_FILE} not found.")
        print("Download from: https://www.propertypriceregister.ie/website/npsra/ppr/npsra-ppr.nsf/Downloads/PPR-ALL-File/$FILE/PPR-ALL.csv")
    else:
        load_data()
