# Schema Placeholders

Use this as a starting point to map your actual schemas into the queries.

## SQL (MySQL) tables

### sql_users

- `user_id` STRING or INT
- `email` STRING
- `created_at` TIMESTAMP or DATE

### sql_orders

- `order_id` STRING or INT
- `user_id` STRING or INT
- `product_id` STRING or INT
- `price` NUMERIC
- `order_date` DATE or TIMESTAMP

### sql_products

- `product_id` STRING or INT
- `category` STRING

## MongoDB collections (exported to BigQuery)

### mongo_reviews

- `review_id` STRING
- `user_id` STRING or INT
- `product_id` STRING or INT
- `rating` FLOAT
- `review_text` STRING
- `created_at` TIMESTAMP or DATE

### mongo_activity_logs

- `event_id` STRING
- `product_id` STRING or INT
- `product_category` STRING
- `review_text` STRING
- `created_at` TIMESTAMP or DATE
