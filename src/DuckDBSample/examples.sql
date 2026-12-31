-- Foreign tables, can be used like any other table
SELECT TOP 100 * FROM DuckDB.Airlines
GO
SELECT Name, IATA, Country FROM DuckDB.Airlines WHERE Active = 'Y' AND Country = 'Germany' ORDER BY Name
GO
SELECT TOP 100 * FROM DuckDB.YellowTripdata
GO
-- THROUGH SERVER sends the statement unchanged to DuckDB. Use it for aggregations on the large parquet file:
-- DuckDB does the work, IRIS does not have to fetch the 3 million rows first.
THROUGH SERVER ExtSrv.DuckDB SELECT payment_type, COUNT(*) AS trips, AVG(tip_amount) AS avg_tip FROM read_parquet('/opt/demodbsiris/src/DuckDBSample/data/yellow_tripdata_2024-01.parquet') GROUP BY payment_type ORDER BY payment_type
GO
THROUGH SERVER ExtSrv.DuckDB SELECT * FROM read_csv('/opt/demodbsiris/src/DuckDBSample/data/airlines.dat')
GO
THROUGH SERVER ExtSrv.DuckDB SELECT * FROM read_parquet('/opt/demodbsiris/src/DuckDBSample/data/yellow_tripdata_2024-01.parquet') LIMIT 1000
GO
-- The connection uses an in-memory DuckDB (jdbc:duckdb:), every statement starts with an empty database.
-- Views and tables therefore only exist within one THROUGH SERVER call. The first and the last statement have to be a SELECT.
THROUGH SERVER ExtSrv.DuckDB SELECT 1; CREATE VIEW Test1 AS SELECT * FROM read_csv('/opt/demodbsiris/src/DuckDBSample/data/airlines.dat'); SELECT * FROM Test1
GO
THROUGH SERVER ExtSrv.DuckDB SELECT 1; CREATE TABLE Test1 AS SELECT * FROM read_csv('/opt/demodbsiris/src/DuckDBSample/data/airlines.dat'); SELECT COUNT(*) AS cnt FROM Test1
GO
