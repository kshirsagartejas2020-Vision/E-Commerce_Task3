📘 Task 3: Data Retrieval with SELECT Queries (SQL Server)

📌 Overview

This task demonstrates how to retrieve and filter data from the E-commerce database schema using SELECT queries.
It covers filtering with conditions, pattern matching, range queries, sorting, limiting results, removing duplicates, and aliasing.

All queries are written in SQL Server (T-SQL) and run on the database created in Task 1 and populated in Task 2.


📂 Features

✅ Select all columns or specific columns
✅ Filter rows using WHERE, LIKE, BETWEEN, IN
✅ Sort results with ORDER BY ASC/DESC
✅ Limit results using TOP (SQL Server)
✅ Remove duplicates with DISTINCT
✅ Use column and table aliases for readability


⚙️ Operations in task3.sql
🔹 1. BASIC SELECT

Retrieve all columns (SELECT *).

Retrieve specific columns (first_name, email).

🔹 2. WHERE FILTERING

Customers from a specific city (city = 'Mumbai').

Orders with a specific status (Delivered).

Products above a certain price.

🔹 3. LIKE OPERATOR

Customers whose names start with S.

Emails containing example.

🔹 4. BETWEEN OPERATOR

Products with price range (500 → 20000).

Orders within a date range.

🔹 5. IN & OR CONDITIONS

Customers from Mumbai or Delhi.

Products in selected categories (Electronics, Books).

🔹 6. ORDER BY

Sort products by price ascending/descending.

Sort customers by last name.

🔹 7. LIMIT / TOP

Get Top 5 most expensive products.

Get Top 3 customers.

🔹 8. DISTINCT

Fetch distinct cities of customers.

🔹 9. ALIASING

Alias columns (FullName, ContactEmail).

Alias tables (c, o for Customers, Orders).


✅ Outcome

Ability to retrieve, filter, sort, and limit data.

Learn how to remove duplicates with DISTINCT.

Understand how to improve query readability with aliases.


🔑 Key Concepts

Filtering rows (WHERE, LIKE, BETWEEN, IN)

Projection (selecting specific columns)

Sorting (ORDER BY)

Limiting results (TOP)

Removing duplicates (DISTINCT)

Aliasing for better readability