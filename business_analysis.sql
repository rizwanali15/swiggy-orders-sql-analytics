-- ============================================================================
-- 04_business_analysis
-- Purpose: Executive KPIs, Time-Series Trends, Geographical Insights,
--          Restaurant/Category/Dish Performance, and Spend/Rating Buckets.
-- ============================================================================

-- ============================================================================
-- SECTION 1: CORE BUSINESS KPIs
-- ============================================================================

-- Total Orders
SELECT COUNT(*) AS Total_Orders
FROM fact_swiggy_orders;

-- Total Revenue (INR Million)
SELECT 
    FORMAT(SUM(CONVERT(FLOAT, Price_INR)) / 1000000, 'N2') + ' INR Million' AS Total_Revenue
FROM fact_swiggy_orders;

-- Average Dish Price (INR)
SELECT 
    FORMAT(AVG(CONVERT(FLOAT, Price_INR)), 'N2') + ' INR' AS Avg_Dish_Price
FROM fact_swiggy_orders;

-- Average Customer Rating
SELECT 
    ROUND(AVG(Rating), 2) AS Avg_Rating
FROM fact_swiggy_orders;


-- ============================================================================
-- SECTION 2: TIME-BASED ANALYTICS
-- ============================================================================

-- Monthly Order Trends
SELECT 
    d.Year,
    d.Month,
    d.Month_Name,
    COUNT(*) AS Total_Orders
FROM fact_swiggy_orders f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY d.Year, d.Month, d.Month_Name
ORDER BY d.Year, d.Month;

-- Monthly Revenue Trends (INR Million)
SELECT 
    d.Year,
    d.Month,
    d.Month_Name,
    FORMAT(SUM(CONVERT(FLOAT, f.Price_INR)) / 1000000, 'N2') + ' INR Million' AS Total_Revenue
FROM fact_swiggy_orders f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY d.Year, d.Month, d.Month_Name
ORDER BY d.Year, d.Month;

-- Quarterly Order Trends
SELECT 
    d.Year,
    d.Quarter,
    COUNT(*) AS Total_Orders
FROM fact_swiggy_orders f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY d.Year, d.Quarter
ORDER BY d.Year, d.Quarter;

-- Yearly Order Trends
SELECT 
    d.Year,
    COUNT(*) AS Total_Orders
FROM fact_swiggy_orders f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY d.Year
ORDER BY d.Year;

-- Orders by Day of Week (Monday to Sunday)
SELECT 
    DATENAME(WEEKDAY, d.Full_Date) AS Day_Name,
    COUNT(*) AS Total_Orders
FROM fact_swiggy_orders f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY DATENAME(WEEKDAY, d.Full_Date), DATEPART(WEEKDAY, d.Full_Date)
ORDER BY DATEPART(WEEKDAY, d.Full_Date);


-- ============================================================================
-- SECTION 3: LOCATION & GEOGRAPHICAL PERFORMANCE
-- ============================================================================

-- Top 10 Cities by Order Volume
SELECT TOP 10
    l.City,
    COUNT(*) AS Total_Orders
FROM fact_swiggy_orders f
JOIN dim_location l ON l.location_id = f.location_id
GROUP BY l.City
ORDER BY COUNT(*) DESC;

-- Top 10 Cities by Revenue
SELECT TOP 10
    l.City,
    SUM(f.Price_INR) AS Total_Revenue_INR
FROM fact_swiggy_orders f
JOIN dim_location l ON l.location_id = f.location_id
GROUP BY l.City
ORDER BY SUM(f.Price_INR) DESC;

-- Revenue Contribution by State
SELECT 
    l.State,
    SUM(f.Price_INR) AS Total_Revenue_INR
FROM fact_swiggy_orders f
JOIN dim_location l ON l.location_id = f.location_id
GROUP BY l.State
ORDER BY SUM(f.Price_INR) DESC;


-- ============================================================================
-- SECTION 4: RESTAURANT, CATEGORY & DISH ANALYTICS
-- ============================================================================

-- Top 10 Restaurants by Orders
SELECT TOP 10
    r.Restaurant_Name,
    COUNT(*) AS Total_Orders
FROM fact_swiggy_orders f
JOIN dim_restaurant r ON r.restaurant_id = f.restaurant_id
GROUP BY r.Restaurant_Name
ORDER BY COUNT(*) DESC;

-- Top 10 Restaurants by Revenue
SELECT TOP 10
    r.Restaurant_Name,
    SUM(f.Price_INR) AS Total_Revenue_INR
FROM fact_swiggy_orders f
JOIN dim_restaurant r ON r.restaurant_id = f.restaurant_id
GROUP BY r.Restaurant_Name
ORDER BY SUM(f.Price_INR) DESC;

-- Top Categories by Order Volume
SELECT 
    c.Category,
    COUNT(*) AS Total_Orders
FROM fact_swiggy_orders f
JOIN dim_category c ON f.category_id = c.category_id
GROUP BY c.Category
ORDER BY Total_Orders DESC;

-- Most Ordered Dishes
SELECT TOP 20
    d.Dish_Name,
    COUNT(*) AS Order_Count
FROM fact_swiggy_orders f
JOIN dim_dish d ON f.dish_id = d.dish_id
GROUP BY d.Dish_Name
ORDER BY Order_Count DESC;

-- Cuisine Performance (Orders + Average Rating)
SELECT 
    c.Category,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(CONVERT(FLOAT, f.Rating)), 2) AS Avg_Rating
FROM fact_swiggy_orders f
JOIN dim_category c ON f.category_id = c.category_id
GROUP BY c.Category
ORDER BY Total_Orders DESC;


-- ============================================================================
-- SECTION 5: CUSTOMER SPEND & RATING SEGMENTATION
-- ============================================================================

-- Total Orders by Price Range
SELECT
    CASE 
        WHEN CONVERT(FLOAT, Price_INR) < 100 THEN 'Under 100'
        WHEN CONVERT(FLOAT, Price_INR) BETWEEN 100 AND 199 THEN '100 - 199'
        WHEN CONVERT(FLOAT, Price_INR) BETWEEN 200 AND 299 THEN '200 - 299'
        WHEN CONVERT(FLOAT, Price_INR) BETWEEN 300 AND 499 THEN '300 - 499'
        ELSE '500+'
    END AS Price_Range,
    COUNT(*) AS Total_Orders
FROM fact_swiggy_orders
GROUP BY 
    CASE 
        WHEN CONVERT(FLOAT, Price_INR) < 100 THEN 'Under 100'
        WHEN CONVERT(FLOAT, Price_INR) BETWEEN 100 AND 199 THEN '100 - 199'
        WHEN CONVERT(FLOAT, Price_INR) BETWEEN 200 AND 299 THEN '200 - 299'
        WHEN CONVERT(FLOAT, Price_INR) BETWEEN 300 AND 499 THEN '300 - 499'
        ELSE '500+'
    END
ORDER BY Total_Orders DESC;

-- Rating Count Distribution (1 - 5 Stars)
SELECT 
    Rating,
    COUNT(*) AS Rating_Count
FROM fact_swiggy_orders
GROUP BY Rating
ORDER BY Rating DESC;