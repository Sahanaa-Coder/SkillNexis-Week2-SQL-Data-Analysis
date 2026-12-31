-- Inspect the complete sales table.
SELECT * FROM sales;

-- Filter orders in the Clothing category.
SELECT *
FROM sales
WHERE category = 'Clothing';

-- Show the highest-value orders first.
SELECT *
FROM sales
ORDER BY total_price DESC, order_id;

-- Count imported orders.
SELECT COUNT(*) AS total_orders
FROM sales;

-- Check the date range represented in the dataset.
SELECT MIN(order_date) AS first_order_date,
       MAX(order_date) AS last_order_date
FROM sales;