USE EcommerceDB;
GO

------------------------------------------------------------
-- 1. BASIC SELECT
------------------------------------------------------------

-- Select all customers
SELECT * FROM Customers;

-- Select specific columns
SELECT first_name, last_name, email FROM Customers;

------------------------------------------------------------
-- 2. WHERE FILTERING
------------------------------------------------------------

-- Customers from Mumbai
SELECT * 
FROM Customers
WHERE city = 'Mumbai';

-- Orders with status 'Delivered'
SELECT order_id, customer_id, status
FROM Orders
WHERE status = 'Delivered';

-- Products above 1000 price
SELECT product_name, price
FROM Products
WHERE price > 1000;

------------------------------------------------------------
-- 3. LIKE OPERATOR
------------------------------------------------------------

-- Find customers whose name starts with 'S'
SELECT first_name, last_name
FROM Customers
WHERE first_name LIKE 'S%';

-- Emails containing 'example'
SELECT email 
FROM Customers
WHERE email LIKE '%example%';

------------------------------------------------------------
-- 4. BETWEEN OPERATOR
------------------------------------------------------------

-- Products with price between 500 and 20000
SELECT product_name, price
FROM Products
WHERE price BETWEEN 500 AND 20000;

-- Orders placed in a date range
SELECT order_id, order_date
FROM Orders
WHERE order_date BETWEEN '2025-01-01' AND '2025-12-31';

------------------------------------------------------------
-- 5. IN & OR CONDITIONS
------------------------------------------------------------

-- Customers from Mumbai or Delhi
SELECT first_name, city
FROM Customers
WHERE city IN ('Mumbai', 'Delhi');

-- Products in Electronics or Books category
SELECT product_name, category_id
FROM Products
WHERE category_id IN (1, 3);

------------------------------------------------------------
-- 6. ORDER BY
------------------------------------------------------------

-- Order products by price (ascending)
SELECT product_name, price
FROM Products
ORDER BY price ASC;

-- Order products by price (descending)
SELECT product_name, price
FROM Products
ORDER BY price DESC;

-- Order customers by last name
SELECT first_name, last_name
FROM Customers
ORDER BY last_name;

------------------------------------------------------------
-- 7. LIMIT / TOP (SQL Server syntax uses TOP)
------------------------------------------------------------

-- Top 5 most expensive products
SELECT TOP 5 product_name, price
FROM Products
ORDER BY price DESC;

-- First 3 customers
SELECT TOP 3 *
FROM Customers;

------------------------------------------------------------
-- 8. DISTINCT
------------------------------------------------------------

-- Distinct cities where customers live
SELECT DISTINCT city
FROM Customers;

------------------------------------------------------------
-- 9. ALIASING
------------------------------------------------------------

-- Alias columns for readability
SELECT first_name + ' ' + last_name AS FullName, email AS ContactEmail
FROM Customers;

-- Alias tables
SELECT c.first_name, o.order_id, o.status
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id;
