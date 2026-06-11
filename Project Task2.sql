-- To create a DB called CODAR for the extraction of dataset for Task2 Project

CREATE DATABASE codar;

-- To create a TABLE called e-commerce

CREATE TABLE e_commerce (InvoiceNo varchar(200), StockCode varchar(200), Description text
						Quantity integer, InvoiceDate date, UnitPrice float
						CustomerID integer, Country text)