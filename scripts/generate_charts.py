"""Generate recruiter-friendly charts from the exported report data."""

import csv
from pathlib import Path

import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[1]
REPORT_PATH = ROOT / "reports"
COLOUR = "#246b78"


def read_rows(filename: str) -> list[dict[str, str]]:
    with (REPORT_PATH / filename).open(encoding="utf-8") as file:
        return list(csv.DictReader(file))


def monthly_event_value() -> None:
    rows = read_rows("01_monthly_event_value.csv")
    months = [row["month"] for row in rows]
    values = [float(row["total_event_value"]) for row in rows]

    fig, axis = plt.subplots(figsize=(9, 5))
    axis.plot(months, values, marker="o", linewidth=2.5, color=COLOUR)
    axis.set_title("Monthly event value", loc="left", weight="bold")
    axis.set_ylabel("Event value (£)")
    axis.grid(axis="y", alpha=0.25)
    axis.spines[["top", "right"]].set_visible(False)
    fig.tight_layout()
    fig.savefig(REPORT_PATH / "monthly_event_value.png", dpi=160)
    plt.close(fig)


def venue_utilisation() -> None:
    rows = read_rows("02_venue_utilisation.csv")
    names = [row["venue_name"] for row in reversed(rows)]
    utilisation = [
        float(row["average_capacity_used_percent"]) for row in reversed(rows)
    ]

    fig, axis = plt.subplots(figsize=(9, 5))
    axis.barh(names, utilisation, color=COLOUR)
    axis.set_title("Average venue capacity used", loc="left", weight="bold")
    axis.set_xlabel("Capacity used (%)")
    axis.spines[["top", "right"]].set_visible(False)
    axis.grid(axis="x", alpha=0.25)
    fig.tight_layout()
    fig.savefig(REPORT_PATH / "venue_utilisation.png", dpi=160)
    plt.close(fig)


if __name__ == "__main__":
    monthly_event_value()
    venue_utilisation()
    print("Generated report charts")