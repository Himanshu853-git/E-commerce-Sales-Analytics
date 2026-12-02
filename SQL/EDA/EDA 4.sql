use e_commerce;

-- MONTHLY REVENUE TREND-- 
SELECT
    date_format(order_date,'%Y-%m') AS month,
    COUNT(DISTINCT order_id) AS total_orders
FROM ecommerce_master
GROUP BY date_format(order_date,'%Y-%m')
ORDER BY month;

-- MONTHLY ORDER TREND-- 
SELECT
    date_format(order_date, '%y-%m') AS month,
    COUNT(DISTINCT order_id) AS total_orders
FROM ecommerce_master
GROUP BY month
ORDER BY month;

-- REVENUE BY STATE-- 
SELECT
    state,
    ROUND(SUM(total_amount),2) AS revenue
FROM ecommerce_master
GROUP BY state
ORDER BY revenue DESC;

-- COUPON USAGE ANALYSIS-- 
SELECT
coupon_code,
COUNT(*) AS usage_count
FROM ecommerce_master
GROUP BY coupon_code
ORDER BY usage_count DESC;

-- TOTAL DISCOUNT GIVEN-- 
SELECT
ROUND(SUM(coupon_discount),2) AS total_discount
FROM ecommerce_master;

-- DELIVERY PERFORMANCE-- 
SELECT
ROUND(AVG(delivery_date - order_date),2) 
AS avg_delivery_days
FROM ecommerce_master;

-- ORDER STATUS PERCENTAGE-- 
SELECT
order_status,
COUNT(*) AS orders,
round(COUNT(*) * 100.0 /SUM(COUNT(*)) OVER(),2) AS percentage
FROM ecommerce_master
GROUP BY order_status;

-- TOP 10 CUSTOMERS BY SPENDING-- 
SELECT
customer_id,customer_name,
ROUND(SUM(total_amount),2) AS total_spending
FROM ecommerce_master
GROUP BY customer_id, customer_name
ORDER BY total_spending DESC
LIMIT 10;

-- TOP 10 CUSTOMERS BY NO. OF ORDERS-- 
SELECT customer_id,customer_name,
COUNT(order_id) AS total_orders
FROM ecommerce_master
GROUP BY customer_id, customer_name
ORDER BY total_orders DESC
LIMIT 10;

-- AVERAGE SPENDING PER CUSTOMER TIER-- 
SELECT customer_tier,
ROUND(AVG(total_amount),2) AS avg_order_value
FROM ecommerce_master
GROUP BY customer_tier
ORDER BY avg_order_value DESC;

-- REVENUE BY GENDER-- 
SELECT gender,
ROUND(SUM(total_amount),2) AS revenue
FROM ecommerce_master
GROUP BY gender
ORDER BY revenue DESC;

-- REVENUE BY AGE GROUP-- 
SELECT age_group,
ROUND(SUM(total_amount),2) AS revenue
FROM ecommerce_master
GROUP BY age_group
ORDER BY revenue DESC;

-- REPEAT CUSTOMERS-- 
SELECT customer_id,customer_name,
COUNT(order_id) AS order_count
FROM ecommerce_master
GROUP BY customer_id, customer_name
HAVING COUNT(order_id) > 1
ORDER BY order_count DESC;

-- PRODUCT REVENUE RANKING-- 
SELECT
product_name,
SUM(total_amount) AS revenue,
RANK()OVER(ORDER BY SUM(total_amount) DESC) AS revenue_rank
FROM ecommerce_master
GROUP BY product_name;
