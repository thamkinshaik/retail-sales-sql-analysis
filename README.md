# Retail Sales SQL Analysis

SQL project analyzing retail sales data — customer behavior, product performance, and revenue trends using joins, aggregations, and window functions.

## 📂 Project Overview
This project simulates a retail sales database with **Customers, Products, Orders, and Order Items**, and answers real-world business questions using SQL.

## 🗂️ Database Schema
- **customers** — customer_id, customer_name, city, state, signup_date
- **products** — product_id, product_name, category, price
- **orders** — order_id, customer_id, order_date
- **order_items** — order_item_id, order_id, product_id, quantity

## 🔗 ER Diagram

```mermaid
erDiagram
  CUSTOMERS ||--o{ ORDERS : places
  ORDERS ||--o{ ORDER_ITEMS : contains
  PRODUCTS ||--o{ ORDER_ITEMS : "ordered in"
  CUSTOMERS {
    int customer_id PK
    string customer_name
    string city
    string state
    date signup_date
  }
  PRODUCTS {
    int product_id PK
    string product_name
    string category
    decimal price
  }
  ORDERS {
    int order_id PK
    int customer_id FK
    date order_date
  }
  ORDER_ITEMS {
    int order_item_id PK
    int order_id FK
    int product_id FK
    int quantity
  }
```

## 🛠️ Tools Used
- MySQL / MySQL Workbench

## 📊 Business Questions Solved
1. Order details with customer name and date
2. Order items with product name, quantity, and total price
3. Total quantity sold per product
4. Total amount spent per customer
5. Total revenue generated per city
6. Top 3 best-selling products
7. Monthly revenue trend
8. Repeat customers (more than 1 order)
9. Running total of customer spend (window function)

## 🔑 SQL Concepts Used
- Joins (INNER JOIN across multiple tables)
- Aggregation (SUM, COUNT)
- GROUP BY / HAVING
- Window Functions (SUM() OVER PARTITION BY)
- Date functions (DATE_FORMAT)

## 📁 Files
- `retail_sql_project.sql` — Database schema + sample data
- `sql_queries_answers.md` — All business question queries with explanations

## 🚀 How to Run
1. Open MySQL Workbench
2. Run `retail_sql_project.sql` to create the database and load sample data
3. Run queries from `sql_queries_answers.md` to explore insights
