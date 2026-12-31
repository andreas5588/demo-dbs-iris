-- Shop: the product table of a small web shop, for comparisons across namespaces.
-- Article numbers match Adventureworks.DimProduct in ADVENTUREWORKSDW_SAMPLE.
-- A few rows differ on purpose, ../README.md lists them.
-- Statements are separated by GO; SQLTools.Utils:RunDDL runs this file.

USE DATABASE SHOP_SAMPLE
GO
CREATE TABLE Shop.Product (
  ArticleNo VARCHAR(25) NOT NULL PRIMARY KEY,
  Title VARCHAR(80) NOT NULL,
  Price NUMERIC(10,2) NOT NULL)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R38B-44', 'LL Road Frame - Black, 44', 337.22)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R38B-48', 'LL Road Frame - Black, 48', 337.22)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R38B-52', 'LL Road Frame - Black, 52', 337.22)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R38B-58', 'LL Road Frame - Black, 58', 337.22)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R38B-60', 'LL Road Frame - Black, 60', 337.22)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R38B-62', 'LL Road Frame - Black, 62', 337.22)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R92R-44', 'HL Road Frame - Red, 44', 1431.50)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R92R-48', 'HL Road Frame - Red, 48', 1431.50)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R92R-52', 'HL Road Frame - Red, 52', 1341.50)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R92R-56', 'HL Road Frame - Red, 56', 1431.50)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R92R-62', 'HL Road Frame - Red, 62', 1431.50)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T67U-44', 'LL Touring Frame - Blue, 44', 333.42)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T67U-50', 'LL Touring Frame - Blue, 50', 333.42)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T67U-54', 'LL Touring Frame - Blue, 54', 333.42)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T67U-58', 'LL Touring Frame - Blue, 58', 333.42)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T67U-62', 'LL Touring Frame - Blue, 62', 333.42)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T67Y-44', 'LL Touring Frame - Yellow, 44', 333.42)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T67Y-50', 'LL Touring Frame - Yellow, 50', 333.42)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T67Y-54', 'LL Touring Frame - Yellow, 54', 333.42)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T67Y-58', 'LL Touring Frame - Yellow, 58', 333.42)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('LJ-0192-L', 'Long-Sleeve Logo Jersey, L', 49.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('LJ-0192-M', 'Long-Sleeve Logo Jersey, M', 49.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('LJ-0192-S', 'Long-Sleeve Logo Jersey, S', 49.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('PD-M282', 'LL Mountain Pedal', 40.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('PD-M340', 'ML Mountain Pedal', 62.09)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('PD-M562', 'HL Mountain Pedal', 80.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('PD-R347', 'LL Road Pedal', 40.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('PD-R563', 'ML Road Pedal', 62.09)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('PD-R853', 'HL Road Pedal', 80.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('RD-2308', 'Rear Derailleur', 121.46)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SE-R581', 'LL Road Seat/Saddle', 27.12)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SE-R908', 'ML Road Seat/Saddle', 36.14)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SE-R995', 'HL Road Seat/Saddle', 52.64)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SE-T312', 'LL Touring Seat/Saddle', 27.12)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SE-T762', 'ML Touring Seat/Saddle', 39.14)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SE-T924', 'HL Touring Seat/Saddle', 52.64)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('TI-M267', 'LL Mountain Tire', 24.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('TI-M602', 'ML Mountain Tire', 31.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('TI-M823', 'HL Mountain Tire', 35.00)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('TI-R092', 'LL Road Tire', 21.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('TI-R628', 'ML Road Tire', 24.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('TI-R982', 'HL Road Tire', 32.60)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('TI-T723', 'Touring Tire', 28.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('TT-M928', 'Mountain Tire Tube', 4.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('TT-R982', 'Road Tire Tube', 3.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('TT-T092', 'Touring Tire Tube', 4.99)
GO
