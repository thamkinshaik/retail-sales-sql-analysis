# Retail SQL Project — Practice Queries & Answers
## Q1. Order with customer name and date
SELECT c.customer_name, o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;


## Q2. Order item with product name, quantity, total price

SELECT oi.order_id, p.product_name, oi.quantity, (p.price * oi.quantity) AS total_price
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id;

## Q3. Total quantity sold per product

SELECT p.product_name, SUM(oi.quantity) AS total_qty_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_qty_sold DESC;


## Q4. Total amount spent per customer

SELECT c.customer_name, SUM(p.price * oi.quantity) AS total_spent
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;


## Q5. Total revenue per city

SELECT c.city, SUM(p.price * oi.quantity) AS total_revenue
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.city
ORDER BY total_revenue DESC;


## Q6. Top 3 best-selling products (by quantity)

SELECT p.product_name, SUM(oi.quantity) AS total_qty_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_qty_sold DESC
LIMIT 3;


## Q7. Monthly revenue trend

SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month, SUM(p.price * oi.quantity) AS revenue
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY month
ORDER BY month;


## Q8. Repeat customers (more than 1 order)

SELECT c.customer_name, COUNT(o.order_id) AS order_count
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 1;


## Q9. Running total spend per customer (window function)

SELECT 
    c.customer_name,
    o.order_date,
    SUM(p.price * oi.quantity) AS order_total,
    SUM(SUM(p.price * oi.quantity)) OVER (
        PARTITION BY c.customer_name 
        ORDER BY o.order_date
    ) AS running_total
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_name, o.order_date
ORDER BY c.customer_name, o.order_date;
