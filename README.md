<img src="doc/demo-dbs-iris.jpg" width="300" />

# Dockerized InterSystems IRIS Database with Demo Namespaces

This repository contains all the necessary resources to create a Docker container running an InterSystems IRIS database. The database includes several namespaces (databases) with demo data that can be used for development, testing, or training purposes.
The primary focus of this project is the SQL layer of InterSystems IRIS. While InterSystems IRIS is a versatile data platform with numerous features such as object-oriented programming, interoperability, and machine learning integration, this repository is dedicated to exploring and utilizing its SQL capabilities. Other concepts and functionalities of the platform are not covered here.


## Available Namespaces

![Namespaces](/doc/view_all_namespace_sqldatalens.png)

The following namespaces are available:

| Namespace | What it is for | Contents |
|---|---|---|
| `AdventureworksDW_SAMPLE` | Data warehouse with fact and dimension tables | 28 tables and 2 views in schema `Adventureworks`, up to 776,286 rows per table |
| `Aviation_SAMPLE` | Aviation events with aircraft and crew | `Aviation.Event`, `Aviation.Aircraft`, `Aviation.Crew`, about 1,200 to 1,400 rows each. The `Aviation_Cubes_*` tables belong to IRIS BI and are empty |
| `DuckDB_SAMPLE` | Query CSV and Parquet files through DuckDB | A foreign server and two foreign tables that read a CSV and a Parquet file |
| `FEDERATION` | Combine tables of several namespaces in one statement | Foreign tables that point to the other namespaces |
| `Person_SAMPLE` | Small general purpose data set | `Sample.Person`, `Sample.Employee`, `Sample.Company`, `Sample.Vendor`, 20 to 200 randomly generated rows each |
| `DataType_SAMPLE` | Values that contradict the metadata | `SQLUser.Employee` (damaged) and `SQLUser.EmployeeOriginal`, 100 rows each |
| `SCANNERDEMO` | Findings of the SQL Scanner in SQL Data Lens | 37 tables in schema `ScannerDemo`, up to 1,048,576 rows per table |
| `SHOP_SAMPLE` | Compare a CSV price list with product tables in two namespaces | `Shop.Product` and a supplier price list as a CSV file |
| `PARTITION_SAMPLE` | Table partitioning, one table per kind | 6 tables in schema `PartitionDemo`, 20,000 or 100,000 rows each |

Namespace names are not case-sensitive when you connect.

