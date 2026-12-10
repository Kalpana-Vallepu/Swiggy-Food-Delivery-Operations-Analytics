CREATE DATABASE IF NOT EXISTS swiggy_analytics_project;
USE swiggy_analytics_project;

SELECT COUNT(*) AS imported_rows
FROM swiggy_analytics_project.swiggy_menu_cleaned;

SHOW CREATE TABLE swiggy_analytics_project.swiggy_menu_cleaned;

DESCRIBE swiggy_analytics_project.swiggy_menu_cleaned;

show tables;
SELECT USER();


SELECT COUNT(*) AS total_menu_listings
FROM swiggy_analytics_project.menu_listings;

-- Swiggy Food Delivery & Operations Analytics
-- Open this file in MySQL Workbench. Highlight one query and click the first lightning bolt.
-- Start with A1 and A2 to check your imported tables.
-- menu_listings contains the cleaned menu CSV.
-- simulated_orders contains synthetic order and delivery data for 2015 through 2025.
-- Questions 7 to 13 describe the simulation.


-- A1. Did all cleaned menu rows import?
-- Result: 191,100 rows.
SELECT COUNT(*) AS total_menu_listings FROM menu_listings;

-- A2. Did all simulated orders import, with one row per order?
-- Result: 30,000 rows and 30,000 distinct order IDs. First and last date pending MySQL verification.
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT `Order ID`) AS unique_orders,
       MIN(`Order Date`) AS first_order_date, MAX(`Order Date`) AS last_order_date
FROM simulated_orders;

-- A3. Are any listed prices or ratings invalid?
-- Result: 0 invalid prices and 0 ratings outside 0 to 5.
SELECT COUNT(CASE WHEN `Price (INR)` IS NULL OR `Price (INR)` <= 0 THEN 1 END) AS invalid_prices,
       COUNT(CASE WHEN Rating IS NULL OR Rating NOT BETWEEN 0 AND 5 THEN 1 END) AS invalid_ratings
FROM menu_listings;

-- A4. Are any simulated order rows inconsistent?
-- Result: Expected 0 invalid rows. Pending MySQL verification.
SELECT COUNT(*) AS invalid_order_rows
FROM simulated_orders
WHERE `Order ID` IS NULL
   OR `Order Date` IS NULL
   OR `Order Date` < '2015-01-01' OR `Order Date` >= '2026-01-01'
   OR Quantity IS NULL OR Quantity NOT BETWEEN 1 AND 3
   OR Status IS NULL OR Status NOT IN ('Delivered', 'Cancelled')
   OR `Delivered Sales (INR)` IS NULL
   OR (Status = 'Delivered' AND (`Delivery Minutes` IS NULL OR `Delivery Minutes` NOT BETWEEN 20 AND 60))
   OR (Status = 'Cancelled' AND (`Delivery Minutes` IS NOT NULL OR `Delivered Sales (INR)` <> 0));

-- 1. Which five cities have the most menu listings?
-- Result: Verified in MySQL: Bengaluru 18,332; Mumbai 10,464; Hyderabad 10,230; New Delhi 10,162; Chennai 10,024.
SELECT City, COUNT(*) AS menu_count
FROM menu_listings
GROUP BY City
ORDER BY menu_count DESC, City
LIMIT 5;

-- 2. Which five restaurant names have the most menu listings?
-- Result: Python benchmark: McDonald's 12,833; KFC 12,203; Burger King 6,576; Pizza Hut 6,353; Domino's Pizza 5,326.
SELECT `Restaurant Name`, COUNT(*) AS menu_count
FROM menu_listings
GROUP BY `Restaurant Name`
ORDER BY menu_count DESC, `Restaurant Name`
LIMIT 5;

-- 3. Which five menu categories appear most often?
-- Result: Pending MySQL verification.
SELECT Category, COUNT(*) AS menu_count
FROM menu_listings
GROUP BY Category
ORDER BY menu_count DESC, Category
LIMIT 5;

