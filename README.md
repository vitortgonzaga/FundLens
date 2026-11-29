# FundLens

A data engineering project built on Brazilian open data about investment funds (CVM).

> **Status:** Phase 0 in progress (environment and data exploration). No pipeline yet. This README grows with each phase.

## Problem

Brazil's securities regulator (CVM) publishes daily reports for every investment fund:
net equity, quota value, subscriptions, redemptions and number of shareholders.
The data is public, large and messy: monthly files, daily updates to recent months,
and a fund registry that changed shape with a regulation update (CVM Resolution 175).

FundLens turns these raw files into trustworthy, queryable tables and a small dashboard,
and treats data quality as a first-class feature.

## What this project will show

- Idempotent, incremental ingestion (re-running never duplicates data)
- Bronze / silver / gold layers and a dimensional model
- Analytical SQL (window functions, CTEs) on a columnar engine
- Orchestration with retries and backfill
- Data quality checks and statistical anomaly detection
- A dashboard and a short insights report on top of the gold layer (analytics track)
- Every phase has a measured result (rows, runtime, failures caught), not just "it works"

## Planned phases

| Phase | Topic |
|---|---|
| 0 | Foundations: environment, SQL and Python for data |
| 1 | Ingestion (bronze) |
| 2 | Cleaning, contracts and the fund registry (silver) |
| 3 | Dimensional model and analytical SQL (gold) |
| 4 | Orchestration and backfill |
| 5 | Quality, anomalies and dashboard |
| 6 | Cloud deployment (optional) |

## Data source

[CVM Open Data Portal](https://dados.cvm.gov.br/), licensed under the
Open Data Commons Open Database License (ODbL). Datasets used:

- Daily report (Informe Diário): `dados.cvm.gov.br/dataset/fi-doc-inf_diario`
- Fund registry (Informação Cadastral): `dados.cvm.gov.br/dataset/fi-cad`

Raw and generated data are not committed to this repository.
Notes on each dataset (file format, grain, natural key, columns, open questions) are in
[`docs/dados/`](docs/dados/) (Portuguese).

## How to run

Requires Python 3.14 and bash (macOS or Linux).

```bash
./scripts/setup.sh
```

The script checks the Python version, creates `.venv`, syncs it with the lockfile
(`requirements-dev.txt`), runs the linter (Ruff) and the tests (pytest).
The ingestion command comes in Phase 1.

## Decisions

Architecture decisions are recorded in [`docs/decisions/`](docs/decisions/) (Portuguese).
