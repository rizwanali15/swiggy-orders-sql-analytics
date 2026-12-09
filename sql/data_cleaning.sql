-- ============================================================================
-- 01_data_cleaning
-- Purpose: Inspect raw staging table (swiggy_data) for NULLs, blanks, and
--          remove duplicate records before loading into the Star Schema.
-- ============================================================================

SELECT * FROM swiggy_data;

-- 1. Check for NULL values across all columns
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

-- 2. Check for Blank or Empty Strings in text columns
SELECT *
FROM swiggy_data
WHERE State = ''
   OR City = ''
   OR Restaurant_Name = ''
   OR Location = ''
   OR Category = ''
   OR Dish_Name = '';

-- 3. Identify Duplicate Records
SELECT 
    State, City, Order_Date, Restaurant_Name, Location, 
    Category, Dish_Name, Price_INR, Rating, Rating_Count, 
    COUNT(*) AS duplicate_count
FROM swiggy_data
GROUP BY 
    State, City, Order_Date, Restaurant_Name, Location, 
    Category, Dish_Name, Price_INR, Rating, Rating_Count
HAVING COUNT(*) > 1;

-- 4. Remove Duplicate Records using CTE & ROW_NUMBER()
WITH CTE AS (
    SELECT *, 
           ROW_NUMBER() OVER (
               PARTITION BY State, City, Order_Date, Restaurant_Name, Location, 
                            Category, Dish_Name, Price_INR, Rating, Rating_Count
               ORDER BY Order_Date, Restaurant_Name, Dish_Name
           ) AS rn
    FROM swiggy_data
)
DELETE FROM CTE WHERE rn > 1;