-- 4. What are the lowest and highest listed prices?
-- Result: Python benchmark: INR 0.95 and INR 8,000.00.
SELECT ROUND(MIN(`Price (INR)`), 2) AS lowest_price_inr,
       ROUND(MAX(`Price (INR)`), 2) AS highest_price_inr
FROM menu_listings;

-- 5. How many menu listings have eligible ratings, and what is their average?
-- Result: Python benchmark: 114,295 eligible listings and an average rating of 4.31 out of 5.
SELECT COUNT(*) AS rated_listings, ROUND(AVG(Rating), 2) AS average_rating
FROM menu_listings
WHERE Rating > 0 AND `Rating Count` > 0;

-- 6. How do prices and eligible ratings compare across cities?
-- Result: Pending MySQL verification. Each eligible listing has equal weight in the rating average.
SELECT City, COUNT(*) AS menu_count,
       ROUND(AVG(`Price (INR)`), 2) AS average_listed_price_inr,
       ROUND(AVG(CASE WHEN Rating > 0 AND `Rating Count` > 0 THEN Rating END), 2) AS average_rating
FROM menu_listings
GROUP BY City
ORDER BY menu_count DESC, City;

-- 7. How many simulated orders were placed each year?
-- Result: Expected 11 years (2015 through 2025) totaling 30,000. Exact yearly counts pending.
SELECT YEAR(`Order Date`) AS order_year, COUNT(*) AS simulated_order_count
FROM simulated_orders
GROUP BY YEAR(`Order Date`)
ORDER BY order_year;

-- 8. How many simulated orders were placed each month?
-- Result: Exact monthly counts pending MySQL verification. Use this output for a monthly line chart.
SELECT DATE_FORMAT(`Order Date`, '%Y-%m') AS order_month, COUNT(*) AS simulated_order_count
FROM simulated_orders
GROUP BY DATE_FORMAT(`Order Date`, '%Y-%m')
ORDER BY order_month;

-- 9. How many simulated orders were delivered or cancelled?
-- Result: Status totals and cancellation rate pending MySQL verification.
SELECT COUNT(CASE WHEN Status = 'Delivered' THEN 1 END) AS delivered_orders,
       COUNT(CASE WHEN Status = 'Cancelled' THEN 1 END) AS cancelled_orders,
       ROUND(100.0 * COUNT(CASE WHEN Status = 'Cancelled' THEN 1 END) / NULLIF(COUNT(*), 0), 2) AS cancellation_rate_pct
FROM simulated_orders;

-- 10. What were the simulated delivered sales and average delivery time?
-- Result: Notebook benchmark: INR 14,500,779.80 and 40.06 minutes. Pending MySQL verification.
SELECT ROUND(SUM(`Delivered Sales (INR)`), 2) AS delivered_sales_inr,
       ROUND(AVG(`Delivery Minutes`), 2) AS average_delivery_minutes
FROM simulated_orders
WHERE Status = 'Delivered';

-- 11. Which five dish names generated the highest simulated delivered sales?
-- Result: Notebook benchmark: Chicken Supreme Thin n Crispy led with INR 30,368.00.
SELECT `Dish Name`, ROUND(SUM(`Delivered Sales (INR)`), 2) AS delivered_sales_inr
FROM simulated_orders
WHERE Status = 'Delivered'
GROUP BY `Dish Name`
ORDER BY delivered_sales_inr DESC, `Dish Name`
LIMIT 5;

-- 12. How did simulated delivered sales change by year?
-- Result: Yearly sales pending MySQL verification. Their sum should match total delivered sales.
SELECT YEAR(`Order Date`) AS order_year,
       ROUND(SUM(`Delivered Sales (INR)`), 2) AS delivered_sales_inr
FROM simulated_orders
GROUP BY YEAR(`Order Date`)
ORDER BY order_year;

-- 13. How do simulated orders, cancellations and delivery times compare by city?
-- Result: City results pending MySQL verification.
SELECT City, COUNT(*) AS simulated_order_count,
       ROUND(100.0 * COUNT(CASE WHEN Status = 'Cancelled' THEN 1 END) / COUNT(*), 2) AS cancellation_rate_pct,
       ROUND(AVG(CASE WHEN Status = 'Delivered' THEN `Delivery Minutes` END), 2) AS average_delivery_minutes,
       ROUND(SUM(`Delivered Sales (INR)`), 2) AS delivered_sales_inr
