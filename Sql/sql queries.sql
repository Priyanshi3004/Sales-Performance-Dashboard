
-- =====================================================
-- SALES PERFORMANCE DASHBOARD
-- SQL Business Analysis
-- =====================================================

USE sales_db;

-- =====================================================
-- 1. View Complete Dataset
-- =====================================================

SELECT *
FROM sales_performance_cleaned;

-- =====================================================
-- 2. Total Orders
-- =====================================================

SELECT COUNT(*) AS Total_Orders
FROM sales_performance_cleaned;

-- =====================================================
-- 3. Total Sales
-- =====================================================

SELECT SUM(Sales) AS Total_Sales
FROM sales_performance_cleaned;

-- =====================================================
-- 4. Total Profit
-- =====================================================

SELECT SUM(Profit) AS Total_Profit
FROM sales_performance_cleaned;

-- =====================================================
-- 5. Average Order Value
-- =====================================================

SELECT ROUND(AVG(Sales),2) AS Average_Order_Value
FROM sales_performance_cleaned;

-- =====================================================
-- 6. Average Profit Margin
-- =====================================================

SELECT ROUND(AVG(`Profit_Margin (%)`),2) AS Avg_Profit_Margin
FROM sales_performance_cleaned;

-- =====================================================
-- 7. Sales by Region
-- =====================================================

SELECT Region,
SUM(Sales) AS Total_Sales
FROM sales_performance_cleaned
GROUP BY Region
ORDER BY Total_Sales DESC;

-- =====================================================
-- 8. Profit by Region
-- =====================================================

SELECT Region,
SUM(Profit) AS Total_Profit
FROM sales_performance_cleaned
GROUP BY Region
ORDER BY Total_Profit DESC;

-- =====================================================
-- 9. Sales by Product Category
-- =====================================================

SELECT Product_Category,
SUM(Sales) AS Total_Sales
FROM sales_performance_cleaned
GROUP BY Product_Category
ORDER BY Total_Sales DESC;

-- =====================================================
-- 10. Profit by Product Category
-- =====================================================

SELECT Product_Category,
SUM(Profit) AS Total_Profit
FROM sales_performance_cleaned
GROUP BY Product_Category
ORDER BY Total_Profit DESC;

-- =====================================================
-- 11. Top 10 Products by Sales
-- =====================================================

SELECT Product_Name,
SUM(Sales) AS Total_Sales
FROM sales_performance_cleaned
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 10;

-- =====================================================
-- 12. Top 10 Salespersons
-- =====================================================

SELECT Salesperson,
SUM(Sales) AS Total_Sales
FROM sales_performance_cleaned
GROUP BY Salesperson
ORDER BY Total_Sales DESC
LIMIT 10;

-- =====================================================
-- 13. Top 10 Customers
-- =====================================================

SELECT Customer_Name,
SUM(Sales) AS Total_Sales
FROM sales_performance_cleaned
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;

-- =====================================================
-- 14. Sales by Customer Segment
-- =====================================================

SELECT Segment,
SUM(Sales) AS Total_Sales
FROM sales_performance_cleaned
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- =====================================================
-- 15. Profit by Customer Segment
-- =====================================================

SELECT Segment,
SUM(Profit) AS Total_Profit
FROM sales_performance_cleaned
GROUP BY Segment
ORDER BY Total_Profit DESC;

-- =====================================================
-- 16. Monthly Sales Trend
-- =====================================================

SELECT Month,
SUM(Sales) AS Monthly_Sales
FROM sales_performance_cleaned
GROUP BY Month
ORDER BY FIELD(Month,
'January','February','March','April','May','June',
'July','August','September','October','November','December');

-- =====================================================
-- 17. Quarterly Sales
-- =====================================================

SELECT Quarter,
SUM(Sales) AS Quarterly_Sales
FROM sales_performance_cleaned
GROUP BY Quarter
ORDER BY Quarter;

-- =====================================================
-- 18. Yearly Sales
-- =====================================================

SELECT Year,
SUM(Sales) AS Yearly_Sales
FROM sales_performance_cleaned
GROUP BY Year;

-- =====================================================
-- 19. Payment Method Analysis
-- =====================================================

SELECT Payment_Method,
SUM(Sales) AS Total_Sales
FROM sales_performance_cleaned
GROUP BY Payment_Method
ORDER BY Total_Sales DESC;

-- =====================================================
-- 20. Shipping Mode Analysis
-- =====================================================

SELECT Shipping_Mode,
COUNT(*) AS Total_Orders
FROM sales_performance_cleaned
GROUP BY Shipping_Mode
ORDER BY Total_Orders DESC;

-- =====================================================
-- 21. Order Status Analysis
-- =====================================================

SELECT Order_Status,
COUNT(*) AS Total_Orders
FROM sales_performance_cleaned
GROUP BY Order_Status;

-- =====================================================
-- 22. Average Customer Rating
-- =====================================================

SELECT ROUND(AVG(Customer_Rating),2) AS Average_Rating
FROM sales_performance_cleaned;

-- =====================================================
-- 23. Highest Sales Order
-- =====================================================

SELECT Order_ID,
Customer_Name,
Sales
FROM sales_performance_cleaned
ORDER BY Sales DESC
LIMIT 10;

-- =====================================================
-- 24. Highest Profit Orders
-- =====================================================

SELECT Order_ID,
Customer_Name,
Profit
FROM sales_performance_cleaned
ORDER BY Profit DESC
LIMIT 10;

-- =====================================================
-- 25. Sales by State
-- =====================================================

SELECT State,
SUM(Sales) AS Total_Sales
FROM sales_performance_cleaned
GROUP BY State
ORDER BY Total_Sales DESC;

-- =====================================================
-- 26. Sales by City
-- =====================================================

SELECT City,
SUM(Sales) AS Total_Sales
FROM sales_performance_cleaned
GROUP BY City
ORDER BY Total_Sales DESC;

-- =====================================================
-- 27. Discount Analysis
-- =====================================================

SELECT `Discount (%)`,
COUNT(*) AS Orders,
SUM(Sales) AS Total_Sales
FROM sales_performance_cleaned
GROUP BY `Discount (%)`
ORDER BY `Discount (%)`;

-- =====================================================
-- 28. Best Selling Quantity
-- =====================================================

SELECT Product_Name,
SUM(Quantity) AS Total_Quantity
FROM sales_performance_cleaned
GROUP BY Product_Name
ORDER BY Total_Quantity DESC
LIMIT 10;

-- =====================================================
-- 29. Revenue by Year and Quarter
-- =====================================================

SELECT Year,
Quarter,
SUM(Sales) AS Total_Sales
FROM sales_performance_cleaned
GROUP BY Year, Quarter
ORDER BY Year, Quarter;

-- =====================================================
-- 30. Executive Summary
-- =====================================================

SELECT
COUNT(*) AS Total_Orders,
SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit,
ROUND(AVG(Sales),2) AS Average_Order_Value,
ROUND(AVG(`Profit_Margin (%)`),2) AS Avg_Profit_Margin,
ROUND(AVG(Customer_Rating),2) AS Avg_Customer_Rating
FROM sales_performance_cleaned;