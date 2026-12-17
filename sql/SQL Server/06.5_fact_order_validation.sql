-- Validation
---> Full Table
SELECT *
FROM
	fact_orders;

---> Total Records (Should equal 541,909)
SELECT COUNT(*) AS total_records
FROM
	fact_orders;

---> Signed Quantity
SELECT
	SUM(quantity) AS total_quantity
FROM
	fact_orders;

---> Signed Transaction Values
SELECT
	SUM(transaction_value) AS total
FROM
	fact_orders;

---> Sales Transaction Lines
SELECT
	COUNT(transaction_type) AS number_sales
FROM
	fact_orders
WHERE transaction_type = 'Sale';

---> Cancelled Lines
SELECT
	COUNT(transaction_type) AS total_cancellations
FROM
	fact_orders
WHERE transaction_type = 'Cancellation';

---> Other Transactions
SELECT
	COUNT(transaction_type) AS total_other
FROM
	fact_orders
WHERE transaction_type NOT IN ('Sale', 'Cancellation');

---> Customer Key 0 (NULL Customer IDs)
SELECT
	COUNT(customer_key) AS unidentified_customers
FROM
	fact_orders
WHERE customer_key = 0;

---> fact_orders VS dim_products: Unmatched product keys
SELECT product_id
FROM fact_orders

EXCEPT

SELECT product_id
FROM dim_products;

---> fact_orders VS dim_date: Unmatched date keys
SELECT order_date
FROM fact_orders

EXCEPT

SELECT full_date
FROM dim_date;

---> fact_orders VS dim_customers: Unmatched customer keys
SELECT customer_key
FROM fact_orders

EXCEPT

SELECT customer_key
FROM dim_customers;

---> Final Check: Full Join of Fact and Dim tables

SELECT
	*
FROM
	fact_orders f 
	INNER JOIN dim_customers c ON c.customer_key = f.customer_key
	INNER JOIN dim_date d ON d.full_date = f.order_date
	INNER JOIN dim_products p ON p.product_id = f.product_id;

SELECT 
	COUNT(*) AS total_records,
	SUM(quantity) AS quantity_sum,
	SUM(transaction_value) AS sum_value
FROM
	fact_orders f 
	INNER JOIN dim_customers c ON c.customer_key = f.customer_key
	INNER JOIN dim_date d ON d.full_date = f.order_date
	INNER JOIN dim_products p ON p.product_id = f.product_id;

