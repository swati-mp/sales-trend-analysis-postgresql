CREATE TABLE online_sales (
    transaction_id INT PRIMARY KEY,
    order_date DATE,
    product_category VARCHAR(100),
    product_name VARCHAR(100),
    units_sold INT,
    unit_price NUMERIC(10,2),
    total_revenue NUMERIC(10,2),
    region VARCHAR(100),
    payment_method VARCHAR(50)
);

SELECT * FROM online_sales;

-- Monthly Revenue & Order Volume
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(total_revenue) AS total_revenue,
    COUNT(DISTINCT transaction_id) AS total_orders
FROM online_sales
GROUP BY year, month
ORDER BY year, month;

-- Filter Only 2024
SELECT 
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(total_revenue) AS total_revenue,
    COUNT(DISTINCT transaction_id) AS total_orders
FROM online_sales
WHERE EXTRACT(YEAR FROM order_date) = 2024
GROUP BY month
ORDER BY month;

-- Top 3 Months by Revenue
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(total_revenue) AS total_revenue
FROM online_sales
GROUP BY year, month
ORDER BY total_revenue DESC
LIMIT 3;

-- Handle NULLs Safely
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    COALESCE(SUM(total_revenue), 0) AS total_revenue,
    COUNT(DISTINCT transaction_id) AS total_orders
FROM online_sales
GROUP BY year, month
ORDER BY year, month;