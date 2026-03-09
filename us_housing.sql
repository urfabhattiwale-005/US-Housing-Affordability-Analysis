CREATE DATABASE US_Housing;
USE US_Housing;

SELECT * FROM housing_clean;

-- Average House Price by State --> This shows which states have higher housing costs.
SELECT 
    State,
    AVG(Price) AS avg_house_price
FROM housing_clean
GROUP BY State
ORDER BY avg_house_price DESC;

-- Median Household Income by State
SELECT 
    State,
    AVG("Median Household Income") AS avg_income
FROM housing_clean
GROUP BY State
ORDER BY avg_income DESC;

-- Average House Size by State
SELECT 
    State,
    AVG("Living Space") AS avg_living_space
FROM housing_clean
GROUP BY State
ORDER BY avg_living_space DESC;

-- Average Beds and Baths by State
SELECT 
    State,
    AVG(Beds) AS avg_beds,
    AVG(Baths) AS avg_baths
FROM housing_clean
GROUP BY State
ORDER BY avg_beds DESC;

-- Housing Price by Population Density
SELECT 
    "Zip Code Density",
    AVG(Price) AS avg_price
FROM housing_clean
GROUP BY "Zip Code Density"
ORDER BY avg_price DESC;

-- Top 10 Most Expensive Cities
SELECT 
    City,
    State,
    AVG(Price) AS avg_price
FROM housing_clean
GROUP BY City, State
ORDER BY avg_price DESC
LIMIT 10;

-- Price Distribution by County
SELECT 
    County,
    AVG(Price) AS avg_price
FROM housing_clean
GROUP BY County
ORDER BY avg_price DESC;

-- Affordability by Zip Code
SELECT 
    "Zip Code",
    AVG(Price) AS avg_price,
    AVG("Median Household Income") AS income,
    AVG(Price) / AVG("Median Household Income") AS affordability_ratio
FROM housing_clean
GROUP BY "Zip Code"
ORDER BY affordability_ratio DESC;

/*Housing Affordability Ratio 
Affordability Ratio = Average House Price / Median Household Income*/
SELECT 
    State,
    AVG(Price) AS avg_price,
    AVG("Median Household Income") AS avg_income,
    AVG(Price) / NULLIF(AVG("Median Household Income"),0) AS affordability_ratio
FROM housing_clean
GROUP BY State
ORDER BY affordability_ratio DESC;

-- Identifies counties with expensive housing markets
SELECT 
    County,
    AVG(Price) AS avg_price
FROM housing_clean
GROUP BY County
ORDER BY avg_price DESC;