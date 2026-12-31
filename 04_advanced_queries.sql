-- Join each order to its customer's aggregate spending.
SELECT s.order_id,
       s.customer_name,
       s.total_price AS order_total,
       customer_totals.total_spending AS customer_total_spending
FROM sales AS s
JOIN (
    SELECT customer_name,
           SUM(total_price) AS total_spending
    FROM sales
    GROUP BY customer_name
) AS customer_totals
    ON s.customer_name = customer_totals.customer_name
ORDER BY customer_total_spending DESC, s.order_id
LIMIT 10;

-- Classify orders relative to the dataset's average order value (scalar subquery).
SELECT CASE
           WHEN total_price > (SELECT AVG(total_price) FROM sales)
               THEN 'Above average'
           ELSE 'At or below average'
       END AS order_value_band,
       COUNT(*) AS order_count,
       SUM(total_price) AS revenue
FROM sales
GROUP BY order_value_band
ORDER BY order_value_band;

-- Summarize category revenue and label categories by their share of total revenue.
SELECT category,
       SUM(total_price) AS category_revenue,
       CASE
           WHEN SUM(total_price) >= (
               SELECT AVG(category_revenue)
               FROM (
                   SELECT SUM(total_price) AS category_revenue
                   FROM sales
                   GROUP BY category
               )
           ) THEN 'At or above average category revenue'
           ELSE 'Below average category revenue'
       END AS revenue_band
FROM sales
GROUP BY category
ORDER BY category_revenue DESC, category;