### **AdventureworksDW_SAMPLE**: A data warehouse example from the MS AdventureWorks databases, suitable for BI and reporting scenarios. [Original repo: isc-adventureworks](https://github.com/bdeboe/isc-adventureworks/)
![AdventureworksDW_SAMPLE](/doc/tables_adventureworks_namespace_sqldatalens.png)
The data (csv files) comes from the original MS repo [microsoft sql-server-samples](https://github.com/microsoft/sql-server-samples/tree/master/samples/databases/adventure-works/data-warehouse-install-script)


### **Aviation_SAMPLE**: Contains demo data from the aviation industry, such as flight data or aircraft fleet information. [Original repo: Samples-Aviation](https://github.com/intersystems/Samples-Aviation)
![Aviation_SAMPLE](/doc/tables_aviation_namespace_sqldatalens.png)


### **DuckDB_SAMPLE**: A sample database focused on DuckDB integration. 
The **airlines.dat file** (src\DuckDBSample) contains information on airlines. The data file (csv) comes the from: https://openflights.org/data.html
The **yellow_tripdata_2024-01.parquet** file comes from https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page. Also helpful [azure/open-datasets](https://learn.microsoft.com/en-us/azure/open-datasets/dataset-taxi-yellow?tabs=azureml-opendatasets)

The namespace contains two foreign tables that DuckDB reads directly from these files:

| Table | File |
|---|---|
| `DuckDB.Airlines` | airlines.dat |
| `DuckDB.YellowTripdata` | yellow_tripdata_2024-01.parquet (about 3 million rows) |

The foreign server is created with `PUSHDOWN OFF`. With any other setting IRIS sends `SELECT TOP n` unchanged to DuckDB, which has no `TOP` clause and returns a parser error. The downside is that IRIS fetches the rows and aggregates them itself, so for aggregations on the parquet file use `THROUGH SERVER`. See [examples.sql](src/DuckDBSample/examples.sql).

### **FEDERATION**: This namespace is designed to facilitate the integration of data from multiple namespaces. IRIS does not support executing SQL statements that combine tables from different namespaces. To address this limitation, this federated namespace leverages the concept of creating foreign servers to include other namespaces. By defining foreign tables, it becomes possible to seamlessly combine tables across namespaces, allowing users to write SQL statements that unify data into a single query. This namespace is used to explore this feature, serves as a practical demonstration of this capability, showcasing how to explore and utilize it. ![Foreign Tables list](/doc/foreign_table.png) ![Foreign Tables in navigator](/doc/foreign_table_2.png)


In this namespace foreign servers are created to connect to the other namespaces like this:

```sql
CREATE FOREIGN SERVER LocalIRIS.AdventureworksDW_Sample FOREIGN DATA WRAPPER JDBC CONNECTION 'ConLocal_AdventureworksDW_Sample'
GO
CREATE FOREIGN SERVER LocalIRIS.Person_SAMPLE FOREIGN DATA WRAPPER JDBC CONNECTION 'ConLocal_Person_SAMPLE'
GO
CREATE FOREIGN SERVER LocalIRIS.Aviation_SAMPLE FOREIGN DATA WRAPPER JDBC CONNECTION 'ConLocal_Aviation_SAMPLE'
GO
```
[InterSystems doc: CREATE FOREIGN SERVER](https://docs.intersystems.com/irislatest/csp/docbook/DocBook.UI.Page.cls?KEY=RSQL_createserver)

The necessary connections were previously created in file iris_initialisation.script. This is necessary because no functional connections can be created via SQL. See also: [create-sqlgateway-connection-using-code](https://community.intersystems.com/post/how-can-i-create-sqlgateway-connection-using-code)


```sql
CREATE FOREIGN TABLE Adventureworks.DimDate SERVER LocalIRIS.AdventureworksDW_Sample TABLE 'Adventureworks.DimDate'
GO
CREATE FOREIGN TABLE Sample.Company SERVER LocalIRIS.Person_SAMPLE TABLE 'Sample.Company'
GO
```
[InterSystems doc: CREATE FOREIGN TABLE](https://docs.intersystems.com/irislatest/csp/docbook/DocBook.UI.Page.cls?KEY=RSQL_createforeigntable)

The table `Aviation.Event` is linked in the same way. This works with IRIS 2026.1 and 2026.3. Older versions rejected tables of the Aviation namespace with this error:

```
Unexpected error occurred in generated CREATE FOREIGN TABLE code:ERROR #5002: ObjectScript error: <ILLEGAL VALUE>Decode+1^%SQL.FDW.XDBC.1
```

Two sample queries show how to combine the tables: [federation_sample.sql](src/Federation/federation_sample.sql) (`UNION ALL` over two namespaces) and [federation_sample_2.sql](src/Federation/federation_sample_2.sql) (`JOIN` over two namespaces).

> **Note**: The connections log in as `_SYSTEM` with the default password. If you change that password, the foreign tables fail with SQLCODE -270 until you update the connections `ConLocal_*` as well.

### **Person_SAMPLE**: A sample database with information about individuals and their attributes, ideal for generic database testing. [Original repo: Samples-Data](https://github.com/intersystems/Samples-Data)
![Person_SAMPLE](/doc/tables_person_namespace_sqldatalens.png)


### **DATATYPE_SAMPLE**: Test Database for Metadata Inconsistency Scenarios

This sample database is designed to analyze error scenarios in which column values do not conform to the data types and constraints defined in the metadata. The goal is to understand and evaluate the behavior of the database and associated drivers (JDBC, ODBC, .NET) in such cases.

When tables are created and modified exclusively via SQL, inconsistencies between data and metadata should be practically impossible. Even when accessing the database through object-relational layer, proper validation is expected to enforce metadata compliance.

However, inconsistencies like those demonstrated here can occur when applications used direct **Global Access**, potentially bypassing built-in protections such as type checks or constraint enforcement. This is especially relevant in legacy systems.

Structure of the Test Database

- **Employee** – originally created via SQL and populated with 100 valid records
- **EmployeeOriginal** – created via `CREATE TABLE ... AS SELECT ...` from `Employee`, serves as a baseline for comparison during testing

#### Intentionally Introduced Inconsistencies in `Employee`

- **DOB (`DATE`)**:  
  Rows with `PK IN (101, 180–185)` were populated with invalid date values.

- **NAME (`VARCHAR(50)`)**:  
  In the row with `PK = 110`, a string of 60 characters was inserted, exceeding the declared maximum length.

- **AGE (`INTEGER`)**:  
  In the row with `PK = 120`, a non-integer-compatible value was stored.

- **SSN (`VARCHAR(50) NOT NULL`)**:  
  In the row with `PK = 199`, the value was set to `NULL`, violating the `NOT NULL` constraint.

![DATATYPE_SAMPLE](/doc/DATATYPE_SAMPLE.png)


### **SCANNERDEMO**: One table per finding of the SQL Scanner in [SQL Data Lens](https://www.sqldatalens.com)

This namespace is built wrong on purpose. Each `T_*` table shows one problem, such as `T_MISSING_FK_IDX` or `T_STALE_STATS`. The `OK_*` tables show the same thing done right, the scanner has nothing to say about them.

- [01_schema.sql](src/ScannerSample/sql/01_schema.sql) creates and fills the tables. All rows are generated, up to about one million in one table.
- [02_state.sql](src/ScannerSample/sql/02_state.sql) gathers statistics and then makes some of them wrong.
- [03_workload.sql](src/ScannerSample/sql/03_workload.sql) runs a few statements, so that the scanner finds query plans.
- [expected-findings.json](src/ScannerSample/expected-findings.json) lists every finding the scanner has to report. SQL Data Lens tests against this file, so change the tables and the file together. The file was written for IRIS 2026.1, other versions can lead to other findings.

To try it, connect to the namespace `SCANNERDEMO` and start the SQL Scanner with the profile Deep.

### **SHOP_SAMPLE**: A web shop to compare and to copy into

One table, `Shop.Product` with 193 articles, and a supplier price list as a CSV file, [PriceList.csv](src/ShopSample/data/PriceList.csv) with 197 articles. The article numbers match `Adventureworks.DimProduct` in `ADVENTUREWORKSDW_SAMPLE`. Ten articles differ on purpose: new ones, missing ones, new prices and wrong prices.

Typical tasks to try with it: compare a CSV file with tables in two namespaces, or copy a table from one namespace into another. [src/ShopSample/README.md](src/ShopSample/README.md) lists what a comparison has to find.

### **PARTITION_SAMPLE**: Table partitioning, one table per kind

All tables hold the same kind of generated sales rows from 2023 to 2025. The two large ones have 100,000 rows, the others 20,000. Together the databases take about 35 MB.

| Table in `PartitionDemo` | Partitioning |
|---|---|
| `SalesPlain` | none, to compare with |
| `SalesByRange` | `RANGE (SaleDate) INTERVAL 3 MONTHS`, the partitions of 2023 are moved to the database `PARTITION_ARCHIVE` |
| `SalesByList` | `LIST (Region)` |
| `SalesByHash` | `HASH (CustomerNo) IN 4 PARTITIONS` |
| `SalesByRegionYear` | `LIST (Region), RANGE (SaleDate) INTERVAL 1 YEAR` |
| `SalesConverted` | created without partitions, then converted to `RANGE (saledate) INTERVAL 1 YEAR` |

- [01_schema.sql](src/PartitionSample/sql/01_schema.sql) creates and fills the tables.
- [02_manage_partitions.sql](src/PartitionSample/sql/02_manage_partitions.sql) moves the partitions of 2023, converts `SalesConverted` and gathers statistics.
- [examples.sql](src/PartitionSample/examples.sql) has queries to try: the partition metadata in `INFORMATION_SCHEMA`, partition pruning in the query plan, and dropping a partition.

Good to know:

- Table partitioning needs IRIS 2026.1 or later and is still an experimental feature. See the [InterSystems doc: Partitioned Tables](https://docs.intersystems.com/irislatest/csp/docbook/DocBook.UI.Page.cls?KEY=GSQL_partitioned).
- `MOVE PARTITION` needs the journal setting "Freeze on error". The image turns it on for the whole instance.
- A column of the partition key is read-only, an `UPDATE` on it fails.

## Purpose of this Repository

This repository was created to provide developers and database enthusiasts with an easy way to work with InterSystems IRIS and explore various database scenarios. The included demo data and namespaces enable:

- **Rapid Prototyping**: Use the prebuilt databases to quickly develop applications and queries.
- **Learning and Training**: Perfect for beginners to get familiar with the InterSystems IRIS platform and its features.
- **Testing**: Ideal for testing scripts, integrations, and other solutions in a realistic environment.




## Prerequisites

- Installed [Docker](https://www.docker.com/).
- Basic knowledge of Docker and InterSystems IRIS.

## Installation and Usage

There are three ways to start the database. They differ in the ports on your machine:

| | Superserver (JDBC, ODBC, .NET) | Management Portal |
|---|---|---|
| Option 1 and 2, `docker run` | 1972 | 52773 |
| Option 3, `docker compose` | 1973 | 52774 |

All commands bind the ports to `127.0.0.1`, because the database uses a well-known default password. Check first that the ports are free on your machine.

### Option 1: Use the image from Docker Hub

```shell
docker pull andreasschneiderixdbde/demo-dbs-iris:latest
docker run -d -p 127.0.0.1:1972:1972 -p 127.0.0.1:52773:52773 --name demo-dbs-iris andreasschneiderixdbde/demo-dbs-iris:latest
```

If the container stops right away, see [Community License expired](#community-license-expired).

### Option 2: Build the image yourself

```shell
git clone https://github.com/andreas5588/demo-dbs-iris.git
cd demo-dbs-iris
docker build -t andreasschneiderixdbde/demo-dbs-iris . --progress=plain
docker run -d -p 127.0.0.1:1972:1972 -p 127.0.0.1:52773:52773 --name demo-dbs-iris andreasschneiderixdbde/demo-dbs-iris
```

The build loads all demo data into the image. The finished image takes up about 6 GB.

### Option 3: Docker Compose

```shell
git clone https://github.com/andreas5588/demo-dbs-iris.git
cd demo-dbs-iris
docker compose up -d --build
```

Compose also mounts the repository into the container at `/opt/demodbsiris`. Changed scripts and data files are visible there without a new build, but they are only executed during the build. On Linux, see [the container cannot write to the mounted folder](#docker-compose-the-container-restarts-again-and-again).

### Connect

| | Value |
|---|---|
| JDBC URL | `jdbc:IRIS://localhost:1972/AdventureworksDW_SAMPLE` |
| Management Portal | `http://localhost:52773/csp/sys/UtilHome.csp` |
| Username | `_SYSTEM` |
| Password | `SYS` |

Replace the namespace at the end of the JDBC URL to open another sample. With Docker Compose, use the ports 1973 and 52774.

> **Note**: These are the public default credentials of IRIS. Do not make the ports reachable from other machines without changing the password.

A SQL shell inside the container needs no login:

```shell
docker exec -it demo-dbs-iris iris sql IRIS -U Person_SAMPLE
```

### Stop, start and reset

```shell
docker stop demo-dbs-iris    # stop, changes are kept
docker start demo-dbs-iris   # start again
docker rm -f demo-dbs-iris   # delete the container with all changes
```

After `docker rm`, a new `docker run` starts with the original demo data. With Docker Compose, `docker compose down` followed by `docker compose up -d` does the same.

## How the Image is Built

The [dockerfile](dockerfile) copies `src` and `lib` into the image, starts IRIS and runs [iris_initialisation.script](iris_initialisation.script). This script creates the namespaces and fills them one after the other.

| Path | Contents |
|---|---|
| `src/sql` | Creates the databases, the foreign servers and the foreign tables |
| `src/SQLTools.Utils.cls` | `RunDDL` runs a SQL file statement by statement |
| `src/<Name>Sample` | Classes, scripts and data of one sample |
| `src/Federation` | Sample queries for the namespace `FEDERATION` |
| `lib` | JDBC drivers |
| `doc` | Images for this page |

### Add your own sample

1. Add `CREATE DATABASE <name>` to [01_create_db.sql](src/sql/01_create_db.sql).
2. Create a folder below `src` with your SQL file. Start it with `USE DATABASE <name>`.
3. Call `RunDDL` for this file in `iris_initialisation.script`, before `HALT`.

`RunDDL` expects this format:

- Every statement ends with `GO` on a line of its own, also the last one.
- Lines that start with `--` are skipped.
- A block comment starts with `/*` and ends with `*/`, each on a line of its own.

### Check the build

A failed statement does not stop the build. Search the output for `FAILED` and `leftover statement`:

```shell
docker build -t andreasschneiderixdbde/demo-dbs-iris . --no-cache --progress=plain > build.log 2>&1
grep -nE "FAILED|leftover statement" build.log
```

`LOAD DATA` reports success even if it rejects rows. The rejected rows are listed in the namespace that was loaded:

```sql
SELECT resultId, inputRecordCount, errorCount, statement FROM %SQL_Diag.Result WHERE errorCount > 0
```

## Known Limitations

- **Person_SAMPLE**: The data is generated at random during the build. Every build has different names and values.

## Troubleshooting

### Community License expired

The license of the IRIS Community Edition is part of the image and expires. The container then stops right after the start, and the build fails in the same way. `docker logs demo-dbs-iris` shows:

```
Community License expired.
Error: Invalid Community Edition license, may have exceeded core limit.
```

Build the image with a newer version of IRIS. The available versions are listed on [Docker Hub](https://hub.docker.com/r/intersystems/iris-community/tags):

```shell
docker build --build-arg IMAGE=docker.io/intersystems/iris-community:2026.3 -t andreasschneiderixdbde/demo-dbs-iris .
```

### Docker Compose: the container restarts again and again

If `docker compose logs` shows `Unable to find/open file iris-main.log in current directory /opt/demodbsiris`, the user in the container (uid 51773) cannot write to the mounted repository. This happens on Linux. Either use option 2, or remove the `volumes` entry from [docker-compose.yml](docker-compose.yml). The image already contains all files.

## Additional Information

- [InterSystems IRIS Documentation](https://docs.intersystems.com/irislatest/csp/docbook/DocBook.UI.Page.cls)
- [Docker Documentation](https://docs.docker.com/)

## Contributors

We welcome contributions to this project! Please submit pull requests or report issues via the [Issues page](https://github.com/andreas5588/demo-dbs-iris/issues).

## License

This project is licensed under the [MIT License with the Commons Clause](LICENSE). You may use, change and share it free of charge, also inside a company. You may not sell it, or offer a paid product or service whose value comes substantially from it.

The sample data, some classes and the JDBC drivers come from other projects and keep their own licenses. See [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
