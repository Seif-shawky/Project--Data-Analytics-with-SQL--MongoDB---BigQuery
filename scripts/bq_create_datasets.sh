#!/usr/bin/env bash
set -euo pipefail

PROJECT_ID=${PROJECT_ID:-long-memory-495621-g2}
LOCATION=${LOCATION:-US}

bq --location="$LOCATION" mk -d "${PROJECT_ID}:dataset_sql" || true
bq --location="$LOCATION" mk -d "${PROJECT_ID}:dataset_mongo" || true
