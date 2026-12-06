-- =====================================================
-- PROJECT: HOUSE SALES ANALYSIS
-- AUTHOR: Arabhi Kothamangalath Mana
-- TOOLS: MySQL, SQL, Tableau
-- =====================================================


-- =====================================================
-- 1. DATABASE SETUP AND DATA EXPLORATION
-- =====================================================

CREATE DATABASE IF NOT EXISTS house_sales;

USE house_sales;

-- Preview the dataset
SELECT *
FROM house_data
LIMIT 10;

-- Check column names and data types
DESCRIBE house_data;

-- Total number of records
SELECT COUNT(*) AS total_records
FROM house_data;

-- Total number of columns
SELECT COUNT(*) AS total_columns
FROM information_schema.columns
WHERE table_schema = 'house_sales'
AND table_name = 'house_data';


-- =====================================================
-- 2. DATA QUALITY CHECKS
-- =====================================================

-- Check repeated property IDs
-- Repeated IDs might represent separate sales

SELECT id, COUNT(*) AS record_count
FROM house_data
GROUP BY id
HAVING COUNT(*) > 1;


-- Check missing values

SELECT
    SUM(CASE WHEN id IS NULL THEN 1 ELSE 0 END) AS missing_id,
    SUM(CASE WHEN date IS NULL THEN 1 ELSE 0 END) AS missing_date,
    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS missing_price,
    SUM(CASE WHEN bedrooms IS NULL THEN 1 ELSE 0 END) AS missing_bedrooms,
    SUM(CASE WHEN bathrooms IS NULL THEN 1 ELSE 0 END) AS missing_bathrooms,
    SUM(CASE WHEN sqft_living IS NULL THEN 1 ELSE 0 END) AS missing_sqft,
    SUM(CASE WHEN zipcode IS NULL THEN 1 ELSE 0 END) AS missing_zipcode
FROM house_data;


-- Check invalid property values

SELECT *
FROM house_data
WHERE price <= 0
OR sqft_living <= 0
OR bedrooms < 0
OR bathrooms < 0;


-- Check unusual bedroom counts

SELECT *
FROM house_data
WHERE bedrooms > 10
OR bedrooms = 0;


-- Check price distribution

SELECT
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price,
    ROUND(AVG(price), 2) AS average_price
FROM house_data;


-- Check date format

SELECT DISTINCT date
FROM house_data
LIMIT 20;


-- =====================================================
-- 3. DATA CLEANING AND TRANSFORMATION
-- =====================================================

-- Create a reusable analytical view
-- Supports several common date formats

CREATE OR REPLACE VIEW house_data_clean AS

SELECT
    id,
    CASE
        WHEN CAST(date AS CHAR) REGEXP '^[0-9]{8}T'
        THEN STR_TO_DATE(LEFT(date, 8), '%Y%m%d')
        WHEN CAST(date AS CHAR) LIKE '%/%'
        THEN STR_TO_DATE(date, '%m/%d/%Y')
        ELSE STR_TO_DATE(LEFT(date, 10), '%Y-%m-%d')
    END AS sale_date,

    price,
    bedrooms,
    bathrooms,
    sqft_living,
    sqft_lot,
    floors,
    waterfront,
    view,
    `condition`,
    grade,
    sqft_above,
    sqft_basement,
    yr_built,
    yr_renovated,
    zipcode,
    lat,
    `long`,

    ROUND(price / NULLIF(sqft_living, 0), 2)
        AS price_per_sqft

FROM house_data

WHERE id IS NOT NULL
AND price > 0
AND sqft_living > 0
AND date IS NOT NULL;


-- Validate cleaned records

SELECT
    (SELECT COUNT(*) FROM house_data) AS original_records,
    (SELECT COUNT(*) FROM house_data_clean) AS cleaned_records;


-- Check unsuccessful date conversions

SELECT *
FROM house_data_clean
WHERE sale_date IS NULL;


-- Check date range

SELECT
    MIN(sale_date) AS earliest_sale,
    MAX(sale_date) AS latest_sale
FROM house_data_clean;


-- =====================================================
-- 4. KEY PERFORMANCE INDICATORS
-- =====================================================

-- Q1. What are the overall house sales metrics?

SELECT
    COUNT(*) AS total_sales,
    COUNT(DISTINCT id) AS unique_properties,
    ROUND(SUM(price), 2) AS total_sales_value,
    ROUND(AVG(price), 2) AS average_house_price,
    MIN(price) AS minimum_house_price,
    MAX(price) AS maximum_house_price,
    ROUND(AVG(price_per_sqft), 2) AS average_price_per_sqft
FROM house_data_clean;


