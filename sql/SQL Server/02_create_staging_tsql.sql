USE Supply_Chain;

DROP TABLE IF EXISTS stg_orders;

SELECT
    invoice_no AS order_id,
    stock_no AS product_id,
    NULLIF(TRIM(description), '') AS product_name,
    quantity,
    unit_price,
    quantity * unit_price AS transaction_value,
    invoice_date,
    NULLIF(TRIM(customer_id), '') AS customer_id,
    country,

    CASE
        WHEN invoice_no LIKE 'C%'
            THEN 'Cancellation'
        WHEN quantity > 0 AND unit_price > 0
            THEN 'Sale'
        WHEN quantity < 0 AND unit_price > 0
            THEN 'Potential Return or Reversal'
        ELSE 'Other Transaction'
    END AS transaction_type,

    CASE
        WHEN NULLIF(TRIM(customer_id), '') IS NULL
            THEN 'Unidentified'
        ELSE 'Identified'
    END AS customer_status,

    CASE
        WHEN NULLIF(TRIM(description), '') IS NULL
            THEN 1
        ELSE 0
    END AS missing_description_flag

INTO stg_orders
FROM raw_online_retail;