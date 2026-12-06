# House Sales Analysis | SQL & Tableau

## Project Overview

This data analytics project explores residential property sales, housing price trends, geographical performance, and property characteristics using MySQL and Tableau.

The project combines data exploration, data quality assessment, exploratory data analysis, advanced SQL techniques, and interactive dashboard development to support real estate market analysis.

## Business Objectives

- Analyze residential property sales performance.
- Identify housing price trends over time.
- Evaluate property prices across ZIP codes.
- Explore relationships between property characteristics and selling prices.
- Compare waterfront and non-waterfront properties.
- Analyze property size and price per square foot.
- Identify high-value real estate markets.

## Tools & Technologies

- MySQL
- SQL
- Tableau
- Tableau Public
- Microsoft Excel
- CSV

## Project Workflow

### 1. Data Extraction and Import

- Export the housing dataset from Tableau.
- Create a MySQL database.
- Import the CSV dataset.
- Review column names and data types.
- Validate the imported records.

### 2. Data Quality Assessment

- Identify repeated property IDs.
- Check for missing values.
- Investigate invalid property prices.
- Identify unusual property characteristics.
- Examine price distributions.
- Review date formats.

### 3. Data Cleaning and Transformation

- Standardize column names.
- Convert dates into MySQL date format.
- Apply data quality filters.
- Calculate price per square foot.
- Develop a reusable analytical SQL view.

### 4. Exploratory Data Analysis

The analysis is designed to explore:

- Total property sales
- Total property sales value
- Average and median house prices
- Average price per square foot
- Monthly and quarterly sales trends
- Bedroom and bathroom preferences
- Property condition and construction grade
- Waterfront property prices
- Property age and selling prices
- ZIP code performance
- Property price segmentation
- Property size segmentation

### 5. Advanced SQL Analysis

- Month-over-month price growth
- Cumulative monthly sales value
- Geographic sales contribution
- ZIP code rankings
- Highest-priced properties by ZIP code
- Three-month moving averages
- Property price comparisons
- Median house price calculations

### 6. Tableau Dashboard

The interactive Tableau dashboard provides a visual overview of housing sales and property price patterns.

The dashboard supports exploration of sales trends, geographical distributions, and property characteristics.

## SQL Skills Demonstrated

| SQL Concept | Business Application |
| --- | --- |
| SELECT and WHERE | Data exploration and filtering |
| GROUP BY | Property segmentation |
| HAVING | Duplicate detection |
| SUM, AVG, COUNT | KPI calculations |
| MIN and MAX | Price distribution |
| CASE WHEN | Property classification |
| STR_TO_DATE | Date transformation |
| CREATE VIEW | Reusable analytical dataset |
| CTEs | Structured data analysis |
| LAG | Month-over-month growth |
| DENSE_RANK | Geographic price rankings |
| ROW_NUMBER | Median price calculation |
| PARTITION BY | Geographic comparisons |
| Window Functions | Moving averages and cumulative sales |
| NULLIF | Division-by-zero prevention |

## Technical Skills

- Data Extraction
- Data Validation
- Data Cleaning
- Exploratory Data Analysis
- Statistical Analysis
- Time-Series Analysis
- Geographical Analysis
- KPI Development
- Advanced SQL
- Business Intelligence
- Data Visualization
- Dashboard Development

## Repository Contents

| File | Description |
| --- | --- |
| house_sales_analysis.sql | SQL queries for data quality assessment, exploratory analysis, and advanced analytics |
| HouseData.csv | Housing sales dataset |
| _HOUSE SALES DASHBOARD.twbx | Packaged Tableau dashboard |
| README.md | Project documentation |

## Business Applications

This project supports:

- Real estate market analysis
- Property valuation research
- Housing price trend analysis
- Geographic market comparisons
- Property demand assessment
- Real estate investment research
- Data-driven business reporting

## How to Reproduce the Analysis

1. Download the housing dataset.
2. Create the house_sales database in MySQL.
3. Import the dataset into a table named house_data.
4. Verify column names and data types.
5. Open house_sales_analysis.sql in MySQL Workbench.
6. Adjust column references to match the imported dataset.
7. Execute and validate the SQL queries.
8. Open the Tableau workbook to explore the dashboard.

Advanced SQL queries require MySQL 8.0 or later.

## Data Quality and Limitations

- The SQL script requires column mapping and execution validation.
- Repeated property IDs might represent separate sales transactions.
- Property characteristics and selling prices show associations rather than causation.
- Price comparisons should account for location, property size, and sample size.
- Dataset redistribution permissions should be verified before public sharing.

## Author

Arabhi Kothamangalath Mana

Data Analytics | Business Intelligence | SQL | Tableau

[GitHub Profile](https://github.com/Aarabhi-K) | [Tableau Portfolio](https://public.tableau.com/app/profile/arabhi.kothamangalath.mana)
