-- =====================================================
-- RETAIL SALES SQL PROJECT
-- Run this entire script in MySQL Workbench
-- =====================================================

CREATE DATABASE IF NOT EXISTS retail_sql_project;
USE retail_sql_project;

-- =====================================================
-- TABLE: customers
-- =====================================================
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    signup_date DATE
);

INSERT INTO customers VALUES
(1, 'Ravi Kumar', 'Hyderabad', 'Telangana', '2023-01-15'),
(2, 'Sneha Reddy', 'Bengaluru', 'Karnataka', '2023-02-10'),
(3, 'Arjun Mehta', 'Mumbai', 'Maharashtra', '2023-01-20'),
(4, 'Priya Singh', 'Delhi', 'Delhi', '2023-03-05'),
(5, 'Kiran Rao', 'Chennai', 'Tamil Nadu', '2023-02-25'),
(6, 'Anita Sharma', 'Pune', 'Maharashtra', '2023-04-12'),
(7, 'Vikram Nair', 'Kochi', 'Kerala', '2023-01-30'),
(8, 'Divya Iyer', 'Hyderabad', 'Telangana', '2023-05-01'),
(9, 'Rahul Gupta', 'Delhi', 'Delhi', '2023-03-18'),
(10, 'Meena Joshi', 'Bengaluru', 'Karnataka', '2023-02-14');

-- =====================================================
-- TABLE: products
-- =====================================================
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO products VALUES
(101, 'Wireless Mouse', 'Electronics', 499.00),
(102, 'Bluetooth Headphones', 'Electronics', 1499.00),
(103, 'Office Chair', 'Furniture', 4999.00),
(104, 'Study Table', 'Furniture', 3499.00),
(105, 'Notebook Set', 'Stationery', 199.00),
(106, 'Backpack', 'Accessories', 899.00),
(107, 'Water Bottle', 'Accessories', 299.00),
(108, 'LED Lamp', 'Electronics', 799.00),
(109, 'Yoga Mat', 'Fitness', 599.00),
(110, 'Running Shoes', 'Fitness', 2499.00);

-- =====================================================
-- TABLE: orders
-- =====================================================
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders VALUES
(1001, 1, '2023-06-01'),
(1002, 2, '2023-06-02'),
(1003, 3, '2023-06-03'),
(1004, 1, '2023-06-15'),
(1005, 4, '2023-06-18'),
(1006, 5, '2023-06-20'),
(1007, 2, '2023-07-01'),
(1008, 6, '2023-07-05'),
(1009, 7, '2023-07-10'),
(1010, 3, '2023-07-12'),
(1011, 8, '2023-07-15'),
(1012, 9, '2023-08-01'),
(1013, 10, '2023-08-03'),
(1014, 1, '2023-08-10'),
(1015, 5, '2023-08-15');

-- =====================================================
-- TABLE: order_items
-- =====================================================
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO order_items VALUES
(1, 1001, 101, 2),
(2, 1001, 105, 3),
(3, 1002, 102, 1),
(4, 1003, 103, 1),
(5, 1003, 104, 1),
(6, 1004, 106, 2),
(7, 1005, 107, 4),
(8, 1006, 108, 1),
(9, 1007, 109, 2),
(10, 1007, 110, 1),
(11, 1008, 101, 1),
(12, 1009, 102, 2),
(13, 1010, 103, 1),
(14, 1011, 105, 5),
(15, 1012, 106, 1),
(16, 1013, 107, 2),
(17, 1014, 108, 3),
(18, 1014, 109, 1),
(19, 1015, 110, 2),
(20, 1015, 101, 1);

-- =====================================================
-- Quick check
-- =====================================================
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
# Retail SQL Project — Practice Queries & Answers

