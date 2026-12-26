-- ScannerDemo: one table per finding of the SQL Scanner in SQL Data Lens.
-- T_* tables are built wrong on purpose, OK_* tables show the same thing done right.
-- What the scanner has to report is listed in ../expected-findings.json.
-- Statements are separated by GO; SQLTools.Utils:RunDDL runs this file.

USE DATABASE SCANNERDEMO
GO

-- ---------------------------------------------------------------- helper: numbers 1 to 1,048,576
CREATE TABLE ScannerDemo.Numbers (N INTEGER NOT NULL PRIMARY KEY)
GO
INSERT INTO ScannerDemo.Numbers (N) VALUES (1)
GO
CREATE PROCEDURE ScannerDemo.FillNumbers()
  LANGUAGE OBJECTSCRIPT
  {
    for i=0:1:19 {
      set rs=##class(%SQL.Statement).%ExecDirect(,"INSERT INTO ScannerDemo.Numbers (N) SELECT N+"_(2**i)_" FROM ScannerDemo.Numbers")
      if rs.%SQLCODE<0 { set %sqlcontext.%SQLCODE=rs.%SQLCODE,%sqlcontext.%Message=rs.%Message quit }
    }
  }
GO
CALL ScannerDemo.FillNumbers()
GO

-- ---------------------------------------------------------------- tables others point to
CREATE TABLE ScannerDemo.OK_CUSTOMER (
  CustomerNo INTEGER NOT NULL PRIMARY KEY,
  CustomerName VARCHAR(50) NOT NULL)
GO
INSERT INTO ScannerDemo.OK_CUSTOMER (CustomerNo, CustomerName)
SELECT N, 'Customer ' || N FROM ScannerDemo.Numbers WHERE N <= 1000
GO
CREATE TABLE ScannerDemo.OK_ORDER (
  OrderYear INTEGER NOT NULL,
  OrderNo INTEGER NOT NULL,
  OrderText VARCHAR(50),
  CONSTRAINT PK_OK_ORDER PRIMARY KEY (OrderYear, OrderNo))
GO
INSERT INTO ScannerDemo.OK_ORDER (OrderYear, OrderNo, OrderText)
SELECT 2020 + MOD(N, 5), N, 'Order ' || N FROM ScannerDemo.Numbers WHERE N <= 1000
GO

-- ---------------------------------------------------------------- foreign keys
-- C-STR-01: deleting a customer reads the whole table
CREATE TABLE ScannerDemo.T_MISSING_FK_IDX (
  InvoiceNo INTEGER NOT NULL PRIMARY KEY,
  InvoiceCustomer INTEGER NOT NULL,
  CONSTRAINT FK_MISSING_IDX FOREIGN KEY (InvoiceCustomer) REFERENCES ScannerDemo.OK_CUSTOMER (CustomerNo))
GO
INSERT INTO ScannerDemo.T_MISSING_FK_IDX (InvoiceNo, InvoiceCustomer)
SELECT N, 1 + MOD(N, 1000) FROM ScannerDemo.Numbers WHERE N <= 5000
GO
CREATE TABLE ScannerDemo.OK_FK_IDX (
  InvoiceNo INTEGER NOT NULL PRIMARY KEY,
  InvoiceCustomer INTEGER NOT NULL,
  CONSTRAINT FK_WITH_IDX FOREIGN KEY (InvoiceCustomer) REFERENCES ScannerDemo.OK_CUSTOMER (CustomerNo))
GO
CREATE INDEX IX_OK_FK_IDX ON ScannerDemo.OK_FK_IDX (InvoiceCustomer)
GO
INSERT INTO ScannerDemo.OK_FK_IDX (InvoiceNo, InvoiceCustomer)
SELECT N, 1 + MOD(N, 1000) FROM ScannerDemo.Numbers WHERE N <= 5000
GO
-- C-STR-04: text on one side, a number on the other
CREATE TABLE ScannerDemo.T_FK_TYPE_MISMATCH (
  NoteNo INTEGER NOT NULL PRIMARY KEY,
  NoteCustomer VARCHAR(20) NOT NULL,
  CONSTRAINT FK_TYPE_MISMATCH FOREIGN KEY (NoteCustomer) REFERENCES ScannerDemo.OK_CUSTOMER (CustomerNo))
GO
CREATE INDEX IX_FK_TYPE_MISMATCH ON ScannerDemo.T_FK_TYPE_MISMATCH (NoteCustomer)
GO
INSERT INTO ScannerDemo.T_FK_TYPE_MISMATCH (NoteNo, NoteCustomer)
SELECT N, N FROM ScannerDemo.Numbers WHERE N <= 1000
GO
-- C-STR-07: if OrderNo is empty, OrderYear is not checked either
CREATE TABLE ScannerDemo.T_FK_NULLABLE_PART (
  ItemNo INTEGER NOT NULL PRIMARY KEY,
  ItemYear INTEGER NOT NULL,
  ItemOrder INTEGER,
  CONSTRAINT FK_NULLABLE_PART FOREIGN KEY (ItemYear, ItemOrder) REFERENCES ScannerDemo.OK_ORDER (OrderYear, OrderNo))
GO
CREATE INDEX IX_FK_NULLABLE_PART ON ScannerDemo.T_FK_NULLABLE_PART (ItemYear, ItemOrder)
GO
INSERT INTO ScannerDemo.T_FK_NULLABLE_PART (ItemNo, ItemYear, ItemOrder)
SELECT N, 2020 + MOD(N, 5), N FROM ScannerDemo.Numbers WHERE N <= 1000
GO
-- C-STR-08: the same foreign key twice
CREATE TABLE ScannerDemo.T_FK_DUPLICATE (
  CallNo INTEGER NOT NULL PRIMARY KEY,
  CallCustomer INTEGER NOT NULL,
  CONSTRAINT FK_DUPLICATE_A FOREIGN KEY (CallCustomer) REFERENCES ScannerDemo.OK_CUSTOMER (CustomerNo),
  CONSTRAINT FK_DUPLICATE_B FOREIGN KEY (CallCustomer) REFERENCES ScannerDemo.OK_CUSTOMER (CustomerNo))
GO
CREATE INDEX IX_FK_DUPLICATE ON ScannerDemo.T_FK_DUPLICATE (CallCustomer)
GO
INSERT INTO ScannerDemo.T_FK_DUPLICATE (CallNo, CallCustomer)
SELECT N, N FROM ScannerDemo.Numbers WHERE N <= 1000
GO

-- ---------------------------------------------------------------- index structure
-- C-STR-02: every search IX_REDUNDANT_SHORT can do, IX_REDUNDANT_LONG can do as well
CREATE TABLE ScannerDemo.T_REDUNDANT_IDX (
  Id INTEGER NOT NULL PRIMARY KEY, City INTEGER, Street INTEGER)
GO
CREATE INDEX IX_REDUNDANT_SHORT ON ScannerDemo.T_REDUNDANT_IDX (City)
GO
CREATE INDEX IX_REDUNDANT_LONG ON ScannerDemo.T_REDUNDANT_IDX (City, Street)
GO
INSERT INTO ScannerDemo.T_REDUNDANT_IDX (Id, City, Street)
SELECT N, MOD(N, 500), N FROM ScannerDemo.Numbers WHERE N <= 1000
GO
CREATE TABLE ScannerDemo.OK_DISTINCT_IDX (
  Id INTEGER NOT NULL PRIMARY KEY, City INTEGER, Street INTEGER)
GO
CREATE INDEX IX_DISTINCT_CITY ON ScannerDemo.OK_DISTINCT_IDX (City)
GO
CREATE INDEX IX_DISTINCT_STREET ON ScannerDemo.OK_DISTINCT_IDX (Street, City)
GO
INSERT INTO ScannerDemo.OK_DISTINCT_IDX (Id, City, Street)
SELECT N, MOD(N, 500), N FROM ScannerDemo.Numbers WHERE N <= 1000
GO
-- C-STR-05: seven columns in one index
CREATE TABLE ScannerDemo.T_WIDE_IDX (
  Id INTEGER NOT NULL PRIMARY KEY,
  C1 INTEGER, C2 INTEGER, C3 INTEGER, C4 INTEGER, C5 INTEGER, C6 INTEGER, C7 INTEGER)
GO
CREATE INDEX IX_WIDE ON ScannerDemo.T_WIDE_IDX (C1, C2, C3, C4, C5, C6, C7)
GO
INSERT INTO ScannerDemo.T_WIDE_IDX (Id, C1, C2, C3, C4, C5, C6, C7)
SELECT N, N, N, N, N, N, N, N FROM ScannerDemo.Numbers WHERE N <= 1000
GO
-- C-STR-10: the type allows two values only. Without statistics (02_state.sql), otherwise C-IDX-01 decides
CREATE TABLE ScannerDemo.T_BOOLEAN_IDX (Id INTEGER NOT NULL PRIMARY KEY, IsActive BIT)
GO
CREATE INDEX IX_BOOLEAN ON ScannerDemo.T_BOOLEAN_IDX (IsActive)
GO
INSERT INTO ScannerDemo.T_BOOLEAN_IDX (Id, IsActive)
SELECT N, MOD(N, 2) FROM ScannerDemo.Numbers WHERE N <= 1000
GO
-- C-STR-11: two indexes that could be one
CREATE TABLE ScannerDemo.T_OVERLAPPING_IDX (
  Id INTEGER NOT NULL PRIMARY KEY, Region INTEGER, Seller INTEGER, Product INTEGER)
GO
CREATE INDEX IX_OVERLAPPING_A ON ScannerDemo.T_OVERLAPPING_IDX (Region, Seller)
GO
CREATE INDEX IX_OVERLAPPING_B ON ScannerDemo.T_OVERLAPPING_IDX (Region, Product)
GO
INSERT INTO ScannerDemo.T_OVERLAPPING_IDX (Id, Region, Seller, Product)
SELECT N, MOD(N, 500), N, N FROM ScannerDemo.Numbers WHERE N <= 1000
GO

-- ---------------------------------------------------------------- index types
-- C-IDX-01, C-DAT-01: 200,000 rows, 13 values, standard index
CREATE TABLE ScannerDemo.T_STANDARD_IDX_FEW_VALUES (Id INTEGER NOT NULL PRIMARY KEY, Status INTEGER)
GO
CREATE INDEX IX_FEW_VALUES ON ScannerDemo.T_STANDARD_IDX_FEW_VALUES (Status)
GO
INSERT INTO ScannerDemo.T_STANDARD_IDX_FEW_VALUES (Id, Status)
SELECT N, MOD(N, 13) FROM ScannerDemo.Numbers WHERE N <= 200000
GO
CREATE TABLE ScannerDemo.OK_BITMAP_FEW_VALUES (Id INTEGER NOT NULL PRIMARY KEY, Status INTEGER)
GO
CREATE BITMAP INDEX BM_FEW_VALUES ON ScannerDemo.OK_BITMAP_FEW_VALUES (Status)
GO
INSERT INTO ScannerDemo.OK_BITMAP_FEW_VALUES (Id, Status)
SELECT N, MOD(N, 13) FROM ScannerDemo.Numbers WHERE N <= 200000
GO
-- C-IDX-02, C-META-08, C-DAT-02: a bitmap for every single row
CREATE TABLE ScannerDemo.T_BITMAP_MANY_VALUES (Id INTEGER NOT NULL PRIMARY KEY, SerialNo INTEGER)
GO
CREATE BITMAP INDEX BM_MANY_VALUES ON ScannerDemo.T_BITMAP_MANY_VALUES (SerialNo)
GO
INSERT INTO ScannerDemo.T_BITMAP_MANY_VALUES (Id, SerialNo)
SELECT N, N FROM ScannerDemo.Numbers WHERE N <= 120000
GO
-- C-IDX-04: a bitslice index adds up, it cannot search
CREATE TABLE ScannerDemo.T_BITSLICE_SEARCHED (Id INTEGER NOT NULL PRIMARY KEY, Amount INTEGER)
GO
CREATE BITSLICE INDEX BS_SEARCHED ON ScannerDemo.T_BITSLICE_SEARCHED (Amount)
GO
INSERT INTO ScannerDemo.T_BITSLICE_SEARCHED (Id, Amount)
SELECT N, N FROM ScannerDemo.Numbers WHERE N <= 1000
GO
-- C-IDX-05, C-DAT-05: more than a million rows that are added up and searched by time span
CREATE TABLE ScannerDemo.T_COLUMNAR_CANDIDATE (
  Id INTEGER NOT NULL PRIMARY KEY, Amount NUMERIC(12,2), BookedAt TIMESTAMP)
GO
INSERT INTO ScannerDemo.T_COLUMNAR_CANDIDATE (Id, Amount, BookedAt)
SELECT N, N / 100, DATEADD('second', N, '2025-01-01 00:00:00') FROM ScannerDemo.Numbers
GO
-- C-IDX-06: the index is kept up to date, but the optimizer must not use it (see 02_state.sql)
CREATE TABLE ScannerDemo.T_IDX_NOT_SELECTABLE (Id INTEGER NOT NULL PRIMARY KEY, Code INTEGER)
GO
CREATE INDEX IX_NOT_SELECTABLE ON ScannerDemo.T_IDX_NOT_SELECTABLE (Code)
GO
INSERT INTO ScannerDemo.T_IDX_NOT_SELECTABLE (Id, Code)
SELECT N, N FROM ScannerDemo.Numbers WHERE N <= 1000
GO

-- C-META-10: binary data is stored row by row, a columnar index changes nothing
CREATE TABLE ScannerDemo.T_COLUMNAR_ON_BINARY (Id INTEGER NOT NULL PRIMARY KEY, Photo VARBINARY(100))
GO
CREATE COLUMNAR INDEX CX_ON_BINARY ON ScannerDemo.T_COLUMNAR_ON_BINARY (Photo)
GO

-- ---------------------------------------------------------------- statistics and storage
-- C-META-03: statistics from half a percent of the rows, and one value dominates (02_state.sql)
CREATE TABLE ScannerDemo.T_SMALL_SAMPLE (Id INTEGER NOT NULL PRIMARY KEY, Status INTEGER)
GO
INSERT INTO ScannerDemo.T_SMALL_SAMPLE (Id, Status)
SELECT N, CASE WHEN MOD(N, 10) = 0 THEN MOD(N, 70) ELSE 1 END FROM ScannerDemo.Numbers WHERE N <= 120000
GO
-- C-META-01: no statistics (02_state.sql leaves it out)
CREATE TABLE ScannerDemo.T_NEVER_TUNED (Id INTEGER NOT NULL PRIMARY KEY, Remark VARCHAR(50))
GO
INSERT INTO ScannerDemo.T_NEVER_TUNED (Id, Remark)
SELECT N, 'Remark ' || N FROM ScannerDemo.Numbers WHERE N <= 1000
GO
-- C-META-04: automatic statistics switched off (02_state.sql)
CREATE TABLE ScannerDemo.T_AUTO_STATS_OFF (Id INTEGER NOT NULL PRIMARY KEY, Remark VARCHAR(50))
GO
INSERT INTO ScannerDemo.T_AUTO_STATS_OFF (Id, Remark)
SELECT N, 'Remark ' || N FROM ScannerDemo.Numbers WHERE N <= 1000
GO
-- C-META-07: statistics claim 2,000 rows, the table is empty (02_state.sql)
CREATE TABLE ScannerDemo.T_STATS_BUT_NO_DATA (Id INTEGER NOT NULL PRIMARY KEY, Remark VARCHAR(50))
GO
INSERT INTO ScannerDemo.T_STATS_BUT_NO_DATA (Id, Remark)
SELECT N, 'Remark ' || N FROM ScannerDemo.Numbers WHERE N <= 2000
GO

