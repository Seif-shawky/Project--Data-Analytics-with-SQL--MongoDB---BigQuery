# Data Analytics with SQL, MongoDB, and BigQuery

This project analyzes structured SQL data and unstructured MongoDB data in BigQuery to answer three business questions.

## Goal

Combine relational data (users, orders) with document data (reviews, logs) to uncover insights in BigQuery.

## Architecture (placeholders)

- SQL (MySQL) tables: `sql_users`, `sql_orders`, `sql_products`
- MongoDB collections exported to BigQuery: `mongo_reviews`, `mongo_activity_logs`
- BigQuery datasets:
  - `project_id.dataset_sql`
  - `project_id.dataset_mongo`

Replace dataset and table names in the queries with your actual names.

## Analysis Tasks

1. Membership Engagement: Do older accounts contribute more reviews than newer ones?
2. Product Feedback: Which product categories receive the most descriptive reviews?
3. Price vs. Sentiment: Is there a statistical link between product price and rating?

## How to Use

1. Run the seed scripts for MySQL and MongoDB.
2. Create BigQuery datasets and load the provided CSV/JSON files.
3. Update table and dataset names in the query files under `queries/bigquery/`.
4. Run each query in BigQuery (Standard SQL).

## Quick Start (physical steps only)

These are the only steps you need to run manually in a terminal.

1. Seed MySQL:
  - `./scripts/mysql_seed.sh`
2. Seed MongoDB:
  - `./scripts/mongo_seed.sh`
3. Create BigQuery datasets:
  - `./scripts/bq_create_datasets.sh`
4. Load data into BigQuery:
  - `./scripts/bq_load_mysql.sh`
  - `./scripts/bq_load_mongo.sh`

## Generated Assets

- MySQL schema and seed data: `data/mysql/`
- BigQuery CSV files: `data/bigquery/`
- MongoDB NDJSON files: `data/mongo/`
- Loader scripts: `scripts/`

## Query Files

- `queries/bigquery/01_membership_engagement.sql`
- `queries/bigquery/02_product_feedback.sql`
- `queries/bigquery/03_price_vs_sentiment.sql`

## Notes

- All queries use Standard SQL.
- Thresholds (age and word count) are set in each query and can be adjusted.
