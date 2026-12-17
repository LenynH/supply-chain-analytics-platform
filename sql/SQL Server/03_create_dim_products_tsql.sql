-- Initial table creation --
USE Supply_Chain;

DROP TABLE IF EXISTS dim_products;

CREATE TABLE dim_products (
    product_id VARCHAR(15) PRIMARY KEY,
    product_description VARCHAR(50) NOT NULL
);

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
INSERT INTO dim_products(product_id, product_description)
SELECT 
	u.product_id, 
	COALESCE(product_name, 'UNKNOWN PRODUCT') AS product_description
FROM unique_products u
Left JOIN ranked_products r ON r.product_id = u.product_id AND r.rank = 1;

