# AGENTS.md

## Snowflake Environment
- Database: `DEMO_DB`
- Schema: `TPCH_TRANSFORMED`
- Warehouse: `DEMO_WH`

## Source Data
- Source is `TPCH_SF1` in `SNOWFLAKE_SAMPLE_DATA`.
- All raw tables must be referenced through `_sources.yml` (use `{{ source(...) }}`), never by hardcoded names.

## dbt Commands
- Build everything: `dbt build --project-dir dbt/`
- Build a single model: `dbt build --select <model_name> --project-dir dbt/`

## Conventions
- Model files use snake_case names (e.g. `customer_orders.sql`).

## Git Workflow
- Feature branches follow the pattern `feature/<description>`.
- Pull requests are required before merging to `main`.

## Tooling
- This project uses CoCo Desktop. Do not use the `cortex` CLI command.
