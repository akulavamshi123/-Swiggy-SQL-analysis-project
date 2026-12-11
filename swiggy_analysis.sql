
-- =========================================================
-- PROJECT: SWIGGY RESTAURANT DATA ANALYSIS
-- DATABASE: MySQL
-- TOOL: MySQL WORKBENCH
-- =========================================================


-- STEP 1: DATABASE SETUP

CREATE DATABASE IF NOT EXISTS swiggy_analysis;

USE swiggy_analysis;


-- STEP 2: CREATE TABLE
-- Run this only if the table does not already exist.

CREATE TABLE IF NOT EXISTS swiggy (
    id VARCHAR(30),
    name VARCHAR(255),
    city VARCHAR(100),
    rating VARCHAR(20),
    rating_count VARCHAR(50),
    cost VARCHAR(50),
    cuisine TEXT,
    lic_no VARCHAR(50),
    link TEXT,
    address TEXT,
    menu TEXT
);


-- STEP 3: BASIC DATA CHECKING

-- Q1: Check total records

SELECT COUNT(*) AS total_records
FROM swiggy;


-- Q2: Check table structure

DESCRIBE swiggy;


-- Q3: Check missing values

SELECT
    SUM(CASE WHEN name IS NULL OR TRIM(name) = '' THEN 1 ELSE 0 END) AS null_names,
    SUM(CASE WHEN rating IS NULL THEN 1 ELSE 0 END) AS null_ratings,
    SUM(CASE WHEN city IS NULL OR TRIM(city) = '' THEN 1 ELSE 0 END) AS null_cities
FROM swiggy;


-- STEP 4: DATA CLEANING

-- Q1: Check unique rating values

SELECT DISTINCT rating
FROM swiggy
ORDER BY rating;


-- Q2: Remove invalid ratings (NEW, --, NA)

SET SQL_SAFE_UPDATES = 0;

DELETE FROM swiggy
WHERE UPPER(TRIM(CAST(rating AS CHAR))) IN ('NEW', '--', 'NA');


-- Q3: Standardise rating data type

-- Your rating column is already DECIMAL(2,1).
-- Run this when cleaning a fresh VARCHAR rating column.

ALTER TABLE swiggy
MODIFY COLUMN rating DECIMAL(2,1);


-- Q4: Check duplicate restaurant IDs

SELECT id, COUNT(*) AS total
FROM swiggy
GROUP BY id
HAVING COUNT(*) > 1;


-- Q5: Check repeated restaurant names

SELECT name, COUNT(*) AS total
FROM swiggy
GROUP BY name
HAVING COUNT(*) > 1
ORDER BY total DESC
LIMIT 10;


-- Q6: Inspect cost values

SELECT DISTINCT cost
FROM swiggy
WHERE cost IS NOT NULL
LIMIT 20;


-- STEP 5: ANALYSIS QUERIES


-- Q1: How many restaurants are listed per city?

SELECT city, COUNT(*) AS total_restaurants
FROM swiggy
GROUP BY city
ORDER BY total_restaurants DESC
LIMIT 10;


-- Q2: What are the most popular cuisines across India?

SELECT cuisine, COUNT(*) AS total
FROM swiggy
WHERE cuisine IS NOT NULL
GROUP BY cuisine
ORDER BY total DESC
LIMIT 10;


-- Q3: Which restaurant names have the most records?

SELECT name, COUNT(*) AS total_records
FROM swiggy
GROUP BY name
ORDER BY total_records DESC
LIMIT 10;


-- Q4: Top 5 cities with highest average restaurant ratings?

SELECT
    city,
    ROUND(AVG(rating), 2) AS avg_rating,
    COUNT(*) AS total_restaurants
FROM swiggy
WHERE rating IS NOT NULL
GROUP BY city
HAVING COUNT(rating) > 50
ORDER BY avg_rating DESC
LIMIT 5;


-- Q5: What is the average cost for two across cities?

-- Remove ₹, commas and spaces before converting cost to a number.

