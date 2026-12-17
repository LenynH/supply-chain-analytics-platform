USE master;
GO

IF DB_ID('Supply_Chain') IS NULL
BEGIN
	CREATE DATABASE Supply_Chain;
END;
GO

USE Supply_Chain;
GO

DROP TABLE IF EXISTS raw_online_retail;

CREATE TABLE raw_online_retail (
	invoice_no	VARCHAR(20),
	stock_no	VARCHAR(15),
	description	VARCHAR(50),
	quantity	VARCHAR(25),
	invoice_date VARCHAR(20),
	unit_price	VARCHAR(20),
	customer_id	VARCHAR(15),
	country		VARCHAR(30)
);

BULK INSERT raw_online_retail
FROM 'C:\Users\lenyn\OneDrive\Desktop\GitHub\supply-chain-analytics-platform\data\Online Retail - Cleaned.csv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', KEEPNULLS);

ALTER TABLE raw_online_retail
ALTER COLUMN quantity INT;

ALTER TABLE raw_online_retail
ALTER COLUMN invoice_date DATETIME2(0);

ALTER TABLE raw_online_retail
ALTER COLUMN unit_price DECIMAL(8,3);