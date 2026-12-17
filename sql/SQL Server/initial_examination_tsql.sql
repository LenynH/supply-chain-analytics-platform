	-- Initial Data Examination --
-- Examine Sample Records
SELECT TOP(100) *
FROM
	raw_online_retail;

-- Examine Column Definitions
SELECT 
	COLUMN_NAME, 
	DATA_TYPE, 
	CHARACTER_MAXIMUM_LENGTH, 
	NUMERIC_PRECISION,
	NUMERIC_SCALE
FROM
	INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'raw_online_retail';

-- Import Validation
SELECT
    COUNT(*) AS total_records,
    MIN(invoice_date) AS earliest_date,
    MAX(invoice_date) AS latest_date,

    SUM(CASE
        WHEN NULLIF(TRIM(customer_id), '') IS NULL
        THEN 1 ELSE 0
    END) AS missing_customer_ids,

    SUM(CASE
        WHEN NULLIF(TRIM(description), '') IS NULL
        THEN 1 ELSE 0
    END) AS missing_descriptions,

    SUM(CASE
        WHEN quantity < 0
        THEN 1 ELSE 0
    END) AS negative_quantities,

    SUM(quantity * unit_price) AS total_transaction_value
FROM raw_online_retail;

-- Transaction Anomalies
SELECT
    SUM(CASE WHEN quantity < 0
        THEN 1 ELSE 0 END) AS negative_quantities,

    SUM(CASE WHEN quantity = 0
        THEN 1 ELSE 0 END) AS zero_quantities,

    SUM(CASE WHEN unit_price < 0
        THEN 1 ELSE 0 END) AS negative_prices,

    SUM(CASE WHEN unit_price = 0
        THEN 1 ELSE 0 END) AS zero_prices,

    SUM(CASE WHEN invoice_no LIKE 'C%'
        THEN 1 ELSE 0 END) AS cancellation_lines -- Invoice Numbers begin with 'C' to designate cancellations.
FROM raw_online_retail;

-- Missing Customer ID Impact
SELECT
    CASE
        WHEN NULLIF(TRIM(customer_id), '') IS NULL
            THEN 'Unidentified'
        ELSE 'Identified'
    END AS customer_status,

    COUNT(*) AS transaction_lines,
    COUNT(DISTINCT invoice_no) AS total_orders,
    SUM(quantity) AS total_units,
    SUM(quantity * unit_price) AS transaction_value

FROM raw_online_retail
WHERE quantity > 0
    AND unit_price > 0

GROUP BY
    CASE
        WHEN NULLIF(TRIM(customer_id), '') IS NULL
            THEN 'Unidentified'
        ELSE 'Identified'
    END;