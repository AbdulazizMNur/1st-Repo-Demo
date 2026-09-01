import sqlite3
from pathlib import Path

import pytest

from scripts.build_database import DATABASE_PATH, build


@pytest.fixture(scope="module", autouse=True)
def built_database() -> None:
    build()


def query_value(sql: str) -> int:
    with sqlite3.connect(DATABASE_PATH) as connection:
        return connection.execute(sql).fetchone()[0]


def test_expected_core_row_counts() -> None:
    assert query_value("SELECT COUNT(*) FROM client") == 6
    assert query_value("SELECT COUNT(*) FROM event") == 18
    assert query_value("SELECT COUNT(*) FROM invoice") == 18


def test_foreign_keys_are_valid() -> None:
    with sqlite3.connect(DATABASE_PATH) as connection:
        connection.execute("PRAGMA foreign_keys = ON")
        assert connection.execute("PRAGMA foreign_key_check").fetchall() == []


def test_invoice_values_reconcile() -> None:
    assert query_value(
        """
        SELECT COUNT(*) FROM invoice
        WHERE ROUND(net_amount + vat_amount, 2) <> ROUND(gross_amount, 2)
        """
    ) == 0


def test_event_values_match_invoices() -> None:
    assert query_value(
        """
        SELECT COUNT(*)
        FROM event AS e
        JOIN invoice AS i ON i.event_id = e.event_id
        WHERE ROUND(e.total_event_value, 2) <> ROUND(i.gross_amount, 2)
        """
    ) == 0


def test_report_exports_exist() -> None:
    reports = Path(__file__).resolve().parents[1] / "reports"
    assert len(list(reports.glob("*.csv"))) == 5