-- ---------------------------------------------------------------- distribution of the data (deep scan)
-- C-DAT-03: 99 percent of the rows have the same value
CREATE TABLE ScannerDemo.T_DOMINANT_VALUE (Id INTEGER NOT NULL PRIMARY KEY, Country VARCHAR(5))
GO
CREATE INDEX IX_DOMINANT ON ScannerDemo.T_DOMINANT_VALUE (Country)
GO
INSERT INTO ScannerDemo.T_DOMINANT_VALUE (Id, Country)
SELECT N, CASE WHEN MOD(N, 100) = 0 THEN 'X' || MOD(N, 7) ELSE 'DE' END FROM ScannerDemo.Numbers WHERE N <= 120000
GO
-- C-DAT-04: two values when the statistics were gathered, 120,000 now (02_state.sql)
CREATE TABLE ScannerDemo.T_STALE_STATS (Id INTEGER NOT NULL PRIMARY KEY, Ticket INTEGER)
GO
CREATE INDEX IX_STALE_STATS ON ScannerDemo.T_STALE_STATS (Ticket)
GO
INSERT INTO ScannerDemo.T_STALE_STATS (Id, Ticket)
SELECT N, MOD(N, 2) FROM ScannerDemo.Numbers WHERE N <= 120000
GO
-- C-DAT-06: the index finds the rows, but each one is in another block
CREATE TABLE ScannerDemo.T_RANGE_WITHOUT_ORDER (Id INTEGER NOT NULL PRIMARY KEY, Price INTEGER)
GO
CREATE INDEX IX_WITHOUT_ORDER ON ScannerDemo.T_RANGE_WITHOUT_ORDER (Price)
GO
INSERT INTO ScannerDemo.T_RANGE_WITHOUT_ORDER (Id, Price)
SELECT N, MOD(N * 60013, 120011) FROM ScannerDemo.Numbers WHERE N <= 120000
GO
-- C-DAT-07: one text is almost too long for an index entry, a few characters more and INSERT fails
CREATE TABLE ScannerDemo.T_LONG_TEXT_IDX (Id INTEGER NOT NULL PRIMARY KEY, Path VARCHAR(600))
GO
CREATE INDEX IX_LONG_TEXT ON ScannerDemo.T_LONG_TEXT_IDX (Path)
GO
INSERT INTO ScannerDemo.T_LONG_TEXT_IDX (Id, Path)
SELECT N, CASE WHEN N = 1 THEN RPAD('/', 460, 'x') ELSE '/' || N END FROM ScannerDemo.Numbers WHERE N <= 120000
GO
-- C-DAT-09: OK_CUSTOMER_ID points to customers, 200 of them do not exist, and no foreign key says so
CREATE TABLE ScannerDemo.T_ORPHANED_ROWS (Id INTEGER NOT NULL PRIMARY KEY, OK_CUSTOMER_ID INTEGER)
GO
CREATE INDEX IX_ORPHANED_ROWS ON ScannerDemo.T_ORPHANED_ROWS (OK_CUSTOMER_ID)
GO
INSERT INTO ScannerDemo.T_ORPHANED_ROWS (Id, OK_CUSTOMER_ID)
SELECT N, 1 + MOD(N, 1200) FROM ScannerDemo.Numbers WHERE N <= 120000
GO
-- C-DAT-08: an optional foreign key that is almost never filled
CREATE TABLE ScannerDemo.T_FK_MOSTLY_NULL (
  Id INTEGER NOT NULL PRIMARY KEY,
  ReferredBy INTEGER,
  CONSTRAINT FK_MOSTLY_NULL FOREIGN KEY (ReferredBy) REFERENCES ScannerDemo.OK_CUSTOMER (CustomerNo))
GO
INSERT INTO ScannerDemo.T_FK_MOSTLY_NULL (Id, ReferredBy)
SELECT N, CASE WHEN MOD(N, 200) = 0 THEN 1 ELSE NULL END FROM ScannerDemo.Numbers WHERE N <= 120000
GO

-- ---------------------------------------------------------------- statements
-- C-WRK-02: no statement uses IX_UNUSED (03_workload.sql)
CREATE TABLE ScannerDemo.T_UNUSED_IDX (Id INTEGER NOT NULL PRIMARY KEY, Used INTEGER, Unused INTEGER)
GO
CREATE INDEX IX_USED ON ScannerDemo.T_UNUSED_IDX (Used)
GO
CREATE INDEX IX_UNUSED ON ScannerDemo.T_UNUSED_IDX (Unused)
GO
INSERT INTO ScannerDemo.T_UNUSED_IDX (Id, Used, Unused)
SELECT N, N, N FROM ScannerDemo.Numbers WHERE N <= 5000
GO
-- C-WRK-04: the plan is frozen (03_workload.sql)
CREATE TABLE ScannerDemo.T_FROZEN_PLAN (Id INTEGER NOT NULL PRIMARY KEY, Code INTEGER)
GO
CREATE INDEX IX_FROZEN_PLAN ON ScannerDemo.T_FROZEN_PLAN (Code)
GO
INSERT INTO ScannerDemo.T_FROZEN_PLAN (Id, Code) VALUES (1, 5)
GO
-- C-WRK-05: the statement calculates with the column, so the index does not help (03_workload.sql)
CREATE TABLE ScannerDemo.T_FUNCTION_ON_COLUMN (Id INTEGER NOT NULL PRIMARY KEY, Code INTEGER)
GO
CREATE INDEX IX_FUNCTION ON ScannerDemo.T_FUNCTION_ON_COLUMN (Code)
GO
INSERT INTO ScannerDemo.T_FUNCTION_ON_COLUMN (Id, Code)
SELECT N, N FROM ScannerDemo.Numbers WHERE N <= 5000
GO
