-- Data Reconciliation
SELECT 
	'Raw' AS data_layer, 
	COUNT(*) AS total_records, 
	SUM(quantity) AS total_quantity,
	SUM(quantity * unit_price) AS transaction_value
FROM
	raw_online_retail
UNION ALL
SELECT
	'Staging',
	COUNT(*),
	SUM(quantity),
	SUM(transaction_value)
FROM
	stg_orders;

-- Transaction Classification
SELECT
	transaction_type,
	COUNT(*) AS transaction_lines, 
	COUNT(DISTINCT order_id) AS distinct_invoices, 
	SUM(quantity) AS total_quantity, 
	SUM(transaction_value) AS transaction_value
FROM	
	stg_orders
GROUP BY transaction_type
ORDER BY transaction_lines DESC;

-- Customer Identification
SELECT
	customer_status, 
	COUNT(*) AS transaction_lines, 
	COUNT(DISTINCT order_id) AS total_orders, 
	SUM(quantity) AS units_sold, 
	SUM(transaction_value) AS sales_value
FROM
	stg_orders
WHERE
	transaction_type = 'Sale'
GROUP BY customer_status;