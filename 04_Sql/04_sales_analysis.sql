USE pizza_sales;

-- 1. Total Revenue

SELECT ROUND(SUM(total_price), 2)
AS total_revenue
FROM sales_data;

-- 2. Total Orders

SELECT COUNT(DISTINCT order_id)
AS total_orders
FROM sales_data;

-- 3. Total Pizzas Sold

SELECT SUM(quantity)
AS total_pizzas_sold
FROM sales_data;

-- 4. Average Order Value

SELECT ROUND(
    SUM(total_price) /
    COUNT(DISTINCT order_id), 2
) AS average_order_value
FROM sales_data;

-- 5. Average Pizzas Per Order

SELECT ROUND(
    SUM(quantity) /
    COUNT(DISTINCT order_id), 2
) AS average_pizzas_per_order
FROM sales_data;

-- 6. Combined Business KPIs

SELECT
    ROUND(SUM(total_price), 2)
        AS total_revenue,

    COUNT(DISTINCT order_id)
        AS total_orders,

    SUM(quantity)
        AS total_pizzas_sold,

    ROUND(
        SUM(total_price) /
        COUNT(DISTINCT order_id), 2
    ) AS average_order_value,

    ROUND(
        SUM(quantity) /
        COUNT(DISTINCT order_id), 2
    ) AS average_pizzas_per_order

FROM sales_data;

-- 7. Daily Order Trends

SELECT
    order_day,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales_data
GROUP BY order_day, day_number
ORDER BY day_number;

-- 8. Monthly Order Trends

SELECT
    order_month,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales_data
GROUP BY order_month, month_number
ORDER BY month_number;

-- 9. Monthly Revenue Trends

SELECT
    order_month,
    ROUND(SUM(total_price), 2) AS revenue
FROM sales_data
GROUP BY order_month, month_number
ORDER BY month_number;

-- 10. Hourly Order Trends

SELECT
    order_hour,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales_data
GROUP BY order_hour
ORDER BY order_hour;

-- 11. Revenue by Pizza Category

SELECT
    pizza_category,
    ROUND(SUM(total_price), 2) AS revenue
FROM sales_data
GROUP BY pizza_category
ORDER BY revenue DESC;

-- 12. Revenue Percentage by Category

SELECT
    pizza_category,
    ROUND(SUM(total_price), 2) AS revenue,
    ROUND(
        SUM(total_price) * 100 /
        (SELECT SUM(total_price) FROM sales_data),
        2
    ) AS revenue_percentage

FROM sales_data
GROUP BY pizza_category
ORDER BY revenue DESC;

-- 13. Revenue by Pizza Size

SELECT
    pizza_size,
    ROUND(SUM(total_price), 2) AS revenue
FROM sales_data
GROUP BY pizza_size
ORDER BY revenue DESC;

-- 14. Total Pizzas Sold by Category

SELECT
    pizza_category,
    SUM(quantity) AS pizzas_sold
FROM sales_data
GROUP BY pizza_category
ORDER BY pizzas_sold DESC;

-- 15. Top 5 Pizzas by Revenue

SELECT
    pizza_name,
    ROUND(SUM(total_price), 2) AS revenue
FROM sales_data
GROUP BY pizza_name
ORDER BY revenue DESC
LIMIT 5;

-- 16. Bottom 5 Pizzas by Revenue

SELECT
    pizza_name,
    ROUND(SUM(total_price), 2) AS revenue
FROM sales_data
GROUP BY pizza_name
ORDER BY revenue ASC
LIMIT 5;

-- 17. Top 5 Pizzas by Quantity

SELECT
    pizza_name,
    SUM(quantity) AS pizzas_sold
FROM sales_data
GROUP BY pizza_name
ORDER BY pizzas_sold DESC
LIMIT 5;

-- 18. Bottom 5 Pizzas by Quantity

SELECT
    pizza_name,
    SUM(quantity) AS pizzas_sold
FROM sales_data
GROUP BY pizza_name
ORDER BY pizzas_sold ASC
LIMIT 5;

-- 19. Top 5 Pizzas by Orders

SELECT
    pizza_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales_data
GROUP BY pizza_name
ORDER BY total_orders DESC
LIMIT 5;

-- 20. Bottom 5 Pizzas by Orders

SELECT
    pizza_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales_data
GROUP BY pizza_name
ORDER BY total_orders ASC
LIMIT 5;