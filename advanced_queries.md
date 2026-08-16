# Retail SQL Project — Advanced Queries (CTEs & Subqueries)
## Q10. Customers whose spend is above average total spend (Subquery)

SELECT customer_name, total_spent
FROM (
    SELECT c.customer_name, SUM(p.price * oi.quantity) AS total_spent
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    JOIN customers c ON o.customer_id = c.customer_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY c.customer_name
) AS customer_totals
WHERE total_spent > (
    SELECT AVG(total_spent) FROM (
        SELECT SUM(p.price * oi.quantity) AS total_spent
        FROM order_items oi
        JOIN orders o ON oi.order_id = o.order_id
        JOIN products p ON oi.product_id = p.product_id
        GROUP BY o.customer_id
    ) AS avg_calc
);


## Q11. Products with total revenue above ₹2000 (CTE)

WITH product_revenue AS (
    SELECT p.product_name, SUM(p.price * oi.quantity) AS total_revenue
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY p.product_name
)
SELECT * FROM product_revenue
WHERE total_revenue > 2000
ORDER BY total_revenue DESC;


## Q12. Second highest order value (CTE + Window Function)

WITH order_totals AS (
    SELECT o.order_id, SUM(p.price * oi.quantity) AS order_value
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY o.order_id
),
ranked AS (
    SELECT order_id, order_value,
           DENSE_RANK() OVER (ORDER BY order_value DESC) AS rnk
    FROM order_totals
)
SELECT order_id, order_value FROM ranked WHERE rnk = 2;


## Q13. Most recent order date per customer (CTE + Window Function)

WITH recent_orders AS (
    SELECT customer_id, order_date,
           ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date DESC) AS rn
    FROM orders
)
SELECT c.customer_name, ro.order_date AS most_recent_order
FROM recent_orders ro
JOIN customers c ON ro.customer_id = c.customer_id
WHERE ro.rn = 1;


## Q14. Rank products within each category by revenue (CTE + RANK)
WITH product_revenue AS (
    SELECT p.category, p.product_name, SUM(p.price * oi.quantity) AS total_revenue
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY p.category, p.product_name
)
SELECT category, product_name, total_revenue,
       RANK() OVER (PARTITION BY category ORDER BY total_revenue DESC) AS category_rank
FROM product_revenue
ORDER BY category, category_rank;


## Q15. Customers who bought from more than 2 categories (Subquery + Join)

SELECT c.customer_name, COUNT(DISTINCT p.category) AS category_count
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_name
HAVING COUNT(DISTINCT p.category) > 2;


## 🔑 Concepts Used
 ## Subqueries (nested SELECT in WHERE / FROM)
## Common Table Expressions (WITH clause)
##  Window Functions (RANK, DENSE_RANK, ROW_NUMBER)
##  PARTITION BY for group-wise ranking