SELECT
    city,
    ROUND(
        AVG(
            CASE
                WHEN REPLACE(REPLACE(REPLACE(TRIM(cost), '₹', ''), ',', ''), ' ', '')
                     REGEXP '^[0-9]+([.][0-9]+)?$'
                THEN CAST(
                    REPLACE(REPLACE(REPLACE(TRIM(cost), '₹', ''), ',', ''), ' ', '')
                    AS DECIMAL(10,2)
                )
                ELSE NULL
            END
        ), 0
    ) AS avg_cost
FROM swiggy
WHERE cost IS NOT NULL
GROUP BY city
ORDER BY avg_cost DESC
LIMIT 10;


-- Q6: Which cuisines have the highest average rating?

SELECT
    cuisine,
    ROUND(AVG(rating), 2) AS avg_rating,
    COUNT(*) AS restaurant_count
FROM swiggy
WHERE rating IS NOT NULL
  AND cuisine IS NOT NULL
GROUP BY cuisine
HAVING COUNT(*) > 100
ORDER BY avg_rating DESC
LIMIT 10;


-- Q7: Restaurants with rating >= 4.5
-- and more than 1000 customer ratings

SELECT
    name,
    city,
    rating,
    rating_count,
    cost
FROM swiggy
WHERE rating >= 4.5
  AND REPLACE(REPLACE(TRIM(rating_count), '+', ''), ',', '')
      REGEXP '^[0-9]+$'
  AND CAST(
      REPLACE(REPLACE(TRIM(rating_count), '+', ''), ',', '')
      AS UNSIGNED
  ) >= 1000
ORDER BY rating DESC
LIMIT 20;


-- Q8: Which city offers better value for money?
-- High average rating and low average cost.

SELECT
    city,
    ROUND(AVG(rating), 2) AS avg_rating,
    ROUND(
        AVG(
            CASE
                WHEN REPLACE(REPLACE(REPLACE(TRIM(cost), '₹', ''), ',', ''), ' ', '')
                     REGEXP '^[0-9]+([.][0-9]+)?$'
                THEN CAST(
                    REPLACE(REPLACE(REPLACE(TRIM(cost), '₹', ''), ',', ''), ' ', '')
                    AS DECIMAL(10,2)
                )
                ELSE NULL
            END
        ), 0
    ) AS avg_cost
FROM swiggy
WHERE rating IS NOT NULL
GROUP BY city
HAVING COUNT(*) > 30
ORDER BY avg_rating DESC, avg_cost ASC
LIMIT 10;


-- STEP 6: ADDITIONAL ANALYSIS


-- Q1: Top 10 highest-rated restaurants

SELECT name, city, rating
FROM swiggy
WHERE rating IS NOT NULL
ORDER BY rating DESC
LIMIT 10;


-- Q2: Top 10 lowest-rated restaurants

SELECT name, city, rating
FROM swiggy
WHERE rating IS NOT NULL
ORDER BY rating ASC
LIMIT 10;


-- Q3: Top 10 most expensive restaurants

SELECT
    name,
    city,
    cost,
    CAST(
        REPLACE(REPLACE(REPLACE(TRIM(cost), '₹', ''), ',', ''), ' ', '')
        AS DECIMAL(10,2)
    ) AS cost_numeric
FROM swiggy
WHERE REPLACE(REPLACE(REPLACE(TRIM(cost), '₹', ''), ',', ''), ' ', '')
      REGEXP '^[0-9]+([.][0-9]+)?$'
ORDER BY cost_numeric DESC
LIMIT 10;


-- STEP 7: FINAL VERIFICATION

-- Total records after cleaning

SELECT COUNT(*) AS final_records
FROM swiggy;


-- Check rating data type

DESCRIBE swiggy;


-- Check remaining rating values

SELECT DISTINCT rating
FROM swiggy
ORDER BY rating;


-- =========================================================
-- PROJECT COMPLETED
-- =========================================================
