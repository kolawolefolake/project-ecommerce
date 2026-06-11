-- To create DB called project_codar for Project2

CREATE DATABASE project_codar;

-- To create TABLE called e_commerce

CREATE TABLE e_commerce (
InvoiceNo text,
StockCode text,
Description text,
Quantity integer,
InvoiceDate date,
UnitPrice float,
CustomerID integer,
Country text
);
							
-- To view the table created

select * 
from e_commerce;

-- To copy data into the table e_commerce from csv file

copy e_commerce
from 'C:\Program Files\PostgreSQL\17\data\project\Ecommerce Data.csv'
delimiter ',' 
csv header
ENCODING 'WIN1252';

-- To view the data in the Table 

select * 
from e_commerce;

-- To perform the following 
-- Basic Queries:
--1. •	Total number of transactions

SELECT COUNT(DISTINCT invoiceno) As total_transactions
FROM e_commerce;

--2• Total revenue generated

SELECT SUM(quantity * unitprice) AS total_revenue
FROM e_commerce
WHERE UnitPrice > 0
AND Quantity > 0;

--3• Number of unique customers

SELECT COUNT(DISTINCT customerid) AS unique_customers
FROM e_commerce
WHERE customerid IS NOT NULL;

-- Intermediate Queries:
--1• Top 10 products by revenue

SELECT description AS products, ROUND(CAST(SUM(Quantity * UnitPrice) AS NUMERIC), 2) AS total_revenue
FROM e_commerce
WHERE 
    description IS NOT NULL
    AND unitprice > 0
    AND quantity > 0
GROUP BY description
ORDER BY total_revenue DESC
LIMIT 10;

-- 2• Revenue by country

SELECT country, ROUND(CAST(SUM(Quantity * UnitPrice) AS NUMERIC), 2) AS total_revenue
FROM e_commerce
WHERE 
    unitprice > 0
    AND quantity > 0
GROUP BY country
ORDER BY total_revenue DESC;

-- 3• Monthly sales trend

SELECT TO_CHAR(InvoiceDate, 'YYYY-MM') AS Month,
    ROUND(CAST(SUM(quantity * unitprice) AS NUMERIC), 2) AS monthly_revenue
FROM e_commerce
WHERE 
    unitprice > 0
    AND quantity > 0
GROUP BY TO_CHAR(InvoiceDate, 'YYYY-MM')
ORDER BY Month;

-- Advanced Queries:
--1. Repeat customers (customers with more than 1 purchase)

SELECT customerid, COUNT(DISTINCT invoiceno) AS no_transaction
FROM e_commerce
WHERE 
    customerid IS NOT NULL
    AND unitprice > 0
    AND quantity > 0
GROUP BY customerid
HAVING COUNT(DISTINCT invoiceno) > 1
ORDER BY no_transaction DESC;


-- For the total number of repeat customers

SELECT COUNT(*) AS repeat_customers
FROM (
    SELECT customerid
    FROM e_commerce
    WHERE 
        customerid IS NOT NULL
        AND unitprice > 0
        AND quantity > 0
    GROUP BY customerid
    HAVING COUNT(DISTINCT invoiceno) > 1
) AS repeat_customers;

-- 2 •	Average order value

SELECT 
    AVG(ordervalue) AS AverageOrderValue
FROM (
    SELECT 
        invoiceno,
        SUM(quantity * unitPrice) AS OrderValue
    FROM e_commerce
    WHERE 
        customerid IS NOT NULL
        AND unitprice > 0
        AND quantity > 0
    GROUP BY invoiceno
) AS order_values;

-- Average Order Value for each Customer

SELECT 
    customerid,
    AVG(ordervalue) AS AvgOrderValue
FROM (
    SELECT 
        customerid,
        invoiceno,
        SUM(quantity * unitprice) AS OrderValue
    FROM e_commerce
    WHERE 
        customerid IS NOT NULL
        AND unitprice > 0
        AND quantity > 0
    GROUP BY customerid, invoiceno
) AS t
GROUP BY customerid
ORDER BY AvgOrderValue DESC;

-- 3 •	Top customers by total spend

SELECT 
    customerid,
    ROUND(CAST(SUM(Quantity * UnitPrice) AS NUMERIC), 2) AS TotalSpending
FROM e_commerce
WHERE 
    customerid IS NOT NULL
    AND unitprice > 0
    AND quantity > 0
GROUP BY customerid
ORDER BY TotalSpending DESC
LIMIT 10;

-- To export table back into csv file

COPY e_commerce TO 'C:\Program Files\PostgreSQL\17\data\project\ecommerce_export.csv'
DELIMITER ','
CSV HEADER;
