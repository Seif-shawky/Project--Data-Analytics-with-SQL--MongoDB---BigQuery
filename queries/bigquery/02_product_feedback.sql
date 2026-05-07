-- Standard SQL
-- Product Feedback: find categories with the most descriptive reviews.

WITH
  params AS (
    SELECT 50 AS min_word_count
  ),
  review_logs AS (
    SELECT
      product_category,
      review_text
    FROM `long-memory-495621-g2.dataset_mongo.mongo_activity_logs`
    WHERE review_text IS NOT NULL
  ),
  review_stats AS (
    SELECT
      product_category,
      ARRAY_LENGTH(SPLIT(review_text, ' ')) AS word_count
    FROM review_logs
  )
SELECT
  product_category,
  COUNTIF(word_count >= p.min_word_count) AS descriptive_review_count,
  AVG(word_count) AS avg_word_count
FROM review_stats
CROSS JOIN params p
GROUP BY product_category
ORDER BY descriptive_review_count DESC, avg_word_count DESC;
