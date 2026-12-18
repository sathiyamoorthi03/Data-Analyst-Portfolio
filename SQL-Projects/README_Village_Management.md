# Village Management System Using SQL

## 1. Project Overview

The Village Management System is a beginner-level SQL project that
stores and retrieves village information, population details, and basic
facilities. It demonstrates common MySQL commands and queries used to
manage and analyze related data.

## 2. Objectives

-   Create a database and related tables.
-   Store village, population, and facilities information.
-   Retrieve and filter records using `SELECT` and `WHERE`.
-   Analyze data using aggregate functions such as `COUNT`, `SUM`,
    `AVG`, `MAX`, and `MIN`.
-   Combine related tables using `INNER JOIN` and `LEFT JOIN`.
-   Identify and handle `NULL` values.
-   Use grouping, sorting, subqueries, and range filters.

## 3. Technologies Used

-   Database: MySQL
-   Tool: MySQL Workbench or another MySQL client
-   Language: SQL

## 4. Database Details

Database name: `Village_Management`

### Table 1: Village

  Column           Description
  ---------------- ---------------------------------------
  `village_id`     Primary key identifying each village
  `village_name`   Name of the village
  `district`       District where the village is located
  `pincode`        Postal PIN code

### Table 2: Population

  Column            Description
  ----------------- -----------------------------------------------
  `population_id`   Primary key identifying the population record
  `village_id`      Village reference; foreign key to `Village`
  `population`      Population count
  `households`      Number of households
  `annual_income`   Annual income value recorded for the village

### Table 3: Facilities

  Column          Description
  --------------- -----------------------------------------------
  `facility_id`   Primary key identifying the facilities record
  `village_id`    Village reference; foreign key to `Village`
  `schools`       Number of schools
  `hospitals`     Number of hospitals
  `occupation`    Example occupation or main work category

The `Population` and `Facilities` tables each have a unique
`village_id`, so each village can have at most one record in each of
those tables in this design.

## 5. How to Run the Project

1.  Open MySQL Workbench or your preferred MySQL client.
2.  Open the `project.sql` file.
3.  Execute the script from the beginning so the database and tables are
    created before the data is inserted.
4.  Run the `SELECT` queries to view and analyze the results.
5.  Save your SQL script after making any changes.

**Important:** If the database or tables already exist and the script is
run again, `CREATE DATABASE` or `CREATE TABLE` statements may produce
errors. Use a fresh database, or adapt the script with appropriate
`IF NOT EXISTS` statements if needed.

## 6. SQL Concepts Demonstrated

-   `CREATE DATABASE` and `CREATE TABLE`
-   Primary keys and foreign keys
-   `INSERT INTO` and `UPDATE`
-   `SELECT`, `WHERE`, `DISTINCT`, and `LIKE`
-   `ORDER BY`, `LIMIT`, and `BETWEEN`
-   `COUNT`, `SUM`, `AVG`, `MAX`, and `MIN`
-   `GROUP BY` and `HAVING`
-   `INNER JOIN` and `LEFT JOIN`
-   `IS NULL` and `IS NOT NULL`
-   Subqueries
-   Filtering and reporting across related tables

## 7. NULL Value Example

The SQL script sets the population for `village_id = 2` to `NULL` to
demonstrate missing-data queries. The query below displays rows where
population is missing:

``` sql
SELECT *
FROM Population
WHERE population IS NULL;
```

To fill missing population values with a sample value, you can run:

``` sql
UPDATE Population
SET population = 3000
WHERE population IS NULL;
```

The value `3000` is only an example. Replace it with a verified value
when working with real data.

## 8. Current Sample Data

The supplied SQL script inserts 10 sample villages and corresponding
population and facilities records. The data is for SQL practice and
should not be treated as official village statistics.

## 9. Expected Outcome

After running the script successfully, users can view village details,
filter by district or population, calculate summary statistics, identify
missing values, combine information from the three tables, and generate
a consolidated village report.

## 10. Conclusion

This project provides practical experience with relational database
design and common MySQL queries. It shows how village, population, and
facilities data can be stored in related tables and analyzed through
filtering, joins, aggregate functions, and subqueries.
