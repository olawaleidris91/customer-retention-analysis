
/*====================================================
   CUSTOMER RETENTION ANALYSIS
   Dataset: Brazilian E-Commerce Public Dataset by Olist
====================================================*/

--NOTE: DBSQLITE was used for this project.

-- CREATION OF DATABASE FOR CUSTOMER RETENTION ANALYSIS.

-- IMPORTATION OF CUSTOMERS DATASET AND ORDER DATASET (CSV FORMAT).

-- We will then move to 'CONFIRMATION OF DATASETS AND DATA CLEANING'


-- TOTAL COUNT OF CUSTOMERS AND  TOTAL COUNT OF ORDERS
SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_orders
FROM orders;


-- TOP 10 CUSTOMERS AND TOP 10 ORDERS FOR DATA INSPECTION
--for customers
SELECT *
FROM customers
LIMIT 10;

-- for orders
SELECT *
FROM orders
LIMIT 10;


-- We will Check for missing values (Data cleaning).
--for customers
SELECT
    COUNT(*) AS total_records,
    COUNT(customer_id) AS customer_id_present,
    COUNT(customer_unique_id) AS unique_id_present,
    COUNT(customer_city) AS city_present,
    COUNT(customer_state) AS state_present
FROM customers;

-- for orders
SELECT
    COUNT(*) AS total_records,
    COUNT(order_id) AS order_id_present,
    COUNT(customer_id) AS customer_id_present,
    COUNT(order_purchase_timestamp) AS purchase_date_present,
    COUNT(order_status) AS order_status_present
FROM orders;



--To Check for duplicate records

-- for orders
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_order_ids
FROM orders;

SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- For Customers
SELECT
    customer_id,
    COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;


--To Check the actual number of unique customers
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT customer_id) AS unique_customer_ids,
    COUNT(DISTINCT customer_unique_id) AS unique_actual_customers
FROM customers;


-- To check order statuses
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


--To check missing purchase dates
SELECT
    COUNT(*) AS total_orders,
    COUNT(order_purchase_timestamp) AS available_dates,
    COUNT(*) - COUNT(order_purchase_timestamp) AS missing_dates
FROM orders;


-- To Check whether customer records connect to orders
SELECT COUNT(*) AS unmatched_orders
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


--To inspect the date range
SELECT
    MIN(order_purchase_timestamp) AS first_purchase,
    MAX(order_purchase_timestamp) AS last_purchase
FROM orders;
-- IT IS NOTICED THAT THE DATE APPEAR REVERSED.


/* Date appeared reversed because SQLite sorts dates as YYYY-MM-DD HH:MM:SS
and the current file has DD/MM/YYYY HH:MM.

Correction will be done by creating a new table called "orders_clean" to build a new date format.*/

CREATE TABLE orders_clean AS
SELECT
    order_id,
    customer_id,
    order_status,
	order_delivered_customer_date,

    substr(order_purchase_timestamp, 7, 4) || '-' ||
    substr(order_purchase_timestamp, 4, 2) || '-' ||
    substr(order_purchase_timestamp, 1, 2) || ' ' ||
    CASE
        WHEN length(trim(order_purchase_timestamp)) = 15
        THEN '0' || substr(order_purchase_timestamp, 12, 4)
        ELSE substr(order_purchase_timestamp, 12, 5)
    END || ':00' AS order_purchase_timestamp

FROM orders;
-- New table has been created and the date format is corrected.


-- NEW DATE CONFIRMATION
SELECT
    MIN(order_purchase_timestamp) AS first_purchase,
    MAX(order_purchase_timestamp) AS last_purchase
FROM orders_clean;


-- We will proceed to validation of the number of records for the new table created.
SELECT
    (SELECT COUNT(*) FROM orders) AS original_orders,
    (SELECT COUNT(*) FROM orders_clean) AS cleaned_orders;
	
	
/*customer purchase frequency. 
For Identifying customers who purchased more than once.*/

SELECT
    c.customer_unique_id,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders_clean o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_unique_id
ORDER BY total_orders DESC;


--Customers and 'orders_clean' relationship validation 
SELECT
    COUNT(*) AS unmatched_orders
FROM orders_clean o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;



-- WE WILL PROCEED TO IMPORTING AND CLEANING 'PAYMENT' FILE (CSV FORMAT)

/*we wil be checking
- Total payment records.
- Number of distinct orders represented.
- Missing order IDs.*/

SELECT
    COUNT(*) AS total_payment_records,
    COUNT(DISTINCT order_id) AS unique_orders_paid,
    COUNT(*) - COUNT(order_id) AS missing_order_ids
FROM payments;


