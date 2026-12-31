USE DATABASE %SYS
GO
/*

creating connections like this just doesn't work. see also https://community.intersystems.com/post/how-can-i-create-sqlgateway-connection-using-code

INSERT INTO %Library.sys_SQLConnection 
    (Connection_Name,OnConnectStatement,ReverseOJ,URL,Usr,bUnicodeStream,bindTSasString,classpath,
    driver,isJDBC,needlongdatalen,noconcat,nodefq,nofnconv,nvl,properties,pwd,useCAST,useCASTCHAR,useCOALESCE,xadriver) 
    VALUES 
    ('ConDuckDB',NULL,0,'jdbc:duckdb:','x',0,0,'/opt/demodbsiris/lib/duckdb_jdbc-1.4.2.0.jar',
    'org.duckdb.DuckDBDriver',1,0,NULL,0,0,0,NULL,NULL,0,0,1,NULL)
GO
*/
USE DATABASE DUCKDB_SAMPLE
GO
-- PUSHDOWN OFF is required: with any other pushdown type IRIS sends SELECT TOP n as "select TOP (?) ..." to DuckDB.
-- DuckDB has no TOP clause and rejects it with: Parser Error: syntax error at or near "."
CREATE FOREIGN SERVER ExtSrv.DuckDB FOREIGN DATA WRAPPER JDBC CONNECTION 'ConDuckDB' PUSHDOWN OFF
GO
-- airlines.dat has no header line, so the column names are set here
CREATE FOREIGN TABLE DuckDB.Airlines SERVER ExtSrv.DuckDB QUERY 'SELECT * FROM read_csv(''/opt/demodbsiris/src/DuckDBSample/data/airlines.dat'', header=false, names=[''AirlineID'',''Name'',''Alias'',''IATA'',''ICAO'',''Callsign'',''Country'',''Active''])'
GO
CREATE FOREIGN TABLE DuckDB.YellowTripdata SERVER ExtSrv.DuckDB QUERY 'SELECT * FROM read_parquet(''/opt/demodbsiris/src/DuckDBSample/data/yellow_tripdata_2024-01.parquet'')'
GO
