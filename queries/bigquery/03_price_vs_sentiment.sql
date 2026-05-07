-- Standard SQL
-- Price vs. Sentiment: correlate product price with review rating.

WITH
  priced_products AS (
    SELECT
      p.product_id,
      p.category,
      AVG(o.price) AS avg_price
    FROM `long-memory-495621-g2.dataset_sql.sql_orders` o
    JOIN `long-memory-495621-g2.dataset_sql.sql_products` p
      ON p.product_id = o.product_id
    GROUP BY p.product_id, p.category
  ),
  review_ratings AS (
    SELECT
      product_id,
      AVG(rating) AS avg_rating
    FROM `long-memory-495621-g2.dataset_mongo.mongo_reviews`
    GROUP BY product_id
  )
SELECT
  pp.category,
  CORR(pp.avg_price, rr.avg_rating) AS price_rating_corr,
  COUNT(*) AS products_in_category
FROM priced_products pp
JOIN review_ratings rr ON rr.product_id = pp.product_id
GROUP BY pp.category
ORDER BY products_in_category DESC;
