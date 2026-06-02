# 🛒 SQL for Data Analysis — E-Commerce Database

> **Task 3 | Data Analyst Internship | Elevate Labs**

---

## 📌 Objective
Use SQL queries to extract and analyze data from a relational e-commerce database, demonstrating core data analysis skills using MySQL.

---

## 🛠 Tools Used
- **Database:** MySQL
- **Dataset:** Custom Ecommerce_SQL_Database (built from scratch)

---

## 📁 Project Structure

```
sql-data-analysis/
│
├── ecommerce_analysis.sql   ← All SQL queries (schema + data + analysis)
├── README.md                ← This file
└── screenshots/             ← Output screenshots (add after running)
```

---

## 🗄️ Database Schema

The database contains 4 tables:

| Table         | Description                              |
|---------------|------------------------------------------|
| `customers`   | Customer info (name, city, signup date)  |
| `products`    | Product catalog (name, category, price)  |
| `orders`      | Order header (customer, date, status)    |
| `order_items` | Order line items (product, qty, price)   |

---

## 📊 What the SQL File Covers

| Section | Topic |
|---------|-------|
| 1 | Database & Table Setup (DDL) |
| 2 | Sample Data Insertion |
| 3 | SELECT, WHERE, ORDER BY, GROUP BY |
| 4 | INNER JOIN, LEFT JOIN, RIGHT JOIN |
| 5 | Aggregate Functions — SUM, AVG, ARPU |
| 6 | Subqueries (nested & correlated) |
| 7 | HAVING clause |
| 8 | Views (3 analytical views) |
| 9 | NULL Handling (COALESCE, IFNULL) |
| 10 | Indexes + EXPLAIN for optimization |

---

## 🔑 Key Analyses Performed

- ✅ Total & monthly revenue trends
- ✅ Average Revenue Per User (ARPU)
- ✅ Top 5 highest-spending customers
- ✅ Best-selling products by quantity
- ✅ Revenue breakdown by category
- ✅ Customers with no orders (LEFT JOIN)
- ✅ Products never ordered (subquery)
- ✅ Query optimization with indexes

---

## ▶️ How to Run

1. Open **MySQL Workbench** (or any MySQL client)
2. Open the file `ecommerce_analysis.sql`
3. Run the entire script (Ctrl + Shift + Enter) or section by section
4. View results in the output panel

---

## 💡 Interview Questions — Answers

### 1. What is the difference between WHERE and HAVING?
- **WHERE** filters rows **before** grouping — it works on individual row data.
- **HAVING** filters rows **after** grouping — it works on aggregated results like `SUM()` or `COUNT()`.
- Example: `WHERE price > 500` vs `HAVING SUM(revenue) > 10000`

### 2. What are the different types of joins?
| Join Type | Returns |
|-----------|---------|
| INNER JOIN | Only matching rows from both tables |
| LEFT JOIN | All rows from left table + matched rows from right |
| RIGHT JOIN | All rows from right table + matched rows from left |
| FULL OUTER JOIN | All rows from both tables (MySQL uses UNION) |
| CROSS JOIN | Cartesian product of both tables |
| SELF JOIN | A table joined with itself |

### 3. How do you calculate average revenue per user (ARPU) in SQL?
```sql
SELECT
    SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT o.customer_id) AS arpu
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status != 'cancelled';
```
ARPU = Total Revenue ÷ Number of Unique Customers

### 4. What are subqueries?
A **subquery** is a SQL query nested inside another query. It can appear in the `SELECT`, `FROM`, or `WHERE` clause.
- **Scalar subquery** → returns a single value
- **Row subquery** → returns one row
- **Table subquery** → returns a result set (used in FROM)
- **Correlated subquery** → references the outer query

### 5. How do you optimize a SQL query?
- Use **indexes** on columns used in JOIN, WHERE, and ORDER BY
- Avoid `SELECT *` — select only needed columns
- Use `EXPLAIN` to analyze the query execution plan
- Replace correlated subqueries with JOINs where possible
- Use `LIMIT` to restrict result size
- Filter early using WHERE before grouping
- Avoid functions on indexed columns in WHERE clauses

### 6. What is a view in SQL?
A **view** is a saved/virtual table based on a SQL query. It doesn't store data itself — it runs the underlying query each time it is called.
- Used to simplify complex queries
- Provides a layer of security (hides raw table structure)
- Makes code reusable and readable
```sql
CREATE VIEW vw_customer_revenue AS
SELECT customer_id, SUM(total) AS revenue FROM orders GROUP BY customer_id;
```

### 7. How would you handle null values in SQL?
- `COALESCE(column, 'default')` → returns first non-NULL value
- `IFNULL(column, 'default')` → MySQL-specific null replacement
- `IS NULL` / `IS NOT NULL` → filter NULL rows
- `NULLIF(a, b)` → returns NULL if a = b (avoids division by zero)
- Always handle NULLs in aggregate functions — `AVG()` ignores NULLs automatically

---

## 👤 Author
**Data Analyst Intern — Elevate Labs**
Task 3 | SQL for Data Analysis
