# Swiggy Orders Data Warehousing & Business Analytics (SQL Server)

An end-to-end **Data Warehousing and Business Intelligence** project built using **Microsoft SQL Server (T-SQL)**. This project cleans raw Swiggy food delivery order records, models them into a **Star Schema** data warehouse, and answers key business questions across revenue, customer ratings, location performance, restaurant rankings, and menu categories.

---

## Project Objectives

- **Data Cleaning & Deduplication:** Inspect and handle `NULL` values, empty strings, and duplicate order records from raw staging data (`swiggy_data`).
- **Dimensional Modeling (Star Schema):** Build five dimension tables (`dim_date`, `dim_location`, `dim_restaurant`, `dim_category`, `dim_dish`) connected to a central fact table (`fact_swiggy_orders`).
- **Business & KPI Analytics:** Query total orders, revenue, dish prices, ratings, time trends, top cities/states, top restaurants, popular dishes, and price/rating buckets.

---

## Star Schema Architecture

```text
                    +------------------+
                    |     dim_date     |
                    +------------------+
                    | date_id (PK)     |
                    | Full_Date        |
                    | Year             |
                    | Month            |
                    | Month_Name       |
                    | Quarter          |
                    | Day              |
                    | Week             |
                    +--------+---------+
                             |
+------------------+         |         +------------------+
|  dim_location    |         |         |  dim_restaurant  |
+------------------+         |         +------------------+
| location_id (PK) |----+    |    +----| restaurant_id(PK)|
| State            |    |    |    |    | Restaurant_Name  |
| City             |    v    v    v    +------------------+
| Location         |  +-------------------+
+------------------+  | fact_swiggy_orders|
                      +-------------------+
+------------------+  | order_id (PK)     |  +------------------+
|   dim_category   |  | date_id (FK)      |  |     dim_dish     |
+------------------+  | Price_INR         |  +------------------+
| category_id (PK) |->| Rating            |<-| dish_id (FK)     |
| Category         |  | Rating_Count      |  | Dish_Name        |
+------------------+  | location_id (FK)  |  +------------------+
                      | restaurant_id(FK) |
                      | category_id (FK)  |
                      +-------------------+
```

## Repository Structure

swiggy-orders-sql-analytics/
│
├── README.md
├── .gitignore
│
├── sql/
│   ├── 01_data_cleaning.sql
│   ├── 02_star_schema_ddl.sql
│   ├── 03_etl_load.sql
│   └── 04_business_analysis.sql
│
├── data/
│   └── Swiggy_Data.csv
│
└── dashboard/
    └── Swiggy_Sales_Report.pbix     # Power BI report file


## Key Business Metrics & Queries

* ... Core KPIs: Total orders, total revenue (INR Million), average dish price (INR), and average customer rating.

* ... Time Trends: Monthly order and revenue trends, quarterly order volume, yearly trends, and orders by day of week.

* ... Geography: Top 10 cities by order volume and revenue, plus revenue breakdown by state.

* ... Restaurants, Categories & Dishes: Top 10 restaurants by orders and revenue, top categories, most ordered dishes, and category order + rating performance.

* ... Customer Segmentation: Order counts across price ranges (Under 100, 100 - 199, 200 - 299, 300 - 499, 500+) and star rating distribution.
