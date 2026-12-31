import sqlite3
from pathlib import Path

import pandas as pd


PROJECT_DIR = Path(__file__).resolve().parent
CSV_PATH = PROJECT_DIR / "dataset" / "sales_data.csv"
DATABASE_PATH = PROJECT_DIR / "database" / "sales.db"


def main() -> None:
    df = pd.read_csv(CSV_PATH)
    if df.empty:
        raise ValueError(f"No sales records found in {CSV_PATH}")

    DATABASE_PATH.parent.mkdir(parents=True, exist_ok=True)
    with sqlite3.connect(DATABASE_PATH) as connection:
        df.to_sql("sales", connection, if_exists="replace", index=False)
        imported_count = connection.execute(
            "SELECT COUNT(*) FROM sales"
        ).fetchone()[0]
        if imported_count != len(df):
            raise RuntimeError(
                f"Imported {imported_count} of {len(df)} source records"
            )

        print(f"Imported and verified {imported_count} records into {DATABASE_PATH}")
        print("Sample records:")
        print(pd.read_sql_query("SELECT * FROM sales LIMIT 5", connection))


if __name__ == "__main__":
    main()