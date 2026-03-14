
--                                          Sample Superstore Sales Analysis

-- Description:
-- This project analyzes the Superstore dataset to understand sales performance, profitability, regional performance, category trends,
-- and discount impact. The project includes data cleaning, aggregation, window functions, and business insights using SQL. 


-- Show Databases --
SHOW DATABASES;

-- Create Database --
CREATE DATABASE SuperstoreDB;

-- Use Database --
USE SuperstoreDB;

-- Create Table --
CREATE TABLE Superstore (
Ship_Mode VARCHAR(50),
Segmentsuperstore VARCHAR(50),
Country VARCHAR(50),
City VARCHAR(50),
State VARCHAR(50),
Postal_Code INT,
Region VARCHAR(50),
Category VARCHAR(50),
Sub_Category VARCHAR(50),
Sales DECIMAL(10,2),
Quantity INT,
Discount DECIMAL(4,2),
Profit DECIMAL(10,2)
);

--                                                  DATA VALIDATION AND CLEANING

-- Data Verification --
SELECT * FROM Superstore LIMIT 10;
SELECT COUNT(*) FROM Superstore;

-- Checking NULL values --
SELECT * FROM Superstore 
WHERE Ship_Mode IS NULL 
OR Segment IS NULL 
OR City IS NULL;

SELECT * FROM Superstore 
WHERE Sales IS NULL 
OR Profit IS NULL 
OR Category IS NULL;

-- Checking Duplicate Rows --
SELECT Ship_Mode, Segment, Country, State, City, Sales, Category, Sub_Category, Quantity, Discount, Profit, COUNT(*) 
FROM Superstore 
GROUP BY Ship_Mode, Segment, City, Sales, Country, State, Category, Sub_Category, Quantity, Discount, Profit 
HAVING COUNT(*) > 1;

-- Identify duplicate records to ensure data quality --
SELECT Ship_Mode, Segment, Country, City, State, Postal_Code, Region, Category, Sub_Category, Sales, Quantity, Discount, Profit, 
COUNT(*) AS cnt FROM Superstore 
GROUP BY Ship_Mode, Segment, Country, City, State, Postal_Code, Region, Category, Sub_Category, Sales, Profit, Discount, Quantity 
HAVING COUNT(*) > 1;

--                                                 SQL ANALYSIS QUERIES

-- Calculate total sales and total profit --
SELECT SUM(Sales) AS Total_Sales, 
SUM(Profit) AS TotalProfit 
FROM Superstore;

-- Sales and profit by category --
SELECT SUM(Sales) AS Total_Sales, 
SUM(Profit) AS Total_Profit 
FROM Superstore 
GROUP BY Category;

-- Sales and profit by region --
SELECT SUM(Sales) AS Total_Sales, 
SUM(Profit) AS Total_Profit 
FROM Superstore 
GROUP BY Region;

-- Sales and profit by segment --
SELECT SUM(Sales) AS Total_Sales, 
SUM(Profit) AS Total_Profit 
FROM Superstore 
GROUP BY Segment;

--                                                 AGGREGATE FUNCTION ANALYSIS

-- Sub-Category performance analysis --
SELECT Sub_Category, 
SUM(Sales) AS Total_Sales, 
SUM(Profit) AS Total_Profit 
FROM Superstore 
GROUP BY Sub_Category 
ORDER BY Total_Sales DESC;

-- Average discount by category --
SELECT Category, 
AVG(Discount) AS Avg_Discount 
FROM Superstore 
GROUP BY Category;

-- loss-making sub-categories --
SELECT Sub_Category, 
SUM(Profit) AS Total_Profit 
FROM Superstore 
GROUP BY Sub_Category 
HAVING SUM(Profit) < 0;


--                                                     WINDOW FUNCTION ANALYSIS

-- Rank categories by total sales --
SELECT Category, 
SUM(Sales) AS Total_Sales, 
RANK() OVER (ORDER BY SUM(Sales) DESC) AS Sales_Rank 
FROM Superstore 
GROUP BY Category;

-- Add row number to each record --
SELECT *, ROW_NUMBER() OVER() AS Row_Num FROM Superstore;


--                                                      INSIGHTS

-- 1. Technology category has highest sales. 
-- 2. Some sub-categories generate loss. 
-- 3. West region shows strong performance. 
-- 4. Higher discounts reduce profit. 
-- 5. Consumer segment contributes most sales. 


--                                                    CONCLUSION

-- SQL Analysis helps understand business performance and identify profitable and loss-making areas. 








