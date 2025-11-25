use blinkitdb;

-- Data Cleaning
select * from blinkit_data;

select count(*) from blinkit_data;
select distinct Item_Fat_Content from blinkit_data;

update blinkit_data
set Item_Fat_Content =
case 
when Item_Fat_Content IN ('LF','low fat') then 'Low Fat'
when Item_Fat_Content= 'reg' then 'Regular'
else Item_Fat_Content
end

--KPIs

--Total Sale
SELECT CAST(SUM(Sales) / 1000000.0 AS DECIMAL(10,2)) AS
Total_Sales_Million
FROM blinkit_data;

--Average Sale
SELECT CAST(AVG(Sales) AS INT) AS Avg_Sales
FROM blinkit_data;

--No. of Orders
SELECT COUNT(*) AS No_of_Orders
FROM blinkit_data;

--Avg Rating
SELECT CAST(AVG(Rating) AS DECIMAL(10,1)) AS Avg_Rating
FROM blinkit_data;

--Total sales by Fat Content
SELECT Item_Fat_Content, CAST(SUM(Sales) AS DECIMAL(10,2)) AS
Total_Sales
FROM blinkit_data
GROUP BY Item_Fat_Content

--Total Sales by Item Type
SELECT Item_Type, CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM blinkit_data
GROUP BY Item_Type
ORDER BY Total_Sales DESC

--Fat Content by Outlet for Total Sales
SELECT Outlet_Location_Type,
ISNULL([Low Fat], 0) AS Low_Fat,
ISNULL([Regular], 0) AS Regular
FROM
(
SELECT Outlet_Location_Type, Item_Fat_Content,
CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM blinkit_data
GROUP BY Outlet_Location_Type, Item_Fat_Content
) AS SourceTable
PIVOT
(
SUM(Total_Sales)
FOR Item_Fat_Content IN ([Low Fat], [Regular])
) AS PivotTable
ORDER BY Outlet_Location_Type;

--Total Sales by Outlet Establishment
SELECT Outlet_Establishment_Year, CAST(SUM(Sales) AS DECIMAL(10,2))
AS Total_Sales
FROM blinkit_data
GROUP BY Outlet_Establishment_Year
ORDER BY Outlet_Establishment_Year

--Percentage of Sales by Outlet Size
SELECT
Outlet_Size,
CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
CAST((SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER()) AS
DECIMAL(10,2)) AS Sales_Percentage
FROM blinkit_data
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;

--Sales by Outlet Location
SELECT Outlet_Location_Type, CAST(SUM(Sales) AS DECIMAL(10,2)) AS
Total_Sales
FROM blinkit_data
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC

--All Metrics by Outlet Type
SELECT Outlet_Type,

CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
CAST(AVG(Sales) AS DECIMAL(10,0)) AS Avg_Sales,
COUNT(*) AS No_Of_Items,
CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating,
CAST(AVG(Item_Visibility) AS DECIMAL(10,2)) AS Item_Visibility

FROM blinkit_data
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC
