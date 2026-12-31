-- Partition_SAMPLE: the same generated sales rows, stored with every kind of table partitioning.
-- Statements are separated by GO; SQLTools.Utils:RunDDL runs this file.
-- Needs IRIS 2026.1 or later. Table partitioning is still an experimental feature there.

-- A database without a namespace of its own. It takes the old partitions, see 02_manage_partitions.sql.
CREATE DATABASE FILE "PARTITION_ARCHIVE" ON DIRECTORY '/usr/irissys/mgr/PARTITION_ARCHIVE'
GO
USE DATABASE Partition_SAMPLE
GO

-- ---------------------------------------------------------------- not partitioned, to compare with
-- 100,000 rows, evenly spread over the years 2023 to 2025
CREATE TABLE PartitionDemo.SalesPlain (
  SaleNo INTEGER NOT NULL,
  SaleDate DATE NOT NULL,
  Region VARCHAR(10) COLLATE %EXACT NOT NULL,
  CustomerNo INTEGER NOT NULL,
  Amount NUMERIC(10,2) NOT NULL)
GO
CREATE PROCEDURE PartitionDemo.FillSalesPlain(IN numRows INTEGER)
  LANGUAGE OBJECTSCRIPT
  {
    set stmt=##class(%SQL.Statement).%New()
    set sc=stmt.%Prepare("INSERT INTO PartitionDemo.SalesPlain (SaleNo, SaleDate, Region, CustomerNo, Amount) VALUES (?,?,?,?,?)")
    if $system.Status.IsError(sc) { set %sqlcontext.%SQLCODE=-400,%sqlcontext.%Message=$system.Status.GetErrorText(sc) quit }
    set first=$zdateh("2023-01-01",3),days=$zdateh("2026-01-01",3)-first
    for i=1:1:numRows {
      set rs=stmt.%Execute(i,first+((i-1)*days\numRows),$listget($listbuild("North","South","East","West"),i#4+1),i*7919#1000+1,i*37#50000/100+1)
      if rs.%SQLCODE<0 { set %sqlcontext.%SQLCODE=rs.%SQLCODE,%sqlcontext.%Message=rs.%Message quit }
    }
  }
GO
CALL PartitionDemo.FillSalesPlain(100000)
GO

-- ---------------------------------------------------------------- RANGE: one partition per quarter
CREATE TABLE PartitionDemo.SalesByRange (
  SaleNo INTEGER NOT NULL,
  SaleDate DATE NOT NULL,
  Region VARCHAR(10) COLLATE %EXACT NOT NULL,
  CustomerNo INTEGER NOT NULL,
  Amount NUMERIC(10,2) NOT NULL)
PARTITION BY RANGE (SaleDate) INTERVAL 3 MONTHS
GO
INSERT INTO PartitionDemo.SalesByRange (SaleNo, SaleDate, Region, CustomerNo, Amount)
SELECT SaleNo, SaleDate, Region, CustomerNo, Amount FROM PartitionDemo.SalesPlain
GO

-- ---------------------------------------------------------------- LIST: one partition per region
CREATE TABLE PartitionDemo.SalesByList (
  SaleNo INTEGER NOT NULL,
  SaleDate DATE NOT NULL,
  Region VARCHAR(10) COLLATE %EXACT NOT NULL,
  CustomerNo INTEGER NOT NULL,
  Amount NUMERIC(10,2) NOT NULL)
PARTITION BY LIST (Region)
GO
INSERT INTO PartitionDemo.SalesByList (SaleNo, SaleDate, Region, CustomerNo, Amount)
SELECT SaleNo, SaleDate, Region, CustomerNo, Amount FROM PartitionDemo.SalesPlain WHERE MOD(SaleNo, 10) < 2
GO

-- ---------------------------------------------------------------- HASH: a fixed number of partitions
CREATE TABLE PartitionDemo.SalesByHash (
  SaleNo INTEGER NOT NULL,
  SaleDate DATE NOT NULL,
  Region VARCHAR(10) COLLATE %EXACT NOT NULL,
  CustomerNo INTEGER NOT NULL,
  Amount NUMERIC(10,2) NOT NULL)
PARTITION BY HASH (CustomerNo) IN 4 PARTITIONS
GO
INSERT INTO PartitionDemo.SalesByHash (SaleNo, SaleDate, Region, CustomerNo, Amount)
SELECT SaleNo, SaleDate, Region, CustomerNo, Amount FROM PartitionDemo.SalesPlain WHERE MOD(SaleNo, 10) < 2
GO

-- ---------------------------------------------------------------- two levels: region, then year
CREATE TABLE PartitionDemo.SalesByRegionYear (
  SaleNo INTEGER NOT NULL,
  SaleDate DATE NOT NULL,
  Region VARCHAR(10) COLLATE %EXACT NOT NULL,
  CustomerNo INTEGER NOT NULL,
  Amount NUMERIC(10,2) NOT NULL)
PARTITION BY LIST (Region), RANGE (SaleDate) INTERVAL 1 YEAR
GO
INSERT INTO PartitionDemo.SalesByRegionYear (SaleNo, SaleDate, Region, CustomerNo, Amount)
SELECT SaleNo, SaleDate, Region, CustomerNo, Amount FROM PartitionDemo.SalesPlain WHERE MOD(SaleNo, 10) < 2
GO

-- ---------------------------------------------------------------- converted later, see 02_manage_partitions.sql
-- the partition key is in lower case on purpose: with an upper case letter in it the conversion fails (known issue)
CREATE TABLE PartitionDemo.SalesConverted (
  saleno INTEGER NOT NULL,
  saledate DATE NOT NULL,
  amount NUMERIC(10,2) NOT NULL)
GO
INSERT INTO PartitionDemo.SalesConverted (saleno, saledate, amount)
SELECT SaleNo, SaleDate, Amount FROM PartitionDemo.SalesPlain WHERE MOD(SaleNo, 10) < 2
GO
