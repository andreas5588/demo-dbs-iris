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
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BB-7421', 'LL Bottom Bracket', 53.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BB-8107', 'ML Bottom Bracket', 101.24)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BB-9108', 'HL Bottom Bracket', 121.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BC-M005', 'Mountain Bottle Cage', 9.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BC-R205', 'Road Bottle Cage', 8.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M18B-40', 'Mountain-500 Black, 40', 539.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M18B-42', 'Mountain-500 Black, 42', 539.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M18B-44', 'Mountain-500 Black, 44', 539.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M18B-48', 'Mountain-500 Black, 48', 539.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M18B-52', 'Mountain-500 Black, 52', 539.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M18S-40', 'Mountain-500 Silver, 40', 564.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M18S-42', 'Mountain-500 Silver, 42', 564.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M18S-44', 'Mountain-500 Silver, 44', 564.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M18S-48', 'Mountain-500 Silver, 48', 564.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M18S-52', 'Mountain-500 Silver, 52', 564.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M38S-38', 'Mountain-400-W Silver, 38', 769.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M38S-40', 'Mountain-400-W Silver, 40', 769.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M38S-42', 'Mountain-400-W Silver, 42', 769.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M38S-46', 'Mountain-400-W Silver, 46', 769.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M68B-38', 'Mountain-200 Black, 38', 2294.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M68B-42', 'Mountain-200 Black, 42', 2294.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M68B-46', 'Mountain-200 Black, 46', 2294.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M68S-38', 'Mountain-200 Silver, 38', 2319.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M68S-42', 'Mountain-200 Silver, 42', 2319.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-M68S-46', 'Mountain-200 Silver, 46', 2319.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R19B-44', 'Road-750 Black, 44', 539.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R19B-48', 'Road-750 Black, 48', 539.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R19B-52', 'Road-750 Black, 52', 539.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R19B-58', 'Road-750 Black, 58', 539.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R64Y-38', 'Road-550-W Yellow, 38', 1120.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R64Y-40', 'Road-550-W Yellow, 40', 1120.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R64Y-42', 'Road-550-W Yellow, 42', 1120.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R64Y-44', 'Road-550-W Yellow, 44', 1120.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R64Y-48', 'Road-550-W Yellow, 48', 1120.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R79Y-40', 'Road-350-W Yellow, 40', 1700.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R79Y-42', 'Road-350-W Yellow, 42', 1700.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R79Y-44', 'Road-350-W Yellow, 44', 1700.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R79Y-48', 'Road-350-W Yellow, 48', 1700.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R89B-44', 'Road-250 Black, 44', 2443.35)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R89B-48', 'Road-250 Black, 48', 2443.35)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R89B-52', 'Road-250 Black, 52', 2443.35)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R89B-58', 'Road-250 Black, 58', 2443.35)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-R89R-58', 'Road-250 Red, 58', 2443.35)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T18U-44', 'Touring-3000 Blue, 44', 742.35)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T18U-50', 'Touring-3000 Blue, 50', 742.35)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T18U-54', 'Touring-3000 Blue, 54', 742.35)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T18U-58', 'Touring-3000 Blue, 58', 742.35)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T18U-62', 'Touring-3000 Blue, 62', 742.35)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T18Y-44', 'Touring-3000 Yellow, 44', 742.35)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T18Y-50', 'Touring-3000 Yellow, 50', 742.35)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T18Y-54', 'Touring-3000 Yellow, 54', 742.35)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T18Y-58', 'Touring-3000 Yellow, 58', 742.35)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T18Y-62', 'Touring-3000 Yellow, 62', 742.35)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T44U-46', 'Touring-2000 Blue, 46', 1214.85)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T44U-50', 'Touring-2000 Blue, 50', 1214.85)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T44U-54', 'Touring-2000 Blue, 54', 1214.85)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T44U-60', 'Touring-2000 Blue, 60', 1214.85)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T79U-46', 'Touring-1000 Blue, 46', 2384.07)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T79U-50', 'Touring-1000 Blue, 50', 2384.07)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T79U-54', 'Touring-1000 Blue, 54', 2384.07)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T79U-60', 'Touring-1000 Blue, 60', 2384.07)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T79Y-46', 'Touring-1000 Yellow, 46', 2384.07)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T79Y-50', 'Touring-1000 Yellow, 50', 2384.07)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T79Y-54', 'Touring-1000 Yellow, 54', 2384.07)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('BK-T79Y-60', 'Touring-1000 Yellow, 60', 2384.07)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('CA-1098', 'AWC Logo Cap', 8.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('CH-0234', 'Chain', 20.24)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('CL-9009', 'Bike Wash - Dissolver', 7.95)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('CS-4759', 'LL Crankset', 175.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('CS-6583', 'ML Crankset', 256.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('CS-9183', 'HL Crankset', 404.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FB-9873', 'Front Brakes', 106.50)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FD-2342', 'Front Derailleur', 91.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FE-6654', 'Fender Set - Mountain', 21.98)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M21B-40', 'LL Mountain Frame - Black, 40', 249.79)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M21B-42', 'LL Mountain Frame - Black, 42', 249.79)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M21B-44', 'LL Mountain Frame - Black, 44', 249.79)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M21B-48', 'LL Mountain Frame - Black, 48', 249.79)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M21B-52', 'LL Mountain Frame - Black, 52', 249.79)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M21S-40', 'LL Mountain Frame - Silver, 40', 264.05)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M21S-42', 'LL Mountain Frame - Silver, 42', 264.05)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M21S-44', 'LL Mountain Frame - Silver, 44', 264.05)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M21S-48', 'LL Mountain Frame - Silver, 48', 264.05)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M21S-52', 'LL Mountain Frame - Silver, 52', 264.05)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M63S-38', 'ML Mountain Frame-W - Silver, 38', 364.09)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M63S-40', 'ML Mountain Frame-W - Silver, 40', 364.09)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M63S-42', 'ML Mountain Frame-W - Silver, 42', 364.09)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M63S-46', 'ML Mountain Frame-W - Silver, 46', 364.09)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M94B-38', 'HL Mountain Frame - Black, 38', 1349.60)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M94B-42', 'HL Mountain Frame - Black, 42', 1349.60)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M94B-46', 'HL Mountain Frame - Black, 46', 1349.60)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M94S-38', 'HL Mountain Frame - Silver, 38', 1364.50)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M94S-42', 'HL Mountain Frame - Silver, 42', 1364.50)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-M94S-46', 'HL Mountain Frame - Silver, 46', 1364.50)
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
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R72Y-38', 'ML Road Frame-W - Yellow, 38', 594.83)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R72Y-40', 'ML Road Frame-W - Yellow, 40', 594.83)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R72Y-42', 'ML Road Frame-W - Yellow, 42', 594.83)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R72Y-44', 'ML Road Frame-W - Yellow, 44', 594.83)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R72Y-48', 'ML Road Frame-W - Yellow, 48', 594.83)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R92B-44', 'HL Road Frame - Black, 44', 1431.50)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R92B-48', 'HL Road Frame - Black, 48', 1431.50)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R92B-52', 'HL Road Frame - Black, 52', 1431.50)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-R92B-62', 'HL Road Frame - Black, 62', 1431.50)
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
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T67Y-62', 'LL Touring Frame - Yellow, 62', 333.42)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T98U-46', 'HL Touring Frame - Blue, 46', 1003.91)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T98U-50', 'HL Touring Frame - Blue, 50', 1003.91)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T98U-54', 'HL Touring Frame - Blue, 54', 1003.91)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T98U-60', 'HL Touring Frame - Blue, 60', 1003.91)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T98Y-46', 'HL Touring Frame - Yellow, 46', 1003.91)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T98Y-50', 'HL Touring Frame - Yellow, 50', 1003.91)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T98Y-54', 'HL Touring Frame - Yellow, 54', 1003.91)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('FR-T98Y-60', 'HL Touring Frame - Yellow, 60', 1003.91)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('GL-H102-L', 'Half-Finger Gloves, L', 24.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('GL-H102-M', 'Half-Finger Gloves, M', 24.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('GL-H102-S', 'Half-Finger Gloves, S', 24.49)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('HB-M243', 'LL Mountain Handlebars', 44.54)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('HB-M763', 'ML Mountain Handlebars', 61.92)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('HB-M918', 'HL Mountain Handlebars', 120.27)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('HB-R504', 'LL Road Handlebars', 44.54)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('HB-R720', 'ML Road Handlebars', 61.92)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('HB-R956', 'HL Road Handlebars', 120.27)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('HB-T721', 'LL Touring Handlebars', 46.09)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('HB-T928', 'HL Touring Handlebars', 91.57)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('HL-U509', 'Sport-100 Helmet, Black', 34.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('HL-U509-B', 'Sport-100 Helmet, Blue', 34.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('HL-U509-R', 'Sport-100 Helmet, Red', 34.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('HY-1023-70', 'Hydration Pack - 70 oz.', 54.99)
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
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('PK-7098', 'Patch Kit/8 Patches', 2.29)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('RA-H123', 'Hitch Rack - 4-Bike', 120.00)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('RB-9231', 'Rear Brakes', 106.50)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('RD-2308', 'Rear Derailleur', 121.46)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SE-M236', 'LL Mountain Seat/Saddle', 27.12)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SE-M798', 'ML Mountain Seat/Saddle', 39.14)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SE-M940', 'HL Mountain Seat/Saddle', 52.64)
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
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SH-W890-L', 'Women''s Mountain Shorts, L', 69.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SH-W890-M', 'Women''s Mountain Shorts, M', 69.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SH-W890-S', 'Women''s Mountain Shorts, S', 69.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SJ-0194-L', 'Short-Sleeve Classic Jersey, L', 53.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SJ-0194-M', 'Short-Sleeve Classic Jersey, M', 53.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SJ-0194-S', 'Short-Sleeve Classic Jersey, S', 53.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SJ-0194-X', 'Short-Sleeve Classic Jersey, XL', 53.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SO-R809-L', 'Racing Socks, L', 8.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('SO-R809-M', 'Racing Socks, M', 8.99)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('ST-1401', 'All-Purpose Bike Stand', 159.00)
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
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('VE-C304-L', 'Classic Vest, L', 63.50)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('VE-C304-M', 'Classic Vest, M', 63.50)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('VE-C304-S', 'Classic Vest, S', 63.50)
GO
INSERT INTO Shop.Product (ArticleNo, Title, Price) VALUES ('WB-H098', 'Water Bottle - 30 oz.', 4.99)
GO
