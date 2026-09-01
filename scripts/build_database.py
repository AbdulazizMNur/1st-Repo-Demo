"""Build the SQLite database and export each BI query to CSV."""

import csv
import sqlite3
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATABASE_PATH = ROOT / "navigate_events.db"
SQL_PATH = ROOT / "sql"
REPORT_PATH = ROOT / "reports"


def execute_script(connection: sqlite3.Connection, path: Path) -> None:
    connection.executescript(path.read_text(encoding="utf-8"))


def export_query(connection: sqlite3.Connection, query_path: Path) -> None:
    cursor = connection.execute(query_path.read_text(encoding="utf-8"))
    output_path = REPORT_PATH / f"{query_path.stem}.csv"
    with output_path.open("w", newline="", encoding="utf-8") as file:
        writer = csv.writer(file)
        writer.writerow(column[0] for column in cursor.description)
        writer.writerows(cursor.fetchall())


def build() -> None:
    if DATABASE_PATH.exists():
        DATABASE_PATH.unlink()
    REPORT_PATH.mkdir(exist_ok=True)

    with sqlite3.connect(DATABASE_PATH) as connection:
        connection.execute("PRAGMA foreign_keys = ON")
        execute_script(connection, SQL_PATH / "01_schema.sql")
        execute_script(connection, SQL_PATH / "02_seed_synthetic_data.sql")
        for query_path in sorted((SQL_PATH / "reports").glob("*.sql")):
            export_query(connection, query_path)

    print(f"Built {DATABASE_PATH.name} and exported reports to {REPORT_PATH}")


if __name__ == "__main__":
    build()