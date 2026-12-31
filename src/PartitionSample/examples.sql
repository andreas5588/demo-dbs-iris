-- Queries to try in the namespace Partition_SAMPLE, over JDBC or ODBC. Not run by the image build.

-- which tables are partitioned, and by what
SELECT TABLE_NAME, IS_PARTITIONED FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'PartitionDemo'
GO
SELECT TABLE_NAME, PARTITION_KEY_LEVEL, PARTITION_KEY_COLUMN, PARTITION_KEY_TYPE, PARTITION_KEY_INTERVAL, PARTITION_KEY_GRANULARITY
FROM INFORMATION_SCHEMA.TABLE_PARTITION_KEY WHERE TABLE_SCHEMA = 'PartitionDemo'
GO

-- every partition with its rows, size and database: 2023 of SalesByRange is in PARTITION_ARCHIVE.
-- IRIS declares ESTIMATED_SIZE_MB as BIGINT but returns values like 0.23, the CAST keeps drivers from cutting them to 0
SELECT TABLE_NAME, PARTITION_ID, ROW_COUNT, CAST(ESTIMATED_SIZE_MB AS NUMERIC(10,2)) AS SizeMB, LOCATION
FROM INFORMATION_SCHEMA.TABLE_PARTITIONS WHERE TABLE_SCHEMA = 'PartitionDemo'
GO
SELECT TABLE_NAME, RULE_DESCRIPTION, ROW_COUNT, TARGET_LOCATION
FROM INFORMATION_SCHEMA.TABLE_PARTITION_MAPPINGS WHERE TABLE_SCHEMA = 'PartitionDemo'
GO

-- partition pruning: compare the two plans. The first one says "Partition pruning" and costs less.
EXPLAIN SELECT SUM(Amount) FROM PartitionDemo.SalesByRange WHERE SaleDate BETWEEN '2024-02-01' AND '2024-02-29'
GO
EXPLAIN SELECT SUM(Amount) FROM PartitionDemo.SalesPlain WHERE SaleDate BETWEEN '2024-02-01' AND '2024-02-29'
GO

-- one query over both databases
SELECT YEAR(SaleDate) AS SaleYear, COUNT(*) AS Sales, SUM(Amount) AS Total
FROM PartitionDemo.SalesByRange GROUP BY YEAR(SaleDate)
GO

-- a new quarter gets its partition with the first row
INSERT INTO PartitionDemo.SalesByRange (SaleNo, SaleDate, Region, CustomerNo, Amount) VALUES (100001, '2026-01-15', 'North', 1, 9.99)
GO
SELECT PARTITION_ID, ROW_COUNT FROM INFORMATION_SCHEMA.TABLE_PARTITIONS WHERE TABLE_NAME = 'SalesByRange' AND PARTITION_ID LIKE '2026%'
GO
ALTER TABLE PartitionDemo.SalesByRange DROP PARTITION BETWEEN '2026-01-01' AND '2026-03-31'
GO

-- dropping a partition removes its rows at once, without journaling and triggers. The INSERT brings them back.
ALTER TABLE PartitionDemo.SalesByList DROP PARTITION ID 'West'
GO
SELECT Region, COUNT(*) AS Sales FROM PartitionDemo.SalesByList GROUP BY Region
GO
INSERT INTO PartitionDemo.SalesByList (SaleNo, SaleDate, Region, CustomerNo, Amount)
SELECT SaleNo, SaleDate, Region, CustomerNo, Amount FROM PartitionDemo.SalesPlain WHERE MOD(SaleNo, 10) < 2 AND Region = 'West'
GO
