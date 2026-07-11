CREATE DATABASE retail_project;
USE retail_project;
CREATE TABLE retail_sales (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    customer_name VARCHAR(150),
    customer_email VARCHAR(150),
    product_name VARCHAR(100),
    category VARCHAR(100),
    region VARCHAR(100),
    state VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(12,2),
    discount_rate DECIMAL(5,2),
    net_revenue DECIMAL(15,2),
    payment_method VARCHAR(50),
    order_date DATE,
    delivery_days INT,
    returned VARCHAR(10),
    salesperson_id VARCHAR(50)
);
-- Total Revenue By Region
SELECT 
    region,
    SUM(net_revenue) AS total_revenue
FROM retail_sales
GROUP BY region
ORDER BY total_revenue DESC;

-- Top 5 Customers by Total Spending
SELECT 
    customer_id,
    customer_name,
    SUM(net_revenue) AS total_spending
FROM retail_sales
GROUP BY customer_id, customer_name
ORDER BY total_spending DESC
LIMIT 5;

-- Monthly Revenue Trend
SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(net_revenue) AS total_revenue,
    COUNT(order_id) AS total_orders
FROM retail_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

-- Return Rate by Category
SELECT 
    category,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN returned = 'Yes' THEN 1 ELSE 0 END) AS returned_orders,
    ROUND(
        SUM(CASE WHEN returned = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) * 100, 
        2
    ) AS return_rate_percent
FROM retail_sales
GROUP BY category
ORDER BY return_rate_percent DESC;

-- Average Delivery Days by Payment Method
SELECT 
    payment_method,
    ROUND(AVG(delivery_days), 2) AS avg_delivery_days
FROM retail_sales
GROUP BY payment_method
ORDER BY avg_delivery_days DESC;

-- Revenue Contribution by Category
SELECT
    category,
    SUM(net_revenue) AS category_revenue,
    ROUND(
        SUM(net_revenue) * 100 /
        (SELECT SUM(net_revenue) FROM retail_sales),
        2
    ) AS revenue_percentage
FROM retail_sales
GROUP BY category
ORDER BY category_revenue DESC;

-- Customers Who Placed More Than 5 Orders
SELECT
    customer_id,
    customer_name,
    COUNT(order_id) AS total_orders
FROM retail_sales
GROUP BY customer_id, customer_name
HAVING COUNT(order_id) > 5
ORDER BY total_orders DESC;

-- Month-over-Month Revenue Growth
WITH monthly_revenue AS (
    SELECT
        YEAR(order_date) AS year,
        MONTH(order_date) AS month,
        SUM(net_revenue) AS total_revenue
    FROM retail_sales
    GROUP BY YEAR(order_date), MONTH(order_date)
)

SELECT
    year,
    month,
    total_revenue,
    LAG(total_revenue) OVER (
        ORDER BY year, month
    ) AS previous_month_revenue,

    ROUND(
        (
            total_revenue -
            LAG(total_revenue) OVER (ORDER BY year, month)
        )
        /
        LAG(total_revenue) OVER (ORDER BY year, month)
        * 100,
        2
    ) AS growth_percent

FROM monthly_revenue;

-- Products with Above-Average Revenue Per Unit
SELECT
    product_name,
    ROUND(AVG(net_revenue / quantity),2) AS revenue_per_unit
FROM retail_sales
GROUP BY product_name
HAVING AVG(net_revenue / quantity) >
(
    SELECT AVG(net_revenue / quantity)
    FROM retail_sales
)
ORDER BY revenue_per_unit DESC;

-- Rank Salespersons by Total Revenue
SELECT
    salesperson_id,
    SUM(net_revenue) AS total_revenue,

    RANK() OVER (
        ORDER BY SUM(net_revenue) DESC
    ) AS revenue_rank

FROM retail_sales
GROUP BY salesperson_id;

