SELECT
  DATE_TRUNC(created_at, MONTH) AS month,
  COUNT(*) AS orders_count
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY month
ORDER BY month;