-- Q2. What is the average property size?

SELECT
    ROUND(AVG(sqft_living), 2) AS average_living_area,
    ROUND(AVG(sqft_lot), 2) AS average_lot_area,
    ROUND(AVG(bedrooms), 2) AS average_bedrooms,
    ROUND(AVG(bathrooms), 2) AS average_bathrooms
FROM house_data_clean;


-- =====================================================
-- 5. SALES TREND ANALYSIS
-- =====================================================

-- Q3. What is the annual sales performance?

SELECT
    YEAR(sale_date) AS sales_year,
    COUNT(*) AS houses_sold,
    ROUND(SUM(price), 2) AS total_sales_value,
    ROUND(AVG(price), 2) AS average_price
FROM house_data_clean
WHERE sale_date IS NOT NULL
GROUP BY YEAR(sale_date)
ORDER BY sales_year;


-- Q4. What are the monthly sales trends?

SELECT
    DATE_FORMAT(sale_date, '%Y-%m') AS sales_month,
    COUNT(*) AS houses_sold,
    ROUND(SUM(price), 2) AS total_sales_value,
    ROUND(AVG(price), 2) AS average_price
FROM house_data_clean
WHERE sale_date IS NOT NULL
GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
ORDER BY sales_month;


-- Q5. What is the daily sales performance?

SELECT
    sale_date,
    COUNT(*) AS houses_sold,
    ROUND(AVG(price), 2) AS average_price
FROM house_data_clean
WHERE sale_date IS NOT NULL
GROUP BY sale_date
ORDER BY sale_date;


-- Q6. Which month recorded the highest sales value?

SELECT
    DATE_FORMAT(sale_date, '%Y-%m') AS sales_month,
    ROUND(SUM(price), 2) AS total_sales_value
FROM house_data_clean
WHERE sale_date IS NOT NULL
GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
ORDER BY total_sales_value DESC
LIMIT 1;


-- Q7. What is the quarterly sales performance?

SELECT
    YEAR(sale_date) AS sales_year,
    QUARTER(sale_date) AS sales_quarter,
    COUNT(*) AS houses_sold,
    ROUND(SUM(price), 2) AS total_sales_value,
    ROUND(AVG(price), 2) AS average_price
FROM house_data_clean
WHERE sale_date IS NOT NULL
GROUP BY YEAR(sale_date), QUARTER(sale_date)
ORDER BY sales_year, sales_quarter;


-- =====================================================
-- 6. PROPERTY CHARACTERISTICS ANALYSIS
-- =====================================================

-- Q8. How do prices vary by bedroom count?

SELECT
    bedrooms,
    COUNT(*) AS houses_sold,
    ROUND(AVG(price), 2) AS average_price
FROM house_data_clean
GROUP BY bedrooms
ORDER BY bedrooms;


-- Q9. How do prices vary by bathroom count?

SELECT
    bathrooms,
    COUNT(*) AS houses_sold,
    ROUND(AVG(price), 2) AS average_price
FROM house_data_clean
GROUP BY bathrooms
ORDER BY bathrooms;


-- Q10. How do prices vary by number of floors?

SELECT
    floors,
    COUNT(*) AS houses_sold,
    ROUND(AVG(price), 2) AS average_price
FROM house_data_clean
GROUP BY floors
ORDER BY floors;


-- Q11. How does property condition relate to price?

SELECT
    `condition`,
    COUNT(*) AS houses_sold,
    ROUND(AVG(price), 2) AS average_price
FROM house_data_clean
GROUP BY `condition`
ORDER BY `condition`;


-- Q12. How does construction grade relate to price?

SELECT
    grade,
    COUNT(*) AS houses_sold,
    ROUND(AVG(price), 2) AS average_price
FROM house_data_clean
GROUP BY grade
ORDER BY grade;


-- Q13. How do property views relate to price?

SELECT
    view,
    COUNT(*) AS houses_sold,
    ROUND(AVG(price), 2) AS average_price
FROM house_data_clean
GROUP BY view
ORDER BY view;


-- Q14. How do waterfront and non-waterfront prices compare?

SELECT
    CASE
        WHEN waterfront = 1 THEN 'Waterfront'
        WHEN waterfront = 0 THEN 'Non-Waterfront'
        ELSE 'Unknown'
    END AS waterfront_status,

    COUNT(*) AS houses_sold,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(AVG(price_per_sqft), 2) AS average_price_per_sqft

FROM house_data_clean
GROUP BY waterfront_status;


-- Q15. How do renovated and non-renovated houses compare?

SELECT
    CASE
        WHEN yr_renovated > 0 THEN 'Renovated'
        WHEN yr_renovated = 0 THEN 'Not Renovated'
        ELSE 'Unknown'
    END AS renovation_status,

    COUNT(*) AS houses_sold,
    ROUND(AVG(price), 2) AS average_price

FROM house_data_clean
GROUP BY renovation_status;


-- Q16. How does property age relate to selling price?

WITH property_age AS
(
    SELECT
        price,
        YEAR(sale_date) - yr_built AS house_age
    FROM house_data_clean
    WHERE sale_date IS NOT NULL
    AND yr_built > 0
    AND yr_built <= YEAR(sale_date)
)

SELECT
    CASE
        WHEN house_age <= 10 THEN '0-10 Years'
        WHEN house_age <= 25 THEN '11-25 Years'
        WHEN house_age <= 50 THEN '26-50 Years'
        ELSE 'Over 50 Years'
    END AS age_group,

    COUNT(*) AS houses_sold,
    ROUND(AVG(price), 2) AS average_price

FROM property_age
GROUP BY age_group
ORDER BY MIN(house_age);


-- =====================================================
-- 7. GEOGRAPHICAL ANALYSIS
-- =====================================================

-- Q17. Which ZIP codes have the highest average prices?
-- Minimum 10 sales to reduce small-sample comparisons

SELECT
    zipcode,
    COUNT(*) AS houses_sold,
    ROUND(AVG(price), 2) AS average_price
FROM house_data_clean
WHERE zipcode IS NOT NULL
GROUP BY zipcode
HAVING COUNT(*) >= 10
ORDER BY average_price DESC
LIMIT 10;


-- Q18. Which ZIP codes have the highest sales volume?

SELECT
    zipcode,
    COUNT(*) AS houses_sold,
    ROUND(SUM(price), 2) AS total_sales_value
FROM house_data_clean
WHERE zipcode IS NOT NULL
GROUP BY zipcode
ORDER BY houses_sold DESC
LIMIT 10;


-- Q19. Which ZIP codes have the highest price per square foot?

SELECT
    zipcode,
    COUNT(*) AS houses_sold,
    ROUND(AVG(price_per_sqft), 2) AS average_price_per_sqft
FROM house_data_clean
WHERE zipcode IS NOT NULL
GROUP BY zipcode
HAVING COUNT(*) >= 10
ORDER BY average_price_per_sqft DESC
LIMIT 10;


-- =====================================================
-- 8. PRICE AND PROPERTY SEGMENTATION
-- =====================================================

-- Q20. What is the distribution of house prices?

SELECT
    CASE
        WHEN price < 250000 THEN 'Under $250K'
        WHEN price < 500000 THEN '$250K-$500K'
        WHEN price < 750000 THEN '$500K-$750K'
        WHEN price < 1000000 THEN '$750K-$1M'
        ELSE '$1M and Above'
    END AS price_category,

    COUNT(*) AS houses_sold,
    ROUND(AVG(price), 2) AS average_price

FROM house_data_clean
GROUP BY price_category
ORDER BY MIN(price);


-- Q21. How do prices vary by property size?

SELECT
    CASE
        WHEN sqft_living < 1000 THEN 'Under 1,000 Sqft'
        WHEN sqft_living < 2000 THEN '1,000-1,999 Sqft'
        WHEN sqft_living < 3000 THEN '2,000-2,999 Sqft'
        ELSE '3,000+ Sqft'
    END AS size_category,

    COUNT(*) AS houses_sold,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(AVG(price_per_sqft), 2) AS average_price_per_sqft

FROM house_data_clean
GROUP BY size_category
ORDER BY MIN(sqft_living);


-- Q22. What is the relationship between view and condition?

SELECT
    view,
    `condition`,
    COUNT(*) AS houses_sold,
    ROUND(AVG(price), 2) AS average_price
FROM house_data_clean
GROUP BY view, `condition`
ORDER BY view, `condition`;


-- =====================================================
-- 9. ADVANCED SQL ANALYSIS
-- =====================================================

-- Q23. What is the month-over-month average price growth?

WITH monthly_sales AS
(
    SELECT
        CAST(DATE_FORMAT(sale_date, '%Y-%m-01') AS DATE)
            AS sales_month,
        AVG(price) AS average_price
    FROM house_data_clean
    WHERE sale_date IS NOT NULL
    GROUP BY DATE_FORMAT(sale_date, '%Y-%m-01')
),

previous_month AS
(
    SELECT
        sales_month,
        average_price,
        LAG(sales_month) OVER (
            ORDER BY sales_month
        ) AS previous_sales_month,
        LAG(average_price) OVER (
            ORDER BY sales_month
        ) AS previous_month_price
    FROM monthly_sales
)

SELECT
    sales_month,
    ROUND(average_price, 2) AS average_price,
    ROUND(previous_month_price, 2) AS previous_month_price,

    CASE
        WHEN TIMESTAMPDIFF(
            MONTH, previous_sales_month, sales_month
        ) = 1
        THEN ROUND(
            (average_price - previous_month_price)
            / NULLIF(previous_month_price, 0) * 100, 2
        )
    END AS mom_growth_pct

FROM previous_month
ORDER BY sales_month;


-- Q24. What is the cumulative monthly sales value?

WITH monthly_sales AS
(
    SELECT
        DATE_FORMAT(sale_date, '%Y-%m') AS sales_month,
        SUM(price) AS monthly_sales_value
    FROM house_data_clean
    WHERE sale_date IS NOT NULL
    GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
)

SELECT
    sales_month,
    ROUND(monthly_sales_value, 2) AS monthly_sales_value,

    ROUND(
        SUM(monthly_sales_value) OVER (
            ORDER BY sales_month
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ), 2
    ) AS cumulative_sales_value

FROM monthly_sales
ORDER BY sales_month;


-- Q25. What percentage of sales value comes from each ZIP code?

SELECT
    zipcode,
    ROUND(SUM(price), 2) AS total_sales_value,

    ROUND(
        SUM(price)
        / NULLIF(SUM(SUM(price)) OVER (), 0)
        * 100, 2
    ) AS sales_contribution_pct

FROM house_data_clean
GROUP BY zipcode
ORDER BY sales_contribution_pct DESC;


-- Q26. Rank ZIP codes by average house price

WITH zipcode_sales AS
(
    SELECT
        zipcode,
        COUNT(*) AS houses_sold,
        AVG(price) AS average_price
    FROM house_data_clean
    WHERE zipcode IS NOT NULL
    GROUP BY zipcode
    HAVING COUNT(*) >= 10
)

SELECT
    zipcode,
    houses_sold,
    ROUND(average_price, 2) AS average_price,

    DENSE_RANK() OVER (
        ORDER BY average_price DESC
    ) AS price_rank

FROM zipcode_sales
ORDER BY price_rank;


-- Q27. Identify the three highest-priced sales in each ZIP code
-- Includes ties

WITH ranked_houses AS
(
    SELECT
        id,
        sale_date,
        zipcode,
        price,
        bedrooms,
        sqft_living,

        DENSE_RANK() OVER (
            PARTITION BY zipcode
            ORDER BY price DESC
        ) AS price_rank

    FROM house_data_clean
    WHERE zipcode IS NOT NULL
)

SELECT *
FROM ranked_houses
WHERE price_rank <= 3
ORDER BY zipcode, price_rank;


-- Q28. What is the three-month moving average house price?

WITH monthly_sales AS
(
    SELECT
        DATE_FORMAT(sale_date, '%Y-%m') AS sales_month,
        AVG(price) AS average_price
    FROM house_data_clean
    WHERE sale_date IS NOT NULL
    GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
)

SELECT
    sales_month,
    ROUND(average_price, 2) AS average_price,

    ROUND(
        AVG(average_price) OVER (
            ORDER BY sales_month
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ), 2
    ) AS moving_average_3_months

FROM monthly_sales
ORDER BY sales_month;


-- Q29. Compare each house price with its ZIP code average

WITH price_comparison AS
(
    SELECT
        id,
        zipcode,
        price,
        AVG(price) OVER (
            PARTITION BY zipcode
        ) AS zipcode_average_price

    FROM house_data_clean
    WHERE zipcode IS NOT NULL
)

SELECT
    id,
    zipcode,
    price,
    ROUND(zipcode_average_price, 2) AS zipcode_average_price,

    ROUND(price - zipcode_average_price, 2)
        AS price_difference,

    CASE
        WHEN price > zipcode_average_price THEN 'Above Average'
        WHEN price < zipcode_average_price THEN 'Below Average'
        ELSE 'Average'
    END AS price_status

FROM price_comparison
ORDER BY zipcode, price DESC;


-- Q30. What is the median house price?

WITH ranked_prices AS
(
    SELECT
        price,
        ROW_NUMBER() OVER (ORDER BY price) AS row_num,
        COUNT(*) OVER () AS total_rows
    FROM house_data_clean
)

SELECT
    ROUND(AVG(price), 2) AS median_house_price
FROM ranked_prices
WHERE row_num IN (
    FLOOR((total_rows + 1) / 2),
    FLOOR((total_rows + 2) / 2)
);


-- =====================================================
-- END OF PROJECT
-- =====================================================
