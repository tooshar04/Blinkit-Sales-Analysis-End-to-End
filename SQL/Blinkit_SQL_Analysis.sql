-- ==========================================
-- BLINKIT SALES ANALYSIS PROJECT
-- ==========================================

-- 1. Total Sales

SELECT
SUM(Item_Outlet_Sales) AS Total_Sales
FROM blinkit;

-- ==========================================

-- 2. Average Sales

SELECT
AVG(Item_Outlet_Sales) AS Average_Sales
FROM blinkit;

-- ==========================================

-- 3. Total Products

SELECT
COUNT(DISTINCT Item_Identifier) AS Total_Products
FROM blinkit;

-- ==========================================

-- 4. Sales by Item Type

SELECT
Item_Type,
SUM(Item_Outlet_Sales) AS Sales
FROM blinkit
GROUP BY Item_Type
ORDER BY Sales DESC;

-- ==========================================

-- 5. Sales by Outlet Type

SELECT
Outlet_Type,
SUM(Item_Outlet_Sales) AS Sales
FROM blinkit
GROUP BY Outlet_Type
ORDER BY Sales DESC;

-- ==========================================

-- 6. Sales by Outlet Size

SELECT
Outlet_Size,
SUM(Item_Outlet_Sales) AS Sales
FROM blinkit
GROUP BY Outlet_Size
ORDER BY Sales DESC;

-- ==========================================

-- 7. Top 10 Products

SELECT
Item_Identifier,
SUM(Item_Outlet_Sales) AS Sales
FROM blinkit
GROUP BY Item_Identifier
ORDER BY Sales DESC
LIMIT 10;

-- ==========================================

-- 8. Fat Content Analysis

SELECT
Item_Fat_Content,
SUM(Item_Outlet_Sales) AS Sales
FROM blinkit
GROUP BY Item_Fat_Content
ORDER BY Sales DESC;

-- ==========================================

-- 9. Outlet Location Analysis

SELECT
Outlet_Location_Type,
SUM(Item_Outlet_Sales) AS Sales
FROM blinkit
GROUP BY Outlet_Location_Type
ORDER BY Sales DESC;

-- ==========================================

-- 10. Sales Contribution %

SELECT
Item_Type,
SUM(Item_Outlet_Sales) AS Sales,

ROUND(
SUM(Item_Outlet_Sales) * 100 /
(
SELECT SUM(Item_Outlet_Sales)
FROM blinkit
),2
) AS Contribution_Percentage

FROM blinkit

GROUP BY Item_Type

ORDER BY Sales DESC;

-- ==========================================

-- 11. Rank Item Types

SELECT
Item_Type,
SUM(Item_Outlet_Sales) AS Sales,

RANK() OVER(
ORDER BY SUM(Item_Outlet_Sales) DESC
) AS Ranking

FROM blinkit

GROUP BY Item_Type;

-- ==========================================

-- 12. Dense Rank Outlet Types

SELECT
Outlet_Type,
SUM(Item_Outlet_Sales) AS Sales,

DENSE_RANK() OVER(
ORDER BY SUM(Item_Outlet_Sales) DESC
) AS Rank_No

FROM blinkit

GROUP BY Outlet_Type;

-- ==========================================

-- 13. Running Total Sales

SELECT
Outlet_Establishment_Year,

SUM(Item_Outlet_Sales) AS Sales,

SUM(
SUM(Item_Outlet_Sales)
) OVER(
ORDER BY Outlet_Establishment_Year
) AS Running_Total

FROM blinkit

GROUP BY Outlet_Establishment_Year;

-- ==========================================

-- 14. Top Product in Each Category

WITH cte AS
(
SELECT
Item_Type,
Item_Identifier,
SUM(Item_Outlet_Sales) AS Sales,

ROW_NUMBER() OVER(
PARTITION BY Item_Type
ORDER BY SUM(Item_Outlet_Sales) DESC
) AS rn

FROM blinkit

GROUP BY Item_Type,
Item_Identifier
)

SELECT *
FROM cte
WHERE rn = 1;

-- ==========================================

-- 15. Quartile Analysis

SELECT
Item_Identifier,
Item_Outlet_Sales,

NTILE(4) OVER(
ORDER BY Item_Outlet_Sales DESC
) AS Quartile

FROM blinkit;

-- ==========================================
-- END OF PROJECT
-- ==========================================