-- To Check unmatched payment records
SELECT
    COUNT(*) AS unmatched_payment_records
FROM payments p
LEFT JOIN orders_clean o
    ON p.order_id = o.order_id
WHERE o.order_id IS NULL;


-- To check Payment method distribution
SELECT
    payment_type,
    COUNT(*) AS payment_records,
    COUNT(DISTINCT order_id) AS orders_using_method
FROM payments
GROUP BY payment_type
ORDER BY payment_records DESC;

--To Check payment values
SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN payment_value IS NULL THEN 1 ELSE 0 END) AS missing_values,
    SUM(CASE WHEN payment_value < 0 THEN 1 ELSE 0 END) AS negative_values
FROM payments;



-- WE WILL PROCEED TO IMPORTING AND CLEANING THE 'ORDER ITEMS' FILE (CSV FORMAT)

--To Check the order items records
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT product_id) AS unique_products,
    COUNT(DISTINCT seller_id) AS unique_sellers
FROM order_items;


--To Check the date format
SELECT
    MIN(shipping_limit_date) AS first_purchase,
    MAX(shipping_limit_date) AS last_purchase
FROM order_items;


--To Check for missing dates
SELECT
    COUNT(*) AS total_records,
    SUM(CASE
        WHEN shipping_limit_date IS NULL
        THEN 1 ELSE 0
    END) AS missing_dates
FROM order_items;


--To Check for duplicate item records
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id || '-' || order_item_id) AS unique_item_records
FROM order_items;


--Check whether every order item has a matching order
SELECT
    COUNT(*) AS unmatched_order_items
FROM order_items oi
LEFT JOIN orders_clean o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;


--we will further examine the price column to identify missing or invalid values.
SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS missing_prices,
    SUM(CASE WHEN price <= 0 THEN 1 ELSE 0 END) AS zero_or_negative_prices
FROM order_items;


--Freight values check
SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN freight_value IS NULL THEN 1 ELSE 0 END) AS missing_freight,
    SUM(CASE WHEN freight_value < 0 THEN 1 ELSE 0 END) AS negative_freight
FROM order_items;

	 
	 
-- WE WILL PROCEED TO IMPORTING AND CLEANING THE 'ORDER REVIEWS' DATASET FILE (CSV FORMAT).

--To Review data overview
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT review_id) AS unique_reviews,
    COUNT(DISTINCT order_id) AS unique_orders_reviewed
FROM reviews;

--To Check duplicate review IDs, this will show us whether some review IDs have multiple records.
SELECT
    review_id,
    COUNT(*) AS occurrences
FROM reviews
GROUP BY review_id
HAVING COUNT(*) > 1
ORDER BY occurrences DESC
LIMIT 10;


--We will check whether those duplicate review IDs also have duplicate order IDs
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT review_id || '-' || order_id) AS unique_review_order_pairs
FROM reviews;



--To Check the review score distribution rates
SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM reviews
GROUP BY review_score
ORDER BY review_score DESC;



--To Check whether every review is linked to an existing order
SELECT
    COUNT(*) AS unmatched_reviews
FROM reviews r
LEFT JOIN orders_clean o
    ON r.order_id = o.order_id
WHERE o.order_id IS NULL;



-- WE WILL PROCEED TO IMPORTING AND CLEANING THE 'PRODUCT' DATASET FILE (CSV FORMAT).

--To Check product records
SELECT
    COUNT(*) AS total_products,
    COUNT(DISTINCT product_id) AS unique_products
FROM products;


--Check product categories
SELECT
    COUNT(DISTINCT product_category_name) AS unique_categories
FROM products;


--To Check unmatched products
SELECT
    COUNT(*) AS unmatched_products
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;


-- WE WILL PROCEED TO IMPORTING AND CLEANING THE 'PRODUCT CATEGORY TRANSLATION' DATASET FILE (CSV FORMAT).

--To confirm the number of category translations and whether the original and English category names are unique.
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT product_category_name) AS unique_original_categories,
    COUNT(DISTINCT product_category_name_english) AS unique_english_categories
FROM category_translation;
  
--Since we want our products to be indentified in english for better understanding, 
--we will create a new table to link the english names to product_id

CREATE TABLE product_clean AS
SELECT p.product_id, p.product_category_name, pr.product_category_name_english
FROM products p
LEFT JOIN category_translation pr
	ON p.product_category_name = pr.product_category_name;
	
--To Check products without sales.
SELECT
    COUNT(*) AS unmatched_products
FROM product_clean pc
LEFT JOIN order_items orr
    ON pc.product_id = orr.product_id
WHERE orr.product_id IS NULL;

--Data inspection, validation and preparation completed.