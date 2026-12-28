-- 1. Product Analysis

SELECT  
  name, 
  brand,
  department,
  retail_price
FROM `bigquery-public-data.thelook_ecommerce.products` 
LIMIT 20; 

-- 2. Premium Products  

SELECT 
  name, 
  category, 
  brand, 
  retail_price
FROM `bigquery-public-data.thelook_ecommerce.products` 
WHERE retail_price > 100
ORDER BY retail_price DESC;  

-- 3. Products per Category 

SELECT category,
  COUNT (*) AS total_products
FROM `bigquery-public-data.thelook_ecommerce.products` 
GROUP BY category
ORDER BY total_products DESC; 

-- 4. Customers and their orders 

SELECT
  o.order_id,
  o.status, 
  o.created_at,
  u.first_name,
  u.last_name
FROM `bigquery-public-data.thelook_ecommerce.users` AS u
INNER JOIN `bigquery-public-data.thelook_ecommerce.orders` AS o
ON u.id = o.order_id; 

-- 5. Sales by Category

SELECT
  p.category,
  SUM(oi.sale_price) AS total_sales
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
INNER JOIN `bigquery-public-data.thelook_ecommerce.products` AS p
ON oi.product_id = p.id
GROUP BY p.category
ORDER BY total_sales DESC;
