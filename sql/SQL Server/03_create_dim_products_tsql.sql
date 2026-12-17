-- Initial table creation --
USE Supply_Chain;

DROP TABLE IF EXISTS dim_products;

WITH unique_products AS (
	SELECT
		DISTINCT product_id
	FROM
		stg_orders),
ranked_products AS (
	SELECT 
		*, 
		ROW_NUMBER() OVER(PARTITION BY product_id ORDER BY description_frequency DESC, product_name) AS rank
	FROM (
	SELECT
		product_id,
		product_name,
		COUNT(*) AS description_frequency
	FROM
		stg_orders
	WHERE product_name IS NOT NULL AND transaction_type = 'Sale'
	GROUP BY 
		product_id, product_name) AS descriptions
)
SELECT 
	u.product_id, 
	COALESCE(product_name, 'UNKNOWN PRODUCT') AS product_description
INTO dim_products 
FROM unique_products u
Left JOIN ranked_products r ON r.product_id = u.product_id AND r.rank = 1;

