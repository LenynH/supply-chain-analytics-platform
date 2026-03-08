	-- Initial Data Examination --
-- Total Rows --
SELECT
	COUNT(*) AS TOTAL_ROWS
FROM
	RAW_ONLINE_TABLE;

-- First 10 Rows --
SELECT
	*
FROM
	RAW_ONLINE_TABLE
LIMIT
	10;

-- Oldest and Newest Dates --
SELECT
	MIN(INVOICE_DATE) AS MIN_DATE,
	MAX(INVOICE_DATE) AS MAX_DATE
FROM
	RAW_ONLINE_TABLE;

-- NULLS in description column --
SELECT
	COUNT(*) AS NULL_DESCRIPTIONS
FROM
	RAW_ONLINE_TABLE
WHERE
	DESCRIPTION IS NULL;

-- Negative Order Quantities --
SELECT COUNT(*) AS negative_quantities
FROM
	raw_online_table
WHERE	
	quantity < 0;
