select * from swiggy_data

-- Data Cleaning
-- Check for Null Values in Each Column
SELECT
	SUM(CASE WHEN State IS NULL THEN 1 ELSE 0 END) AS null_state,
	SUM(CASE WHEN City IS NULL THEN 1 ELSE 0 END) AS null_city,
	SUM(CASE WHEN Order_Date IS NULL THEN 1 ELSE 0 END) AS null_order_date,
	SUM(CASE WHEN Restaurant_Name IS NULL THEN 1 ELSE 0 END) AS null_restaurant,
	SUM(CASE WHEN Location IS NULL THEN 1 ELSE 0 END) AS null_location,
	SUM(CASE WHEN Category IS NULL THEN 1 ELSE 0 END) AS null_category,
	SUM(CASE WHEN Dish_Name IS NULL THEN 1 ELSE 0 END) AS null_dish,
	SUM(CASE WHEN Price_INR IS NULL THEN 1 ELSE 0 END) AS null_price,
	SUM(CASE WHEN Rating IS NULL THEN 1 ELSE 0 END) AS null_rating,
	SUM(CASE WHEN Rating_Count IS NULL THEN 1 ELSE 0 END) AS null_rating_count
FROM swiggy_data;


-- Blank or Empty Strings
SELECT * FROM swiggy_data
WHERE State = '' OR City = '' OR Restaurant_Name = '' OR Location = '' OR Category = '' OR Dish_Name = ''

--Duplicate Detection
SELECT 
State, City, Order_Date, Restaurant_Name, Location, Category, Dish_Name, Price_INR, Rating, Rating_Count,
COUNT(*) AS CNT
FROM swiggy_data
GROUP BY State, City, Order_Date, Restaurant_Name, Location, Category, Dish_Name, Price_INR, Rating, Rating_Count
HAVING COUNT(*)>1

-- delete Duplicates
WITH CTE AS(
SELECT *, ROW_NUMBER() OVER(
	PARTITION BY State, City, Order_Date, Restaurant_Name, Location, 
	Category, Dish_Name, Price_INR, Rating, Rating_Count
ORDER BY (SELECT NULL)
) AS rn
FROM swiggy_data
)
DELETE FROM CTE WHERE rn>1

--CREATE SCHEMA
--DATE TABLE
CREATE TABLE dim_date(
date_id INT IDENTITY(1,1) PRIMARY KEY,
Full_Date DATE,
Year INT,
Month INT,
Month_Name VARCHAR(20),
Quarter INT,
Day INT,
Week INT
)

-- Location Table
CREATE TABLE dim_location(
	location_id INT IDENTITY(1,1) PRIMARY KEY,
	State VARCHAR(100),
	City VARCHAR(100),
	Location VARCHAR(200)
);

-- Restaurant Table
CREATE TABLE dim_restaurant(
restaurant_id INT IDENTITY(1,1) PRIMARY KEY,
Restaurant_Name VARCHAR(200)
);

-- Dish Table
CREATE TABLE dim_dish(
dish_id INT IDENTITY(1,1) PRIMARY KEY,
Dish_Name VARCHAR(250)
);


-- Category Table
CREATE TABLE dim_category(
category_id INT IDENTITY(1,1) PRIMARY KEY,
Category VARCHAR(250)
);

-- FACT TABLE
CREATE TABLE fact_swiggy_orders(
order_id INT IDENTITY(1,1) PRIMARY KEY,

date_id INT,
Price_INR DECIMAL(10,2),
Rating DECIMAL(4,2),
Rating_Count INT,

location_id INT,
restaurant_id INT,
category_id INT,
dish_id INT,

FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
FOREIGN KEY (location_id) REFERENCES dim_location(location_id),
FOREIGN KEY (restaurant_id) REFERENCES dim_restaurant(restaurant_id),
FOREIGN KEY (category_id) REFERENCES dim_category(category_id),
FOREIGN KEY (dish_id) REFERENCES dim_dish(dish_id)
);


select * from fact_swiggy_orders

