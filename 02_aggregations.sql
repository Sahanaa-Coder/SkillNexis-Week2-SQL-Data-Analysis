-- Total revenue across all orders.
SELECT SUM(total_price) AS total_revenue
FROM sales;

-- Average order value (one row represents one order).
SELECT AVG(total_price) AS average_order_value
FROM sales;

-- Revenue and order count by category.
SELECT category,
       SUM(total_price) AS revenue,
       COUNT(order_id) AS order_count
FROM sales
GROUP BY category
ORDER BY revenue DESC, category;

-- Revenue by region.
SELECT region,
       SUM(total_price) AS regional_revenue,
       COUNT(order_id) AS order_count
FROM sales
GROUP BY region;

-- Compare total units and average order value by category.
SELECT category,
       SUM(quantity) AS units_sold,
       AVG(total_price) AS average_order_value
FROM sales
GROUP BY category
ORDER BY units_sold DESC, category;