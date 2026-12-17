-- Initial table creation --
USE Supply_Chain;

DROP TABLE IF EXISTS dim_date;

SET LANGUAGE us_english;
SET DATEFIRST 1;

-- Table creation
CREATE TABLE dim_date (
    full_date DATE PRIMARY KEY,
    year INT NOT NULL,
    quarter INT NOT NULL,
    month INT NOT NULL,
    month_name VARCHAR(10) NOT NULL,
    day INT NOT NULL,
    day_name VARCHAR(10) NOT NULL,
    is_weekend BIT NOT NULL
);

-- Establish dynamic date boundaries
DECLARE @min_date DATE;
DECLARE @max_date DATE;

SELECT
    @min_date = CAST(MIN(invoice_date) AS DATE),
    @max_date = CAST(MAX(invoice_date) AS DATE)
FROM stg_orders;

-- Generate continuous calendar
WITH date_sequence AS (
    -- Anchor member
    SELECT @min_date AS full_date
    WHERE @min_date IS NOT NULL

    UNION ALL

    -- Recursive member
    SELECT DATEADD(DAY, 1, full_date)
    FROM date_sequence
    WHERE full_date < @max_date
)

-- Populate date dimension
INSERT INTO dim_date (
    full_date,
    year,
    quarter,
    month,
    month_name,
    day,
    day_name,
    is_weekend
)
SELECT
    full_date,
    YEAR(full_date),
    DATEPART(QUARTER, full_date),
    MONTH(full_date),
    DATENAME(MONTH, full_date),
    DAY(full_date),
    DATENAME(WEEKDAY, full_date),
    CASE
        WHEN DATEPART(WEEKDAY, full_date) IN (6, 7)
            THEN 1
        ELSE 0
    END
FROM date_sequence
OPTION (MAXRECURSION 1000);

-- Validation
--- Full Table
SELECT *
FROM
    dim_date;

--- Earliest and Latest Dates
SELECT
    MIN(full_date) AS earliest_date,
    MAX(full_date) AS latest_date
FROM
    dim_date;

-- Duplicate Dates
SELECT
    full_date,
    COUNT(*) AS occurrences
FROM
    dim_date
GROUP BY full_date
HAVING COUNT(*) > 1;

-- Weekend VS Weekday
SELECT
    CASE
        WHEN is_weekend = 1 THEN 'Weekend'
        ELSE 'Weekday'
    END AS weekday_type,
    COUNT(*) AS occurrences
FROM dim_date
GROUP BY is_weekend;