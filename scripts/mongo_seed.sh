#!/usr/bin/env bash
set -euo pipefail

DB_NAME=${DB_NAME:-analytics_db}
MONGO_URI=${MONGO_URI:-mongodb://localhost:27017}

mongosh "$MONGO_URI/$DB_NAME" --eval "db.reviews.drop(); db.activity_logs.drop();"

mongoimport --uri "$MONGO_URI/$DB_NAME" --collection reviews --file data/mongo/reviews.ndjson --type=json
mongoimport --uri "$MONGO_URI/$DB_NAME" --collection activity_logs --file data/mongo/activity_logs.ndjson --type=json
