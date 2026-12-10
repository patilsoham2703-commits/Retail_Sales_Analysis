-- RETAIL SALES & BUSINESS PERFORMANCE ANALYSIS
-- Dataset: Sample Superstore
-- Total Records: 10,194

-- 1. Overall Sales and Profit
-- 2. Sales and Profit by Category
-- 3. Sales and Profit by Region
-- 4. Monthly Sales and Profit Trend
-- 5. Top 10 Products by Sales
-- 6. Unique Orders and Customers
-- 7. Average Order Value
-- 8. Overall Profit Margin

SELECT COUNT(*) AS Total_Records
FROM superstore_orders;
SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    AVG(Sales) AS Average_Sales
FROM superstore_orders;
SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore_orders
GROUP BY Category
ORDER BY Total_Sales DESC;
SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore_orders
GROUP BY Region
ORDER BY Total_Sales DESC;
SELECT
    strftime('%Y-%m', "Order Date") AS Order_Month,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore_orders
GROUP BY strftime('%Y-%m', "Order Date")
ORDER BY Order_Month;
SELECT
    "Order Date"
FROM superstore_orders
LIMIT 10;
SELECT
    SUBSTR("Order Date", 7, 4) || '-' ||
    SUBSTR("Order Date", 4, 2) AS Order_Month,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore_orders
GROUP BY Order_Month
ORDER BY Order_Month;
SELECT
    "Product Name",
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore_orders
GROUP BY "Product Name"
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    COUNT(DISTINCT "Order ID") AS Total_Orders,
    COUNT(DISTINCT "Customer Name") AS Total_Customers
FROM superstore_orders;
SELECT
    SUM(Sales) AS Total_Sales,
    COUNT(DISTINCT "Order ID") AS Total_Orders,
    ROUND(
        SUM(Sales) / COUNT(DISTINCT "Order ID"), 2
    ) AS Average_Order_Value
FROM superstore_orders;
SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(
        (SUM(Profit) * 100.0) / SUM(Sales), 2
    ) AS Profit_Margin_Percentage
FROM superstore_orders;