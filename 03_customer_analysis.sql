-- Top 10 customers by total spending.
SELECT customer_name,
       SUM(total_price) AS total_spending,
       COUNT(order_id) AS total_orders
FROM sales
GROUP BY customer_name
ORDER BY total_spending DESC, customer_name
LIMIT 10;

-- Customers whose spending is above the average customer spending.
SELECT customer_name,
       SUM(total_price) AS total_spending,
       COUNT(order_id) AS total_orders
FROM sales
GROUP BY customer_name
HAVING SUM(total_price) > (
    SELECT AVG(customer_spending)
    FROM (
        SELECT SUM(total_price) AS customer_spending
        FROM sales
        GROUP BY customer_name
    )
)
ORDER BY total_spending DESC, customer_name;