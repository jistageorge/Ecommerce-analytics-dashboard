-- New vs Returning orders by month
WITH first_purchase AS (
  SELECT
    user_id,
    MIN(created_at) AS first_order_ts
  FROM `bigquery-public-data.thelook_ecommerce.orders`
  GROUP BY user_id
),
orders_labeled AS (
  SELECT
    o.order_id AS order_id,
    o.user_id,
    DATE_TRUNC(DATE(o.created_at), MONTH) AS month,
    CASE
      WHEN o.created_at = fp.first_order_ts THEN 'New'
      ELSE 'Returning'
    END AS customer_type
  FROM `bigquery-public-data.thelook_ecommerce.orders` AS o
  JOIN first_purchase AS fp
    ON o.user_id = fp.user_id
  -- Optional: keep only completed orders
  -- WHERE LOWER(o.status) = 'complete'
)
SELECT
  month,
  customer_type,
  COUNT(DISTINCT order_id) AS orders
FROM orders_labeled
GROUP BY month, customer_type
ORDER BY month, customer_type;
