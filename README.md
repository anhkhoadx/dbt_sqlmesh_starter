# dbt + SQLMesh starter (DuckDB)

Local demo project with seeds + staging/marts models + tests + an exposure.

## Run with dbt

```bash
export DBT_PROFILES_DIR=.
dbt deps
rm -f warehouse.duckdb

dbt seed
dbt run
dbt test
```

## Run with SQLMesh (dbt integration)

```bash
export DBT_PROFILES_DIR=.
sqlmesh plan
sqlmesh run
sqlmesh ui
```
