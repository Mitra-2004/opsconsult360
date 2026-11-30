"""Verify sample financial totals without modifying the database."""
import sqlite3
from pathlib import Path

def main():
    db = Path(__file__).resolve().parents[1] / "sql" / "opsconsult.db"
    with sqlite3.connect(db.as_uri() + "?mode=ro", uri=True) as conn:
        actual, planned = conn.execute("SELECT SUM(actual_cost_inr), SUM(planned_cost_inr) FROM financials").fetchone()
        expected = (68629054.29, 65950000.00)
        for label, value, target in zip(("actual", "planned"), (actual, planned), expected):
            if value is None or abs(value - target) > 0.01:
                raise SystemExit(f"{label}: expected {target}, got {value}")
        print(f"Reconciled variance: {actual-planned:.2f}")

if __name__ == "__main__":
    main()
