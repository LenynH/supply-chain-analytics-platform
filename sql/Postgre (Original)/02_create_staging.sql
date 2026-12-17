DROP TABLE IF EXISTS stg_orders;

CREATE TABLE stg_orders AS
SELECT
	invoice_no AS order_id,
	stock_code AS product_id,
	description AS product_name,
	quantity,
	unit_price,
	quantity * unit_price AS total_revenue,
	invoice_date,
	customer_id,
	country
FROM
	raw_online_retail
WHERE	
	quantity > 0
	AND description IS NOT NULL
	AND customer_id IS NOT NULL;