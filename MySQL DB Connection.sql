CREATE DATABASE amazon_report;
USE amazon_report;
select * from cleaned_report;

-- TOTAL REVENUE 
SELECT round(sum(amount)) AS total_revenue FROM cleaned_report;

-- TOTAL ORDERS
SELECT COUNT(DISTINCT order_id) AS total_orders FROM cleaned_report;

-- HIGHEST SOLD CATEGORY
SELECT category, SUM(quantity) AS total_sold
FROM cleaned_report
GROUP BY category
ORDER BY total_sold DESC;

-- HIGHEST REVENUE GENERATED STATE
SELECT ship_state, round(SUM(amount),2) AS revenue
FROM cleaned_report
GROUP BY ship_state
ORDER BY revenue DESC;

-- ORDERS OVERVIEW
SELECT status, COUNT(*) AS total_orders
FROM cleaned_report
GROUP BY status;

-- B2B AND B2C REVENUE
SELECT b2b, SUM(amount) AS revenue
FROM cleaned_report
GROUP BY b2b;

SELECT 
    round(COUNT(CASE WHEN status = 'Cancelled' THEN 1 END) * 100.0 / COUNT(*),2) AS cancel_rate
FROM cleaned_report;

SELECT order_id,amount,category,
    CASE 
        WHEN amount > 1000 THEN 'High Value'
        WHEN amount BETWEEN 500 AND 1000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_type
FROM cleaned_report;

SELECT 
    ship_city,
    round(SUM(amount),2) AS revenue,
    RANK() OVER (ORDER BY SUM(amount) DESC) AS city_rank
FROM cleaned_report
GROUP BY ship_city
limit 10;

SELECT *
FROM cleaned_report
WHERE amount > (
    SELECT AVG(amount) 
    FROM cleaned_report
);

select sales_channel,sum(amount) 
from cleaned_report
group by sales_channel;
