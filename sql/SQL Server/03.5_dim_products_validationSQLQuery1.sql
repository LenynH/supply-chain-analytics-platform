-- Total Records (Should equal 3958)
SELECT 
	COUNT(*) AS total_rows
FROM 
	dim_products;

-- Product IDs with more than one occurrence 
--- (Should be 0)
SELECT 
	product_id, 
	COUNT(product_id) AS occurrences
FROM
	dim_products
GROUP BY product_id
HAVING COUNT(product_id) > 1;


-- NULL Product Descriptions (Should be 0)
SELECT
	product_description
FROM 
	dim_products
WHERE 
	product_description IS NULL;

-- Staging Product IDs vs Dim Product IDs 
--- (Nothing should be missing from staging) 
SELECT 
	product_id 
FROM
	stg_orders
EXCEPT
SELECT
	product_id
FROM
	dim_products;


-- Number of Unknown Products
SELECT
	COUNT(product_description) AS total_unknown
FROM 
	dim_products
WHERE 
	product_description = 'Unknown Product';