-- Week 2: Joins and Relationships Assignment
USE salesdb;

------------------------------------------------------------
-- Question 1 🧑‍💼
-- Get firstName, lastName, email, and officeCode of employees
-- INNER JOIN employees with offices on officeCode
------------------------------------------------------------
SELECT 
    e.firstName,
    e.lastName,
    e.email,
    e.officeCode,
    o.city AS officeCity
FROM employees e
INNER JOIN offices o
    ON e.officeCode = o.officeCode;

------------------------------------------------------------
-- Question 2 🛍️
-- Get productName, productVendor, and productLine
-- LEFT JOIN products with productlines on productLine
------------------------------------------------------------
SELECT 
    p.productName,
    p.productVendor,
    pl.productLine
FROM products p
LEFT JOIN productlines pl
    ON p.productLine = pl.productLine;

------------------------------------------------------------
-- Question 3 📦
-- Retrieve orderDate, shippedDate, status, and customerNumber
-- Use RIGHT JOIN customers with orders on customerNumber
-- Show only first 10 orders
------------------------------------------------------------
SELECT 
    o.orderDate,
    o.shippedDate,
    o.status,
    c.customerNumber,
    c.customerName
FROM customers c
RIGHT JOIN orders o
    ON c.customerNumber = o.customerNumber
LIMIT 10;
