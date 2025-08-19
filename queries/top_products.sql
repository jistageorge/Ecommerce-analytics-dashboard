SELECT
  p.name AS product_name,
  p.category,
  SUM(oi.sale_price) AS total_revenue,
  COUNT(*) AS units_sold
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
JOIN `bigquery-public-data.thelook_ecommerce.products` AS p
  ON oi.product_id = p.id
GROUP BY p.name, p.category
ORDER BY total_revenue DESC
LIMIT 10;
