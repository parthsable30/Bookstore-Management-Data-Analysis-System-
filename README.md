#  Bookstore Management & Data Analysis System (MySQL Project)

This project is a complete **MySQL-based database system** designed for
an online bookstore. It includes **data retrieval, filtering,
aggregation, reporting, schema redesign**, and **business insights**
generated through SQL queries.

## Project Overview

The goal of this project is to analyze bookstore data and generate
meaningful insights to support decision‑making.\
The project uses a `books` dataset and performs:

-   Inventory analysis\
-   Price and tax analysis\
-   Category‑wise reporting\
-   Review‑based ranking\
-   Schema normalization

------------------------------------------------------------------------

## Features & Capabilities

### ✔ 1. Data Retrieval & Filtering

-   Books with price above a specific value\
-   Category‑wise listing\
-   Books with high rating & low availability

### ✔ 2. Aggregation & Analysis

-   Total books per category\
-   Average price per category\
-   Top 5 most‑reviewed books\
-   Category-wise star rating

### ✔ 3. Reporting Using CASE & Subqueries

-   Price‑level classification (Affordable, Moderate, Expensive)\
-   Highest‑priced book per category\
-   Category contribution percentage

### ✔ 4. Data Maintenance

-   UPDATE price & tax\
-   DELETE books with zero availability

### ✔ 5. Schema Improvements

Normalization using two new tables: - `categories` - `publishers`

------------------------------------------------------------------------

##  Technologies Used

-   MySQL\
-   MySQL Workbench\
-   SQL Queries\
-   Relational Database Design\
-   Data Analysis

------------------------------------------------------------------------

## 📂 Project Structure

    📁 MySQL-Bookstore-Project
    │── SQL project complete.sql
    │── Project Documentation.docx
    │── README.md

------------------------------------------------------------------------

## Sample Queries

### Books priced above 50

``` sql
SELECT * FROM books WHERE price_incl_tax > 50;
```

###  Highest‑priced book in each category

``` sql
SELECT title, category, price
FROM books
WHERE (category, price) IN (
    SELECT category, MAX(price)
    FROM books
    GROUP BY category
);
```

###  Category percentage

``` sql
SELECT 
    category,
    COUNT(*) AS total_books,
    (COUNT(*) * 100.0 / (SELECT COUNT(*) FROM books)) AS percentage_of_total
FROM books
GROUP BY category;
```

------------------------------------------------------------------------

## Learning Outcomes

You will learn:

-   Database design\
-   SQL query writing\
-   Analytical reporting\
-   CRUD operations\
-   Schema normalization\
-   Real‑world SQL data analysis

------------------------------------------------------------------------


## 📫 Contact

**Developer:** *Parth Sable*
For feedback or collaboration, feel free to reach out.
