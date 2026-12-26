-- Brings the tables of 01_schema.sql and the classes into the state the scanner has to find.

USE DATABASE SCANNERDEMO
GO

INSERT INTO ScannerDemo.T_IDX_COLLATION (Name)
SELECT 'Name ' || N FROM ScannerDemo.Numbers WHERE N <= 1000
GO
INSERT INTO ScannerDemo.T_BITMAP_NO_EXTENT (Status)
SELECT MOD(N, 13) FROM ScannerDemo.Numbers WHERE N <= 1000
GO
INSERT INTO ScannerDemo.T_BITMAP_TEXT_ID (Code, Status)
SELECT 'K' || N, MOD(N, 13) FROM ScannerDemo.Numbers WHERE N <= 1000
GO
INSERT INTO ScannerDemo.T_IDX_NOT_BUILT (Code) VALUES (0)
GO
-- %NOINDEX stores the rows and leaves them out of the index, as if it had been added later and never built
INSERT %NOINDEX INTO ScannerDemo.T_IDX_NOT_BUILT (Code)
SELECT N FROM ScannerDemo.Numbers WHERE N <= 50000
GO
CREATE PROCEDURE ScannerDemo.TuneAll()
  LANGUAGE OBJECTSCRIPT
  {
    set rs=##class(%SQL.Statement).%ExecDirect(,"SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA='ScannerDemo' AND TABLE_NAME NOT IN ('T_NEVER_TUNED','T_BOOLEAN_IDX')")
    while rs.%Next() {
      do ##class(%SQL.Statement).%ExecDirect(,"TUNE TABLE ScannerDemo."_rs.%Get("TABLE_NAME"))
    }
  }
GO
CALL ScannerDemo.TuneAll()
GO
-- C-META-03
TUNE TABLE ScannerDemo.T_SMALL_SAMPLE %SAMPLE_PERCENT '0.5'
GO
-- C-META-07
DELETE FROM ScannerDemo.T_STATS_BUT_NO_DATA
GO
-- C-DAT-04
UPDATE ScannerDemo.T_STALE_STATS SET Ticket = Id
GO
-- C-IDX-06 and C-META-04
CREATE PROCEDURE ScannerDemo.SetFlags()
  LANGUAGE OBJECTSCRIPT
  {
    do $SYSTEM.SQL.Util.SetMapSelectability("ScannerDemo.T_IDX_NOT_SELECTABLE","IX_NOT_SELECTABLE",0)
    do ##class(%SQL.Statement).%ExecDirect(,"UPDATE %ExtentMgr.TableStats SET SkipAutomaticStatsCollection=1 WHERE ID='ScannerDemo.TAUTOSTATSOFF'")
  }
GO
CALL ScannerDemo.SetFlags()
GO
