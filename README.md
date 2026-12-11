# 🍽️ Swiggy Restaurant Data Analysis Using SQL

## 1. Project Overview

The Swiggy Restaurant Data Analysis project focuses on analysing restaurant data across Indian cities using SQL and MySQL.

The main purpose is to understand restaurant distribution, popular cuisines, customer ratings, pricing patterns and city-wise performance.

By analysing the dataset, we can find useful business insights that help understand the restaurant market.

## 2. Project Objectives

- Find cities with the highest number of restaurants.
- Identify the most popular cuisines.
- Analyse restaurant names with the most records.
- Compare average ratings across cities.
- Calculate average restaurant costs.
- Identify highly rated restaurants.
- Compare ratings and prices to understand value for money.

## 3. Tools and Technologies

- MySQL
- MySQL Workbench
- SQL
- CSV Dataset
- Git and GitHub

## 4. Dataset Information

The project uses a Swiggy restaurant dataset containing restaurant information from different Indian cities.

### Important Dataset Columns

| Column | Description |
|---|---|
| id | Restaurant ID |
| name | Restaurant name |
| city | Restaurant location |
| rating | Restaurant rating |
| rating_count | Number of customer ratings |
| cost | Approximate cost for two |
| cuisine | Type of food |
| lic_no | Restaurant license number |
| link | Restaurant URL |
| address | Restaurant address |
| menu | Restaurant menu |

## 5. Project Workflow

### Step 1: Dataset Collection
- Downloaded the Swiggy restaurant dataset from Kaggle.
- Extracted the CSV file.
- Checked the dataset in Excel.

### Step 2: Database Creation and Data Import
- Created a database named `swiggy_analysis`.
- Created a table named `swiggy`.
- Imported the CSV dataset into MySQL Workbench.
- Checked the table structure and total records.

### Step 3: Data Cleaning and Preparation

Data cleaning means identifying and handling incorrect, missing or unnecessary data before analysis.

The following operations were performed:

1. **Check total records:** Used `COUNT(*)` to understand the dataset size.
2. **Check missing values:** Used `IS NULL` and `CASE WHEN` to check missing restaurant names, ratings and cities.
3. **Handle invalid ratings:** Identified `NA` ratings and removed 86 such records.
4. **Check rating values:** Used `DISTINCT` to inspect unique rating values.
5. **Change data type:** Converted the existing `rating` column from `VARCHAR` to `DECIMAL(2,1)`.
6. **Check duplicate IDs:** Used `GROUP BY` and `HAVING` to identify repeated IDs. No duplicate IDs were returned.
7. **Check repeated restaurant names:** Identified restaurant names appearing multiple times. These may represent different branches, not duplicate records.
8. **Inspect cost values:** Checked the currency symbol and text format before numerical calculations.

### Step 4: SQL Analysis

Eight important business questions were analysed.

**Q1. How many restaurants are listed per city?**

Identifies the top 10 cities with the highest number of restaurant records.

**Q2. What are the most popular cuisines across India?**

Identifies the top 10 cuisines based on their number of records.

**Q3. Which restaurant names have the most records?**

Finds restaurant names appearing most frequently in the dataset.

**Q4. Which cities have the highest average restaurant ratings?**

Identifies the top 5 cities with the highest average ratings, considering cities with more than 50 records.

**Q5. What is the average cost for two across cities?**

Compares average restaurant costs across different cities.

**Q6. Which cuisines have the highest average ratings?**

Identifies highly rated cuisines, considering cuisines with more than 100 records.

**Q7. Which restaurants have ratings of 4.5 or above and more than 1,000 ratings?**

Finds restaurants with high ratings and a substantial number of customer ratings.

**Q8. Which cities offer better value for money?**

Compares average ratings and average costs to identify potentially better-value cities.

### Step 5: Additional Analysis

- Top 10 highest-rated restaurants.
- Top 10 lowest-rated restaurants.
- Restaurant names with the highest record counts.
- Top 10 most expensive restaurants, after cleaning cost values.

## 6. SQL Concepts Used

| SQL Concept | Purpose |
|---|---|
| SELECT | Retrieve data |
| WHERE | Filter records |
| DISTINCT | Find unique values |
| GROUP BY | Group similar records |
| ORDER BY | Sort results |
| HAVING | Filter grouped results |
| LIMIT | Restrict output rows |
| COUNT() | Count records |
| AVG() | Calculate average |
| ROUND() | Round numerical values |
| CASE WHEN | Apply conditional logic |
| ALTER TABLE | Modify table structure |
| DELETE | Remove unwanted records |
| CAST() | Convert data types |
| REPLACE() | Remove unwanted characters |
| REGEXP | Check data formats |

## 7. Business Insights

The analysis helps answer important business questions:

- Which cities have more restaurant options?
- Which food categories are more common?
- Which restaurant names appear frequently?
- Which cities have better average ratings?
- How do restaurant prices vary across cities?
- Which cuisines receive higher average ratings?
- Which restaurants have strong ratings and customer engagement?
- Which cities may provide better value for money?

## 8. Project Outcome

Through this project, I gained practical experience in:

- Importing real-world CSV data into MySQL.
- Cleaning and preparing restaurant data.
- Handling missing and invalid values.
- Working with different SQL data types.
- Writing aggregate and filtering queries.
- Analysing restaurant ratings, cuisines and prices.
- Extracting business insights from structured data.

## 9. Future Improvements

- Create an interactive Power BI dashboard.
- Perform deeper city-wise and cuisine-wise analysis.
- Improve data cleaning and validation.
- Visualise restaurant ratings and pricing patterns.

## 10. Conclusion

This project demonstrates how SQL can be used to clean, manage and analyse real-world restaurant data. It helped me understand database operations, data analysis and how to convert raw data into meaningful business insights.

## 11. Author

**Vamshi Akula**

B.Tech – Information Technology

GitHub: https://github.com/akulavamshi123

LinkedIn: https://www.linkedin.com/in/vamshi-akula-7280a42b7/