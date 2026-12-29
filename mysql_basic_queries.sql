-- SQL basics practice: 15 queries on the sales data (MySQL 8)
-- Note: each row is one product in an order, so one order can have several rows.
-- Run mysql_basic_data.sql first, then this file.

USE sales_db;

-- Q1. Which 10 orders brought in the most money?
SELECT DISTINCT order_id, customer_name, order_date, ROUND(order_total, 2) AS total_sales
FROM sales
ORDER BY total_sales DESC, order_id
LIMIT 10;
-- Note: Sean Miller's order is the biggest, about 23,661. I used order_total so an order with many products shows only once.

-- Q2. Everything sold in the West region during 2017
SELECT order_id, order_date, customer_name, state, product_name, sales
FROM sales
WHERE region = 'West'
  AND order_date BETWEEN '2017-01-01' AND '2017-12-31'
ORDER BY order_date, order_id;
-- Note: I got 787 rows. These are product lines, so the same order ID can show up more than once.

-- Q3. The 10 biggest single product lines
SELECT order_id, product_name, category, sales
FROM sales
ORDER BY sales DESC, order_id
LIMIT 10;
-- Note: The top one is a Cisco video conferencing unit at about 22,638.

-- Q4. Which regions do we have?
SELECT DISTINCT region
FROM sales
ORDER BY region;
-- Note: Only 4 regions. DISTINCT removes the repeats.

-- Q5. What sub-categories are under each category?
SELECT DISTINCT category, sub_category
FROM sales
ORDER BY category, sub_category;
-- Note: 17 sub-categories in total.

-- Q6. Really big sales (more than 5,000)
SELECT order_id, customer_name, product_name, sales
FROM sales
WHERE sales > 5000
ORDER BY sales DESC;
-- Note: Just 19 lines are this big.

-- Q7. Customers whose name starts with A
SELECT DISTINCT customer_name
FROM sales
WHERE customer_name LIKE 'A%'
ORDER BY customer_name;
-- Note: 64 customers. 'A%' means it starts with A, and anything can come after.

-- Q8. Products that have 'phone' in the name (includes headphones too)
SELECT DISTINCT product_name, sub_category
FROM sales
WHERE product_name LIKE '%Phone%'
ORDER BY product_name;
-- Note: 119 products. The % on both sides finds 'phone' anywhere in the name.

-- Q9. Mid-range sales, from 500 to 1,000 (both included)
SELECT order_id, product_name, sales
FROM sales
WHERE sales BETWEEN 500 AND 1000
ORDER BY sales DESC;
-- Note: 684 lines. BETWEEN counts 500 and 1,000 too.

-- Q10. Orders from January to March 2018
SELECT DISTINCT order_id, order_date, customer_name
FROM sales
WHERE order_date BETWEEN '2018-01-01' AND '2018-03-31'
ORDER BY order_date, order_id;
-- Note: 236 orders in these three months.

-- Q11. Sales lines from California, Texas and New York
SELECT order_id, state, city, sales
FROM sales
WHERE state IN ('California', 'Texas', 'New York')
ORDER BY state, sales DESC;
-- Note: 4,016 lines. IN is shorter than writing OR again and again.

-- Q12. Orders sent by First Class or Same Day
SELECT DISTINCT order_id, ship_mode, order_date, ship_date
FROM sales
WHERE ship_mode IN ('First Class', 'Same Day')
ORDER BY order_date, order_id;
-- Note: 1,033 orders used these two ship modes.

-- Q13. Top 10 Technology sales in the East
SELECT order_id, sub_category, product_name, sales
FROM sales
WHERE category = 'Technology' AND region = 'East'
ORDER BY sales DESC, order_id
LIMIT 10;
-- Note: A Canon copier is at the top, about 11,200.

-- Q14. The latest 10 Corporate orders
SELECT DISTINCT order_id, order_date, customer_name, city
FROM sales
WHERE segment = 'Corporate'
ORDER BY order_date DESC, order_id
LIMIT 10;
-- Note: Newest dates come first because of DESC.

-- Q15. Chair and table sales over 1,000 in Central and South
SELECT order_id, region, sub_category, sales
FROM sales
WHERE sub_category IN ('Chairs', 'Tables')
  AND region IN ('Central', 'South')
  AND sales > 1000
ORDER BY sales DESC;
-- Note: 53 lines. All three conditions have to be true because I joined them with AND.

