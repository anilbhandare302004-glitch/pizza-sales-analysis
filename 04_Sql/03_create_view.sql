-- ==========================================
-- Project: Pizza Sales Analysis
-- File: 03_create_view.sql
-- Purpose: Combine all four tables for analysis
-- ==========================================

USE pizza_sales;

CREATE OR REPLACE VIEW sales_data AS
SELECT
    od.order_details_id,
    o.order_id,
    o.`date` AS order_date,
    o.`time` AS order_time,
    HOUR(o.`time`) AS order_hour,
    DAYNAME(o.`date`) AS order_day,
    WEEKDAY(o.`date`) + 1 AS day_number,
    MONTHNAME(o.`date`) AS order_month,
    MONTH(o.`date`) AS month_number,
    p.pizza_id,
    pt.name AS pizza_name,
    pt.category AS pizza_category,
    p.size AS pizza_size,
    p.price AS unit_price,
    od.quantity,
    od.quantity * p.price AS total_price

FROM order_details od

INNER JOIN orders o
    ON od.order_id = o.order_id

INNER JOIN pizzas p
    ON od.pizza_id = p.pizza_id

INNER JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id;


-- Verify the combined view

SELECT * FROM sales_data LIMIT 10;


-- Validate total records
-- Expected result: 48620

SELECT COUNT(*) AS total_records
FROM sales_data;