FROM simulated_orders
GROUP BY City
ORDER BY simulated_order_count DESC, City; 

-- 14.What were the total sales from simulated delivered orders?
SELECT ROUND(SUM(`Delivered Sales (INR)`), 2) AS total_sales_inr
FROM swiggy_analytics_project.simulated_orders
WHERE Status = 'Delivered';

-- 15.How many simulated orders were cancelled?
SELECT COUNT(*) AS cancelled_orders
FROM swiggy_analytics_project.simulated_orders
WHERE Status = 'Cancelled';

-- 16.What was the average delivery time for simulated delivered orders?
SELECT ROUND(AVG(`Delivery Minutes`), 2) AS average_delivery_minutes
FROM swiggy_analytics_project.simulated_orders
WHERE Status = 'Delivered';

-- 17.What were the lowest and highest listed menu prices?
SELECT MIN(`Price (INR)`) AS lowest_price,
       MAX(`Price (INR)`) AS highest_price
FROM swiggy_analytics_project.menu_listings;



-- Excel results check

-- Q1. How many simulated orders are in the dataset?
/*
SELECT COUNT(*) AS total_simulated_orders
FROM swiggy_analytics_project.swiggy_synthetic_orders;

SELECT COUNT(*) AS total_simulated_orders
FROM swiggy_synthetic_orders;
*/

SELECT COUNT(*) AS total_simulated_orders
FROM swiggy_analytics_project.simulated_orders;

-- Q2. What is the total simulated delivered sales amount?
SELECT ROUND(SUM(`Delivered Sales (INR)`), 2) AS total_delivered_sales_inr
FROM swiggy_analytics_project.simulated_orders
WHERE Status = 'Delivered';

-- another type for .80
SELECT CAST(SUM(`Delivered Sales (INR)`) AS DECIMAL(15, 2))
    AS total_delivered_sales_inr
FROM swiggy_analytics_project.simulated_orders
WHERE Status = 'Delivered';

-- Data check: How many entries have a dish name in swiggy_menu_cleaned? 
SELECT COUNT(`Dish Name`) AS total_menu_listings
FROM swiggy_analytics_project.swiggy_menu_cleaned;

-- Q3. How many menu listings are in the menu_listings table?
SELECT COUNT(`Dish Name`) AS total_menu_listings
FROM swiggy_analytics_project.menu_listings;

-- Q4. Which five cities have the most menu listings?
SELECT City, COUNT(`Dish Name`) AS menu_listings
FROM swiggy_analytics_project.menu_listings
WHERE City IS NOT NULL AND TRIM(City) <> ''
GROUP BY City
ORDER BY menu_listings DESC, City ASC
LIMIT 5;

-- Q5. Which five categories have the most menu listings?
SELECT Category, COUNT(`Dish Name`) AS menu_listings
FROM swiggy_analytics_project.menu_listings
WHERE Category IS NOT NULL AND TRIM(Category) <> ''
GROUP BY Category
ORDER BY menu_listings DESC, Category ASC
LIMIT 5;

-- Q6. How many simulated orders were placed each year from 2015 to 2025?
SELECT YEAR(`Order Date`) AS order_year,
       COUNT(`Order ID`) AS simulated_orders
FROM swiggy_analytics_project.simulated_orders
WHERE `Order Date` >= '2015-01-01'
  AND `Order Date` < '2026-01-01'
GROUP BY YEAR(`Order Date`)
ORDER BY order_year;

-- Q7. What were the simulated delivered sales for each year from 2015 to 2025?
SELECT YEAR(`Order Date`) AS order_year,
       CAST(SUM(`Delivered Sales (INR)`) AS DECIMAL(15, 2)) AS delivered_sales
FROM swiggy_analytics_project.simulated_orders
WHERE Status = 'Delivered'
  AND YEAR(`Order Date`) BETWEEN 2015 AND 2025
GROUP BY order_year
ORDER BY order_year;