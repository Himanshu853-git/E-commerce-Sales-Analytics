USE e_commerce;

-- TOTAL CUSTOMERS-- 
select count(*) as total_customers
from customers;

-- TOTAL PRODUCTS-- 
select count(*) as total_products
from products;

-- TOTAL ORDERS-- 
SELECT count(*) as total_orders
from sales;

-- DATE RANGE ANALYSIS--
 
select
min(order_date) as first_order,
max(order_date) as last_order
from sales;

-- REVENUE OVERVIEW-- 

select
round(sum(total_amount),2) as total_revenue
from sales;

select
round(sum(coupon_discount),2) as total_discount_given
from sales;

select
round(avg(total_amount),2) as average_total_value
from sales;

-- ORDER STATUS ANALYSIS--
select
order_status,
count(*) as total_orders
from sales
group by order_status
order by total_orders;

-- PAYMENT MODE ANALYSIS-- 
select
payment_mode,
count(*) as total_orders
from sales
group by payment_mode
order by total_orders desc;

-- CUSTOMER TIER ANALYSIS-- 
select
customer_tier,
count(*) as total_customers
from customers
group by customer_tier
order by total_customers desc;

-- CUSTOMER DEMOGRAPHICS-- 
select
gender,
count(*) as customers
from customers
group by gender
order by customers;

select
age_group,
count(*) as customers
from customers
group by age_group
order by customers desc;

-- PRODUCT OVERVIEW--
select
category,
count(*) as products
from products
group by category
order by products desc;

select
brand,
count(*) as products
from products
group by brand
order by products desc;
 
select brand , avg_rating, category
from products
where avg_rating >= 4
group by category,brand,avg_rating
order by avg_rating;






