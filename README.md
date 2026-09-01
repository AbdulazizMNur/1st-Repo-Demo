# Navigate Events Database and BI Case Study

An end-to-end relational database project for a fictional events company. It demonstrates schema design, data normalisation, integrity controls, synthetic data generation, validation, business-intelligence queries and reproducible reporting.

This portfolio version is based on a marked university database assignment, but it has been rebuilt as an independent case study. **Every person, organisation and transaction is fictional.** No original assignment brief or supplied contact data is included.

## Business questions

The reporting layer answers five practical questions:

1. How does event value change month by month?
2. Which venues have the highest average capacity utilisation?
3. How is coordinator workload distributed?
4. Which clients contribute the most event value?
5. Which event types perform best by value, attendance and satisfaction?

## Data model

```mermaid
erDiagram
    CLIENT_INDUSTRY ||--o{ CLIENT : classifies
    CLIENT ||--o{ CLIENT_CONTACT : has
    CLIENT ||--o{ EVENT : books
    CLIENT_CONTACT ||--o{ EVENT : requests
    EVENT_TYPE ||--o{ EVENT : categorises
    VENUE ||--o{ EVENT : hosts
    EVENT ||--o{ EVENT_STAFF_ASSIGNMENT : requires
    STAFF ||--o{ EVENT_STAFF_ASSIGNMENT : receives
    EVENT ||--o{ EVENT_COST : incurs
    EVENT ||--|| INVOICE : generates
    EVENT ||--o| SATISFACTION_SURVEY : receives
```

The schema uses foreign keys on the many side, junction-table constraints, domain checks, reconciliation checks and targeted indexes for reporting access paths.

## Reproducible pipeline

```bash
python scripts/build_database.py
python scripts/generate_charts.py
```

The first command creates `navigate_events.db` from the SQL scripts and exports all five BI queries to CSV. The second creates the report charts from those exported results.

## Report outputs

![Monthly event value](reports/monthly_event_value.png)

![Venue utilisation](reports/venue_utilisation.png)

The repository also includes the underlying CSV outputs so every chart can be traced back to its SQL result.

## Example findings

- Monthly event value increased from **£11,900 in January** to a peak of **£17,100 in May**.
- **Foundry Studio** recorded the highest average capacity utilisation at **90.4%**.
- Corporate conferences generated the highest total value (**£31,400**) and the strongest average satisfaction score (**94.8/100**).
- Coordinator assignments were reasonably balanced, ranging from three to four events per person.

## Validation and tests

```bash
python -m pip install -r requirements-dev.txt
pytest
```

The automated checks cover expected row counts, foreign-key integrity, invoice arithmetic, event-to-invoice reconciliation and report generation. GitHub Actions rebuilds and tests the project for every pull request.

## Repository structure

```text
sql/                    schema, synthetic seed data and BI queries
scripts/                database build and chart-generation scripts
tests/                  automated database integrity tests
reports/                generated CSV reports and PNG charts
```

## Tools demonstrated

SQLite, SQL, Python, data modelling, validation, business-intelligence reporting, CSV export, matplotlib, pytest and GitHub Actions.