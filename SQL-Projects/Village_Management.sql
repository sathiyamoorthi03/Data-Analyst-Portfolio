create database  Village_Management;
use Village_Management;

CREATE TABLE Village (
    village_id INT PRIMARY KEY,
    village_name VARCHAR(100),
    district VARCHAR(100),
    pincode INT
);

CREATE TABLE Population (
    population_id INT PRIMARY KEY,
    village_id INT UNIQUE,
    population INT,
    households INT,
    annual_income DECIMAL(12,2),

    FOREIGN KEY (village_id)
        REFERENCES Village(village_id)
);

CREATE TABLE Facilities (
    facility_id INT PRIMARY KEY,
    village_id INT UNIQUE,
    schools INT,
    hospitals INT,
    occupation VARCHAR(100),

    FOREIGN KEY (village_id)
        REFERENCES Village(village_id)
);

# 1) Display All Tables

SHOW TABLES;

# 2) Insert Village Details

INSERT INTO Village
(village_id, village_name, district, pincode)
VALUES
(1, 'Avinashi', 'Tiruppur', 641654),
(2, 'Palladam', 'Tiruppur', 641664),
(3, 'Udumalpet', 'Tiruppur', 642126),
(4, 'Kangeyam', 'Tiruppur', 638701),
(5, 'Pollachi', 'Coimbatore', 642001),
(6, 'Annur', 'Coimbatore', 641653),
(7, 'Karur', 'Karur', 639001),
(8, 'Salem Rural', 'Salem', 636001),
(9, 'Erode Rural', 'Erode', 638001),
(10, 'Namakkal', 'Namakkal', 637001);

# 3) Display All Village Details

SELECT * FROM Village;

# 4) Filter Villages by District

select * FROM Village
WHERE district = 'Tiruppur';

# 5) Insert Population Details

INSERT INTO Population
(population_id, village_id, population, households, annual_income)
VALUES
(101, 1, 4848, 1200, 500000),
(102, 2, 2069, 600, 350000),
(103, 3, 6500, 1800, 750000),
(104, 4, 4200, 950, 400000),
(105, 5, 8500, 2100, 900000),
(106, 6, 3500, 800, 300000),
(107, 7, 7200, 1600, 650000),
(108, 8, 9200, 2300, 800000),
(109, 9, 5600, 1300, 450000),
(110, 10, 6800, 1700, 600000);

# 6) Update NULL Population

UPDATE Population
SET population = NULL
WHERE village_id = 2;

# 7) Find NULL Population

SELECT * FROM Population;

# 8) Find Population Records with NULL Values

SELECT *
FROM Population
WHERE population IS NULL;

# 9) Insert Facilities Details

INSERT INTO Facilities
(facility_id, village_id, schools, hospitals, occupation)
VALUES
(201, 1, 4, 2, 'Agriculture'),
(202, 2, 5, 1, 'Fishing'),
(203, 3, 8, 3, 'Textile'),
(204, 4, 6, 2, 'Dairy Farming'),
(205, 5, 10, 4, 'Agriculture'),
(206, 6, 3, 1, 'Small Business'),
(207, 7, 7, 2, 'Manufacturing'),
(208, 8, 9, 3, 'Agriculture'),
(209, 9  , 5, 2, 'Transport'),
(210, 10, 6, 1, 'Handloom');

# 10) Display All Facilities Details

SELECT * FROM Facilities;

# 11) Find Villages with More Than 5 Schools

SELECT *
FROM Facilities
WHERE schools > 5;

# 12) Combine Village, Population and Facilities

SELECT
    v.village_name,
    v.district,
    p.population,
    p.households,
    f.schools,
    f.hospitals,
    f.occupation
FROM Village v
INNER JOIN Population p
    ON v.village_id = p.village_id
INNER JOIN Facilities f
    ON v.village_id = f.village_id;

# 13) Find Missing Facility Details