-- INSERT DATA INTO THE TABLES
--dim date
INSERT INTO dim_date (Full_Date, Year, Month, Month_Name, Quarter, Day, Week)
SELECT DISTINCT
	Order_Date,
	YEAR(Order_Date),
	MONTH(Order_Date),
	DATENAME(MONTH, Order_Date),
	DATEPART(QUARTER, Order_Date),
	DAY(Order_Date),
	DATEPART(WEEK, Order_Date)
FROM swiggy_data
WHERE Order_Date IS NOT NULL;

 select * from dim_date

/*
SELECT TABLE_NAME  
FROM INFORMATION_SCHEMA.TABLES;

USE swiggy_database;
GO
*/

-- Location Table:
INSERT INTO dim_location (State, City, Location)
SELECT DISTINCT State, City, Location FROM swiggy_data;

--Restaurant Table
INSERT INTO dim_restaurant (Restaurant_Name)
SELECT DISTINCT Restaurant_Name FROM swiggy_data;

--Category
INSERT INTO dim_category (Category)
SELECT DISTINCT Category FROM swiggy_data;

-- Dish
INSERT INTO dim_dish (Dish_Name)
SELECT DISTINCT Dish_Name FROM swiggy_data

-- Fact Table:
INSERT INTO fact_swiggy_orders
(
	date_id,
	Price_INR,
	Rating,
	Rating_Count,
	location_id,
	restaurant_id,
	category_id,
	dish_id
)

SELECT
	dd.date_id,
	s.Price_INR,
	s.Rating,
	s.Rating_Count,

	dl.location_id,
	dr.restaurant_id,
	dc.category_id,
	dsh.dish_id
FROM swiggy_data s

JOIN dim_date dd
	ON dd.Full_Date = s.Order_Date

JOIN dim_location dl
	ON dl.State = s.State
	AND dl.City = s.City
	AND dl.Location = s.Location

JOIN dim_restaurant dr
	ON dr.Restaurant_Name = s.Restaurant_Name

JOIN dim_category dc
	ON dc.Category = s.Category

JOIN dim_dish dsh
	ON dsh.Dish_Name = s.Dish_Name

SELECT * FROM fact_swiggy_orders

--schema
SELECT * FROM fact_swiggy_orders f
JOIN dim_date d ON f.date_id = d.date_id
JOIN dim_location l ON f.location_id = l.location_id
JOIN dim_restaurant r ON f.restaurant_id = r.restaurant_id
JOIN dim_category c ON f.category_id = c.category_id
JOIN dim_dish di ON f.dish_id = di.dish_id;

--KPIs

--Total Orders
SELECT COUNT(*) as Total_Orders FROM fact_swiggy_orders

--Total Revenue
SELECT 
	FORMAT(SUM(CONVERT(FLOAT, Price_INR))/1000000, 'N2') + ' INR Million' 
AS Total_Revenue 
FROM fact_swiggy_orders;

--Average Dish Price
SELECT 
	FORMAT(AVG(CONVERT(FLOAT, Price_INR)), 'N2') + ' INR' 
AS Total_Revenue 
FROM fact_swiggy_orders;

-- Average Rating
SELECT 
AVG(Rating) as Avg_Rating
FROM fact_swiggy_orders;

--Deep Dve Analysis

-- Monthly Order Trends
SELECT
d.year,
d.month,
d.month_name,
count(*) AS Total_Orders
FROM fact_swiggy_orders f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY d.Year,
d.Month,
d.Month_Name
Order By COUNT (*) DESC;

-- Monthly Revenue Trends
SELECT
d.year,
d.month,
d.month_name,
FORMAT(SUM(CONVERT(FLOAT, Price_INR))/1000000, 'N2') + ' INR Million' 
AS Total_Revenue 
FROM fact_swiggy_orders f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY d.Year,
d.Month,
d.Month_Name
Order By month;
--Order By Total_Revenue DESC;

-- Quarterly Trend
SELECT
d.year,
d.quarter,
count(*) AS Total_Orders
FROM fact_swiggy_orders f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY d.Year,
d.Quarter;

