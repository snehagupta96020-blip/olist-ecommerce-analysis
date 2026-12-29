-- Tables used: sales, delivered, customers (created in the Python notebook, then saved to SQLite)

-- Query 1: Revenue and orders by month
SELECT month,
       ROUND(SUM(price), 0) AS revenue,
       COUNT(DISTINCT order_id) AS orders
FROM sales
GROUP BY month
ORDER BY month;

-- Query 2: Top 10 product categories by revenue
SELECT product_category_name_english AS category,
       ROUND(SUM(price), 0) AS revenue,
       COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(price) / COUNT(DISTINCT order_id), 1) AS revenue_per_order
FROM sales
WHERE product_category_name_english IS NOT NULL
GROUP BY category
ORDER BY revenue DESC
LIMIT 10;

-- Query 3: Average review score, on-time vs late orders
SELECT is_late,
       COUNT(*) AS orders,
       ROUND(AVG(review_score), 2) AS avg_review
FROM delivered
GROUP BY is_late;

-- Query 4: Review score by how late the order was
SELECT
  CASE
    WHEN delay_days <= 0 THEN '1. On time or early'
    WHEN delay_days <= 3 THEN '2. 1-3 days late'
    WHEN delay_days <= 7 THEN '3. 4-7 days late'
    ELSE '4. 8+ days late'
  END AS delay_group,
  COUNT(*) AS orders,
  ROUND(AVG(review_score), 2) AS avg_review
FROM delivered
GROUP BY delay_group
ORDER BY delay_group;

-- Query 5: Top 10 states by revenue (CTE and JOINs)
WITH order_revenue AS (
    SELECT order_id, SUM(price) AS revenue
    FROM sales
    GROUP BY order_id
)
SELECT c.customer_state AS state,
       COUNT(*) AS orders,
       ROUND(SUM(r.revenue), 0) AS revenue,
       ROUND(AVG(d.delivery_days), 1) AS avg_delivery_days,
       ROUND(AVG(d.review_score), 2) AS avg_review
FROM delivered d
JOIN customers c ON d.customer_id = c.customer_id
JOIN order_revenue r ON d.order_id = r.order_id
GROUP BY state
ORDER BY revenue DESC
LIMIT 10;

-- Query 6: Slowest states (HAVING filters small groups)
SELECT c.customer_state AS state,
       COUNT(*) AS orders,
       ROUND(AVG(d.delivery_days), 1) AS avg_delivery_days,
       ROUND(AVG(d.review_score), 2) AS avg_review
FROM delivered d
JOIN customers c ON d.customer_id = c.customer_id
GROUP BY state
HAVING COUNT(*) >= 200
ORDER BY avg_delivery_days DESC
LIMIT 5;