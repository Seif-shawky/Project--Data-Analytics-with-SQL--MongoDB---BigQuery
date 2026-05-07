#!/usr/bin/env bash
set -euo pipefail

PROJECT_ID=${PROJECT_ID:-long-memory-495621-g2}

bq load --source_format=CSV --skip_leading_rows=1 --autodetect \
  "${PROJECT_ID}:dataset_sql.sql_users" data/bigquery/sql_users.csv

bq load --source_format=CSV --skip_leading_rows=1 --autodetect \
  "${PROJECT_ID}:dataset_sql.sql_products" data/bigquery/sql_products.csv

bq load --source_format=CSV --skip_leading_rows=1 --autodetect \
  "${PROJECT_ID}:dataset_sql.sql_orders" data/bigquery/sql_orders.csv