-- Yearly Trend
SELECT
d.Year,
count(*) as Total_Orders
FROM fact_swiggy_orders f
JOIN dim_date d ON f.date_id = d.date_id
group by d.Year
order by count(*) desc;

-- Orders by Day of Week (Mon-Sun)
SELECT
DATENAME(WEEKDAY, d.Full_Date) as day_name,
COUNT(*) AS total_orders
FROM fact_swiggy_orders f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY DATENAME(WEEKDAY, d.Full_Date), DATEPART(WEEKDAY, d.full_date)
ORDER BY DATEPART(WEEKDAY, d.Full_Date);

-- top 10 cities by order volume
SELECT TOP 10
l.City,
COUNT(*) AS Total_Orders From fact_swiggy_orders f
JOIN dim_location l
ON l.location_id = f.location_id
GROUP BY l.City
ORDER BY COUNT(*) DESC;

-- top 10 cities by Revenue
SELECT TOP 10
l.City,
FORMAT(SUM(CONVERT(FLOAT, Price_INR))/1000000, 'N2') + ' INR Million' 
AS Total_Revenue From fact_swiggy_orders f
JOIN dim_location l
ON l.location_id = f.location_id
GROUP BY l.City
ORDER BY Total_Revenue DESC;

-- top 10 States by Revenue
SELECT TOP 10
l.State,
FORMAT(SUM(CONVERT(FLOAT, Price_INR))/1000000, 'N2') + ' INR Million' 
AS Total_Revenue From fact_swiggy_orders f
JOIN dim_location l
ON l.location_id = f.location_id
GROUP BY l.State
ORDER BY Total_Revenue DESC;

-- top 10 Restaurants by Revenue
SELECT TOP 10
r.restaurant_name,
FORMAT(SUM(CONVERT(FLOAT, Price_INR))/1000000, 'N2') + ' INR Million' 
AS Total_Revenue From fact_swiggy_orders f
JOIN dim_restaurant r
ON r.restaurant_id = f.restaurant_id
GROUP BY r.Restaurant_Name
ORDER BY Total_Revenue DESC;

-- top 10 Categories by Order
SELECT TOP 10
c.category,
COUNT(*)
AS Total_Orders From fact_swiggy_orders f
JOIN dim_category c
ON c.category_id = f.category_id
GROUP BY c.Category
ORDER BY Total_Orders DESC;

-- Most Ordered Dishes
SELECT TOP 10
ds.dish_name,
COUNT(*)
AS Total_Orders From fact_swiggy_orders f
JOIN dim_dish ds
ON ds.dish_id = f.dish_id
GROUP BY ds.Dish_Name
ORDER BY Total_Orders DESC;

-- Cuisine Performance (Orders + Avg Rating)
SELECT
c.Category,
COUNT (*) AS Total_Orders, 
AVG (f.rating) as avg_rating
FROM fact_swiggy_orders f
JOIN dim_category c ON f.category_id = c.category_id
GROUP BY C.Category
ORDER BY Total_Orders DESC;

-- Customer Spending Insights
--Total Orders By Price Range
SELECT
	CASE
		WHEN PRICE_INR < 100 THEN 'Under 100'
		WHEN PRICE_INR BETWEEN 100 AND 199 THEN '100-199'
		WHEN PRICE_INR BETWEEN 200 AND 299 THEN '200-399'
		WHEN PRICE_INR BETWEEN 300 AND 499 THEN '300-499'
		ELSE '500+'
	END AS Price_Range,
	COUNT(*) AS Total_Orders
FROM fact_swiggy_orders
GROUP BY
	CASE
		WHEN PRICE_INR < 100 THEN 'Under 100'
		WHEN PRICE_INR BETWEEN 100 AND 199 THEN '100-199'
		WHEN PRICE_INR BETWEEN 200 AND 299 THEN '200-399'
		WHEN PRICE_INR BETWEEN 300 AND 499 THEN '300-499'
		ELSE '500+'
	END
ORDER BY Total_Orders DESC;

-- Rating Count Distribution
SELECT rating, count(*) AS Rating_Count
FROM fact_swiggy_orders
GROUP BY Rating
ORDER BY count(*) DESC;
