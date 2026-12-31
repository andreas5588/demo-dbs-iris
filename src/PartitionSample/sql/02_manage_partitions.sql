-- Works on whole partitions of the tables from 01_schema.sql, then gathers statistics.

USE DATABASE Partition_SAMPLE
GO

-- the year 2023 goes to its own database, queries on the table do not notice
ALTER TABLE PartitionDemo.SalesByRange MOVE PARTITION BETWEEN '2023-01-01' AND '2023-12-31' TO "PARTITION_ARCHIVE"
GO

-- a table that already has rows gets a partition key
ALTER TABLE PartitionDemo.SalesConverted CONVERT PARTITION BY RANGE (saledate) INTERVAL 1 YEAR
GO

TUNE TABLE PartitionDemo.SalesPlain
GO
TUNE TABLE PartitionDemo.SalesByRange
GO
TUNE TABLE PartitionDemo.SalesByList
GO
TUNE TABLE PartitionDemo.SalesByHash
GO
TUNE TABLE PartitionDemo.SalesByRegionYear
GO
TUNE TABLE PartitionDemo.SalesConverted
GO
