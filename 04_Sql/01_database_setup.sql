-- Pizza Sales Analysis
-- Database and Table Creation

CREATE DATABASE IF NOT EXISTS pizza_sales;

USE pizza_sales;

-- Table 1: Orders
CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    `date` DATE,
    `time` TIME
);

-- Table 2: Pizza Types
CREATE TABLE IF NOT EXISTS pizza_types (
    pizza_type_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(150),
    category VARCHAR(50),
    ingredients TEXT
);

-- Table 3: Pizzas
CREATE TABLE IF NOT EXISTS pizzas (
    pizza_id VARCHAR(50) PRIMARY KEY,
    pizza_type_id VARCHAR(50),
    size VARCHAR(10),
    price DECIMAL(10,2),
    FOREIGN KEY (pizza_type_id)
        REFERENCES pizza_types(pizza_type_id)
);

-- Table 4: Order Details
CREATE TABLE IF NOT EXISTS order_details (
    order_details_id INT PRIMARY KEY,
    order_id INT,
    pizza_id VARCHAR(50),
    quantity INT,
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (pizza_id)
        REFERENCES pizzas(pizza_id)
);

-- Verify tables
SHOW TABLES;