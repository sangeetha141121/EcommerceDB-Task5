# EcommerceDB-Task5
Learn to combine data from multiple tables using different types of SQL joins and understand how relationships work in relational databases.
# Task 5 – SQL Joins (Inner, Left, Right, Full)

## 📌 Objective
Learn to combine data from multiple tables using different types of SQL joins and understand how relationships work in relational databases.

---

## 🛠️ Tools Used
- DB Browser for SQLite / MySQL Workbench
- GitHub for submission

---

## 📂 Deliverables
- `task5.sql` → SQL queries demonstrating INNER, LEFT, RIGHT, and FULL joins
- `README.md` → Explanation of joins and interview answers
- Screenshots (optional) → Showing query execution results

---

## 🗄️ Table Schema (Customers & Orders Example)
```sql
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(100),
    amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
