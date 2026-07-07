--Q1
-- Round the average payment value for each payment type 
-- and display results in ascending order. 
/*
SELECT
    payment_type,
    ROUND(AVG(payment_value), 0) AS rounded_avg_payment
FROM amazon_brazil.payments
GROUP BY payment_type
ORDER BY rounded_avg_payment ASC;
/*


--Q2
-- Calculate the percentage of total orders for each payment type 
-- Round to 1 decimal place and display in descending order.
/*
SELECT
    payment_type,
    ROUND(
        COUNT(DISTINCT order_id) * 100.0 /
        (SELECT COUNT(DISTINCT order_id) FROM amazon_brazil.payments),
        1
    ) AS percentage_orders
FROM amazon_brazil.payments
GROUP BY payment_type
ORDER BY percentage_orders DESC;
/*


--Q3
-- Products priced between 100 and 500 BRL 
SELECT 
DISTINCT 
oi.product_id, 
oi.price 
FROM amazon_brazil.order_items oi 
WHERE oi.price BETWEEN 100 AND 500 
ORDER BY oi.price DESC; 


--Q4
-- Find the top 3 months with the highest total sales value. 
SELECT
    EXTRACT(MONTH FROM o.order_purchase_timestamp) AS month,
    ROUND(SUM(oi.price), 0) AS total_sales
FROM amazon_brazil.orders o
JOIN amazon_brazil.order_items oi
    ON o.order_id = oi.order_id
GROUP BY month
ORDER BY total_sales DESC
LIMIT 3;


--Q5
-- Find product categories where the difference between 
-- maximum and minimum product prices are greater than 500 BRL. 
SELECT
    p.product_category_name,
    ROUND(MAX(oi.price) - MIN(oi.price), 0) AS price_difference
FROM amazon_brazil.products p
JOIN amazon_brazil.order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_category_name
HAVING MAX(oi.price) - MIN(oi.price) > 500
ORDER BY price_difference DESC;


--Q6
--Identify payment types with the least variance in transaction amounts. 
SELECT
    payment_type,
    ROUND(STDDEV(payment_value)::numeric, 2) AS std_deviation
FROM amazon_brazil.payments
GROUP BY payment_type
ORDER BY std_deviation ASC;


--Q7
-- Retrieve products with missing or single-character category names. 

SELECT
    product_id,
    product_category_name
FROM product
WHERE product_category_name IS NULL
   OR LENGTH(TRIM(product_category_name)) <= 1;