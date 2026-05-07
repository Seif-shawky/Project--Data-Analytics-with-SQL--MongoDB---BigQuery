#!/usr/bin/env bash
set -euo pipefail

PROJECT_ID=${PROJECT_ID:-long-memory-495621-g2}

bq load --source_format=NEWLINE_DELIMITED_JSON --autodetect \
  "${PROJECT_ID}:dataset_mongo.mongo_reviews" data/mongo/reviews.ndjson

bq load --source_format=NEWLINE_DELIMITED_JSON --autodetect \
  "${PROJECT_ID}:dataset_mongo.mongo_activity_logs" data/mongo/activity_logs.ndjson
