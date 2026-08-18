USE week2_assignment;

-- Q1. Display all data
SELECT *
FROM week2;


-- Q2. Total number of orders
SELECT COUNT(*) AS total_orders
FROM week2;


-- Q3. Total sales
SELECT SUM(total_price) AS total_sales
FROM week2;


-- Q4. Average order value
SELECT AVG(total_price) AS average_order_value
FROM week2;


-- Q5. Top 5 Customers
SELECT customer_name,
       SUM(total_price) AS total_spent
FROM week2
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 5;


-- Q6. Sales by Category
SELECT category,
       SUM(total_price) AS total_sales
FROM week2
GROUP BY category
ORDER BY total_sales DESC;


-- Q7. Average Order Value by Category
SELECT category,
       AVG(total_price) AS average_order_value
FROM week2
GROUP BY category
ORDER BY average_order_value DESC;


-- Q8. Sales by Region
SELECT region,
       SUM(total_price) AS total_sales
FROM week2
GROUP BY region
ORDER BY total_sales DESC;


-- Q9. Orders above Average Order Value
SELECT order_id,
       customer_name,
       total_price
FROM week2
WHERE total_price > (
    SELECT AVG(total_price)
    FROM week2
)
ORDER BY total_price DESC;


-- Q10. Categorize Orders using CASE
SELECT order_id,
       customer_name,
       total_price,
       CASE
           WHEN total_price >= 5000 THEN 'High'
           WHEN total_price >= 2000 THEN 'Medium'
           ELSE 'Low'
       END AS order_category
FROM week2
ORDER BY total_price DESC;

-- Top Customers
SELECT customer_name,
       SUM(total_price) AS total_spent
FROM week2
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 5;


-- Average Order Value
SELECT AVG(total_price) AS average_order_value
FROM week2;