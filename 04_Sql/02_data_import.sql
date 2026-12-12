-- ==========================================
-- Project: Pizza Sales Analysis
-- File: 02_data_import.sql
-- Purpose: Import CSV files into MySQL
-- ==========================================

USE pizza_sales;

-- Run this script after 01_database_setup.sql.
-- Destination tables must be empty.
-- Check the permitted MySQL import directory.
-- Copy the four cleaned CSV files into that directory.
-- Update the file paths below if necessary.

SHOW VARIABLES LIKE 'secure_file_priv';

SET SESSION autocommit = 1;


-- 1. Import Orders

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(order_id, `date`, @order_time)
SET `time` = TRIM(TRAILING '\r' FROM @order_time);

SHOW WARNINGS;


-- 2. Import Pizza Types

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/pizza_types.csv'
INTO TABLE pizza_types
CHARACTER SET latin1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(pizza_type_id, name, category, ingredients);

SHOW WARNINGS;


-- 3. Import Pizzas

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/pizzas.csv'
INTO TABLE pizzas
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(pizza_id, pizza_type_id, size, @price)
SET price = TRIM(TRAILING '\r' FROM @price);

SHOW WARNINGS;


-- 4. Import Order Details

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/order_details.csv'
INTO TABLE order_details
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(order_details_id, order_id, pizza_id, @quantity)
SET quantity = TRIM(TRAILING '\r' FROM @quantity);

SHOW WARNINGS;


-- 5. Verify imported records

SELECT 'orders' AS table_name,
COUNT(*) AS total_records
FROM orders

UNION ALL

SELECT 'pizza_types', COUNT(*)
FROM pizza_types

UNION ALL

SELECT 'pizzas', COUNT(*)
FROM pizzas

UNION ALL

SELECT 'order_details', COUNT(*)
FROM order_details;


-- Expected record counts:
-- orders        : 21350
-- pizza_types   : 32
-- pizzas        : 96
-- order_details : 48620