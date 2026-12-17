-- Initial Table Creation --
USE Supply_Chain;

DROP TABLE IF EXISTS fact_orders;

CREATE TABLE fact_orders (
	transaction_key				INT IDENTITY(1,1) PRIMARY KEY,
	order_id					VARCHAR(20), 
	product_id					VARCHAR(15),
	customer_key				INT,
	order_date					DATE,
	quantity					INT,
	unit_price					DECIMAL(8, 3),
	transaction_value			DECIMAL(19, 3),
	transaction_type			VARCHAR(30),
	country						VARCHAR(30), 
	missing_description_flag	BIT
);

-- Data Insertion
INSERT INTO fact_orders (
	order_id, 
	product_id, 
	customer_key, 
	order_date,
	quantity, 
	unit_price, 
	transaction_value, 
	transaction_type, 
	country, 
	missing_description_flag
)
SELECT
	order_id, 
	product_id, 
	COALESCE(customer_key, 0), 
	CAST(invoice_date AS DATE) AS order_date, 
	quantity, 
	unit_price,
	transaction_value,
	transaction_type,
	country,
	missing_description_flag
FROM 
	stg_orders s 
	LEFT JOIN dim_customers c ON c.customer_id = s.customer_id;


