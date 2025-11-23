CREATE DATABASE BanggoodDB;
GO

USE BanggoodDB;
GO

CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    Category NVARCHAR(100),
    ProductName NVARCHAR(300),
    CurrentPrice FLOAT,
    OriginalPrice FLOAT,
    Rating FLOAT,
    Reviews INT,
    DiscountPercent FLOAT,
    PriceAfterDiscount FLOAT,
    PopularityScore FLOAT
);
select * from [dbo].[Products];


SELECT Category, ROUND(AVG(CurrentPrice), 2) AS AvgPrice
FROM Products
GROUP BY Category
ORDER BY AvgPrice DESC;

SELECT Category, ROUND(AVG(Rating), 2) AS AvgRating
FROM Products
GROUP BY Category
ORDER BY AvgRating DESC;

SELECT Category, COUNT(*) AS ProductCount
FROM Products
GROUP BY Category
ORDER BY ProductCount DESC;

WITH RankedProducts AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY Category ORDER BY Reviews DESC) AS RankPerCategory
    FROM Products
)
SELECT Category, ProductName, Reviews, Rating, CurrentPrice
FROM RankedProducts
WHERE RankPerCategory <= 5
ORDER BY Category, Reviews DESC;


SELECT 
    Category,
    ROUND(SUM(CASE WHEN InStock='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS StockAvailabilityPercent
FROM Products
GROUP BY Category
ORDER BY StockAvailabilityPercent DESC;


