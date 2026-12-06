# Real Estate Market Analysis | SQL & Tableau

## Project Overview

This data analytics project explores residential property sales in King County, Washington, using SQL and Tableau to analyze housing prices, sales trends, geographical performance, and property characteristics.

The project combines data exploration, data quality assessment, data transformation, advanced SQL techniques, and interactive dashboard development to support real estate market analysis and business decision-making.

## Interactive Tableau Dashboard

[View Interactive Dashboard on Tableau Public](https://public.tableau.com/app/profile/arabhi.kothamangalath.mana/viz/RealEstateDashboard_17119245910380/Dashboard1)

## Business Objectives

- Analyze residential property sales performance.
- Identify housing price trends over time.
- Evaluate real estate market performance across ZIP codes.
- Understand relationships between property characteristics and selling prices.
- Compare waterfront and non-waterfront properties.
- Analyze property size and price per square foot.
- Identify high-value geographical markets.

## Tools & Technologies

- SQL
- MySQL
- Tableau
- Tableau Public
- Microsoft Excel
- CSV

## Project Workflow

### 1. Data Extraction and Import

- Export the housing dataset from Tableau.
- Create a MySQL database.
- Import the CSV dataset.
- Examine column names and data types.
- Review imported records.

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

The SQL analysis is designed to answer business questions across the following areas:

**Key Performance Indicators**

- Total property sales
- Total property sales value
- Average house price
- Median house price
- Average price per square foot
- Average property size

**Sales Trend Analysis**

- Annual sales performance
- Monthly sales trends
- Daily sales performance
- Quarterly sales performance
- Highest-performing sales periods

**Property Characteristics**

- Bedroom and bathroom analysis
- Property size analysis
- Property condition and construction grade
- Waterfront property comparisons
- Property age and selling prices

**Geographical Analysis**

- Average house prices by ZIP code
- Sales volume by ZIP code
- Price per square foot by ZIP code
- High-value real estate markets

**Property Segmentation**

- Housing price categories
- Property size categories
- Property condition and view analysis

### 5. Advanced SQL Analysis

- Month-over-month price growth
- Cumulative monthly sales value
- Geographical sales contribution
- ZIP code price rankings
- Highest-priced properties within each ZIP code
- Three-month moving averages
- Property price comparisons against regional averages
- Median house price calculations

### 6. Tableau Dashboard Development

Developed an interactive Tableau dashboard to visualize housing market trends and explore relationships between property characteristics, location, and selling prices.

The dashboard supports:

- Housing price trend analysis
- Geographical market exploration
- Property characteristics analysis
- Interactive data filtering
- Visual comparison of housing market segments

[Explore the Interactive Tableau Dashboard](https://public.tableau.com/app/profile/arabhi.kothamangalath.mana/viz/RealEstateDashboard_17119245910380/Dashboard1)

## SQL Skills Demonstrated

| SQL Concept | Business Application |
| --- | --- |
| SELECT and WHERE | Data exploration and filtering |
| GROUP BY | Property segmentation |
| HAVING | Repeated record identification |
| SUM, AVG, COUNT | KPI calculations |
| MIN and MAX | Price distribution analysis |
| CASE WHEN | Property classification |
| STR_TO_DATE | Date transformation |
| CREATE VIEW | Reusable analytical dataset |
| CTEs | Structured analytical queries |
| LAG | Month-over-month growth |
| DENSE_RANK | Geographical price rankings |
| ROW_NUMBER | Median price calculation |
| PARTITION BY | Regional price comparisons |
| Window Functions | Moving averages and cumulative sales |
| NULLIF | Division-by-zero prevention |

## Technical Skills Demonstrated

- Data Extraction
- Data Validation
- Data Cleaning and Transformation
- Exploratory Data Analysis
- Statistical Analysis
- Time-Series Analysis
- Geographical Analysis
- KPI Development
- Advanced SQL
- Business Intelligence
- Data Visualization
- Interactive Dashboard Development

## Repository Structure

| File | Description |
| --- | --- |
| [HouseData.csv](HouseData.csv) | Residential property sales dataset |
| [house_sales_analysis.sql](house_sales_analysis.sql) | SQL queries for data exploration, quality assessment, transformation, and advanced analytics |
| [_HOUSE SALES DASHBOARD.twbx](_HOUSE%20SALES%20DASHBOARD.twbx) | Packaged interactive Tableau dashboard |
| [README.md](README.md) | Project documentation |

## Business Applications

This project supports:

- Real estate market research
- Housing price trend analysis
- Property valuation research
- Geographical market comparisons
- Property demand assessment
- Real estate investment research
- Business performance reporting
- Data-driven decision-making

## How to Reproduce the Analysis

1. Download HouseData.csv.
2. Create a database named house_sales in MySQL.
3. Import the CSV into a table named house_data.
4. Verify the column names and data types.
5. Open house_sales_analysis.sql in MySQL Workbench.
6. Adjust column references to match the imported dataset.
7. Execute and validate the SQL queries section by section.
8. Open the packaged Tableau workbook or access the published Tableau Public dashboard.

Advanced SQL queries require MySQL 8.0 or later.

## Data Quality and Limitations

- The SQL script requires column mapping and execution validation.
- Repeated property IDs might represent separate sales transactions.
- Housing price comparisons should account for location, property size, and sample size.
- Relationships between property characteristics and prices do not establish causation.
- Dataset redistribution permissions require verification.

## Project Links

- [Interactive Tableau Dashboard](https://public.tableau.com/app/profile/arabhi.kothamangalath.mana/viz/RealEstateDashboard_17119245910380/Dashboard1)
- [GitHub Repository](https://github.com/Aarabhi-K/real-estate-market-analysis)
- [SQL Analysis](house_sales_analysis.sql)
- [Dataset](HouseData.csv)

## Author

Arabhi Kothamangalath Mana

Data Analytics | Business Intelligence | SQL | Tableau

[GitHub Profile](https://github.com/Aarabhi-K) | [Tableau Portfolio](https://public.tableau.com/app/profile/arabhi.kothamangalath.mana)
