# Visualization: the Streamlit dashboard

**Download everything in one file:** [`Project_B_Visualization.zip`](Project_B_Visualization.zip?raw=1)
(dashboard code, the SQL it runs, a screenshot of every tab and this guide).

The dashboard is a Streamlit app with **11 tabs and 13 charts**. Every chart is drawn only from the rows
returned by one of the SQL queries in [`sql/queries.sql`](../sql/queries.sql); Python does no analysis.
Every filter is sent to PostgreSQL as a bound parameter, so the user never types SQL.

## Where each part is

| Path | What it is |
|---|---|
| [`app/app.py`](../app/app.py) | The dashboard (Streamlit + Plotly) |
| [`steamdb/db.py`](../steamdb/db.py) | Connection to PostgreSQL and reader for `sql/queries.sql` |
| [`sql/queries.sql`](../sql/queries.sql) | The 12 queries that feed the charts |
| [`report/screenshots/`](../report/screenshots/) | A screenshot of every tab (also in section 6 of the report) |

## Tabs

| # | Tab | Query | What it shows | Screenshot |
|---|---|---|---|---|
| 1 | Trend | Q03 | Reviews per month, % positive and year-over-year growth (LAG) | [tab01.png](../report/screenshots/tab01.png) |
| 2 | Tags | Q01 + Q08 | Best-rated tags (HAVING) and tags over-represented among top games | [tab02.png](../report/screenshots/tab02.png) |
| 3 | Top games | Q02 | 3 most reviewed games of each release year (RANK) | [tab03.png](../report/screenshots/tab03.png) |
| 4 | Price | Q04 | % recommended and median hours by price band | [tab04.png](../report/screenshots/tab04.png) |
| 5 | Early access | Q06 | Reviews written before vs after the release date | [tab05.png](../report/screenshots/tab05.png) |
| 6 | Platforms | Q07 | Share of games on Mac / Linux per release year | [tab06.png](../report/screenshots/tab06.png) |
| 7 | Store vs dataset | Q05 | Store score vs score in this sample | [tab07.png](../report/screenshots/tab07.png) |
| 8 | Playtime | Q12 | Median hours at review, recommended vs not | [tab08.png](../report/screenshots/tab08.png) |
| 9 | Reviewers | Q09 | Reviewers whose reviews are voted most helpful | [tab09.png](../report/screenshots/tab09.png) |
| 10 | Search | Q10 | Title search with bound parameters (SQL-injection safe) | [tab10.png](../report/screenshots/tab10.png) |
| 11 | Sale simulation | Q11 | UPDATE inside a transaction, then ROLLBACK | [tab11.png](../report/screenshots/tab11.png) |

## How to run it

It needs the `steam` database already created and loaded (see the main [README](../README.md)):

```bash
scripts/setup.sh                     # venv, download, schema, load (~9 min), indexes, checks
.venv/bin/streamlit run app/app.py   # dashboard at http://localhost:8501
```

Connection settings come from `PGHOST`, `PGPORT`, `PGUSER`, `PGPASSWORD` and `PGDATABASE`
(defaults: `localhost`, `5432`, `postgres`, no password, `steam`).
