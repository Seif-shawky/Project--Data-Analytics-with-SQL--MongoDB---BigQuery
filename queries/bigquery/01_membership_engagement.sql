-- Standard SQL
-- Membership Engagement: compare review volume by account age.

WITH
  params AS (
    SELECT 365 AS older_than_days
  ),
  users AS (
    SELECT
      user_id,
      DATE(created_at) AS created_date
    FROM `long-memory-495621-g2.dataset_sql.sql_users`
  ),
  user_age AS (
    SELECT
      u.user_id,
      u.created_date,
      DATE_DIFF(CURRENT_DATE(), u.created_date, DAY) AS age_days
    FROM users u
  ),
  reviews AS (
    SELECT
      user_id,
      review_id
    FROM `long-memory-495621-g2.dataset_mongo.mongo_reviews`
  ),
  reviews_by_user AS (
    SELECT
      ua.user_id,
      ua.age_days,
      COUNT(r.review_id) AS review_count
    FROM user_age ua
    LEFT JOIN reviews r ON r.user_id = ua.user_id
    GROUP BY ua.user_id, ua.age_days
  )
SELECT
  CASE
    WHEN rbu.age_days >= p.older_than_days THEN 'older_accounts'
    ELSE 'newer_accounts'
  END AS account_age_bucket,
  COUNT(*) AS users_in_bucket,
  SUM(rbu.review_count) AS total_reviews,
  AVG(rbu.review_count) AS avg_reviews_per_user
FROM reviews_by_user rbu
CROSS JOIN params p
GROUP BY account_age_bucket
ORDER BY account_age_bucket;