SELECT *
FROM Facilities
WHERE schools IS NULL
   OR hospitals IS NULL
   OR occupation IS NULL;

# 14) Count Total Villages

SELECT COUNT(*) AS total_villages
FROM Village;

# 15) Calculate Total Population

SELECT SUM(population) AS total_population
FROM Population;

# 16) Calculate Average Population

SELECT AVG(population) AS average_population
FROM Population;

# 17) Find Highest Population

SELECT MAX(population) AS highest_population
FROM Population;

# 18) Find Lowest Population

SELECT MIN(population) AS lowest_population
FROM Population;

# 19) Count Villages by District

SELECT
    district,
    COUNT(*) AS village_count
FROM Village
GROUP BY district;

# 20) Find Villages Above 5000 Population

SELECT
    v.village_name,
    p.population
FROM Village v
JOIN Population p
    ON v.village_id = p.village_id
WHERE p.population > 5000;

# 21) Sort Villages by Population

SELECT
    v.village_name,
    p.population
FROM Village v
JOIN Population p
    ON v.village_id = p.village_id
ORDER BY p.population DESC;

# 22) Display Unique Districts

SELECT DISTINCT district
FROM Village;

# 23) Filter Districts by Village Count

SELECT
    district,
    COUNT(*) AS village_count
FROM Village
GROUP BY district
HAVING COUNT(*) <5;

#24) Find Villages with NULL Population

SELECT
    v.village_name,
    p.population
FROM Village v
JOIN Population p
    ON v.village_id = p.village_id
WHERE p.population IS NULL;

# 25) Display Village and Population Details
SELECT
    v.village_name,
    v.district,
    p.population,
    p.households
FROM Village v
INNER JOIN Population p
    ON v.village_id = p.village_id;

# 26) Generate Complete Village Report
    
SELECT
    v.village_name,
    v.district,
    p.population,
    p.annual_income,
    f.schools,
    f.hospitals,
    f.occupation
FROM Village v
LEFT JOIN Population p
    ON v.village_id = p.village_id
LEFT JOIN Facilities f
    ON v.village_id = f.village_id;

# 27) Find Highest Population Village by District
    
SELECT
    v.village_name,
    v.district,
    p.population
FROM Village v
JOIN Population p
    ON v.village_id = p.village_id
WHERE p.population IS NOT NULL
  AND p.population = (
      SELECT MAX(p2.population)
      FROM Village v2
      JOIN Population p2
          ON v2.village_id = p2.village_id
      WHERE v2.district = v.district
  );

# 28) Find Above-Average Income Villages
  
  SELECT
    v.village_name,
    v.district,
    p.annual_income
FROM Village v
JOIN Population p
    ON v.village_id = p.village_id
WHERE p.annual_income > (
    SELECT AVG(annual_income)
    FROM Population
    WHERE annual_income IS NOT NULL
)
ORDER BY p.annual_income DESC;

# 29) Find Villages Within Population Range

SELECT v.village_name, p.population
FROM Village v
JOIN Population p
ON v.village_id = p.village_id
WHERE p.population BETWEEN 3000 AND 8000;

# 30) Find Villages Starting with A

SELECT *
FROM Village
WHERE village_name LIKE 'A%';

# 31) Top 5 Villages by Households

SELECT v.village_name, p.households
FROM Village v
JOIN Population p
ON v.village_id = p.village_id
WHERE p.households IS NOT NULL
ORDER BY p.households DESC
LIMIT 5;

# 32) Generate Complete Village Management Report

SELECT
    v.village_name,
    v.district,
    p.population,
    p.households,
    p.annual_income,
    f.schools,
    f.hospitals,
    f.occupation
FROM Village v
LEFT JOIN Population p
    ON v.village_id = p.village_id
LEFT JOIN Facilities f
    ON v.village_id = f.village_id
ORDER BY v.village_name;

# 33) Count Total Number of Villages

SELECT COUNT(*) AS total_villages
FROM Village;
