-- Initial table creation --
USE Supply_Chain;

DROP TABLE IF EXISTS dim_customers;

CREATE TABLE dim_customers (
	customer_key INT PRIMARY KEY IDENTITY(1,1),
	customer_id VARCHAR(15) UNIQUE, 
	customer_status VARCHAR(15) NOT NULL
);
-- Creating Table with Surrogate Key 
--- And Value for NULL customer IDs
SET IDENTITY_INSERT dim_customers ON;

INSERT INTO dim_customers (customer_key,customer_id, customer_status)
VALUES (0, NULL, 'Unidentified')

SET IDENTITY_INSERT dim_customers OFF;

-- Add Data from stg_orders
INSERT INTO dim_customers (customer_id, customer_status)
SELECT
	DISTINCT customer_id, 
	customer_status
FROM 
	stg_orders
WHERE customer_status = 'Identified';

-- Validation
--- stage identified vs dim identified
SELECT 
	COUNT(DISTINCT s.customer_id) AS stage_records,
	COUNT(DISTINCT c.customer_id) AS dim_records
FROM stg_orders s
LEFT JOIN dim_customers c ON c.customer_id = s.customer_id;


--- No Unique values between tables 
---- (minus surrogate value)
SELECT customer_id
FROM stg_orders
EXCEPT
SELECT customer_id
FROM dim_customers;