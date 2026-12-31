# Shop sample

One supplier price list and two product tables that should agree with it, but do not.

| Source | Where |
|---|---|
| Price list of the supplier, 197 articles | [data/PriceList.csv](data/PriceList.csv) |
| Products in the ERP system, 195 current articles with a price | `Adventureworks.DimProduct` in `ADVENTUREWORKSDW_SAMPLE`, `Status = 'Current' AND ListPrice IS NOT NULL` |
| Products in the web shop, 193 articles | `Shop.Product` in `SHOP_SAMPLE` |

The key is the article number: `ArticleNo` in the price list and in the shop, `ProductAlternateKey` in the ERP system.

The filter on `ListPrice` matters: `DimProduct` has 406 current rows, but 211 of them have no price. Most of those are parts that are not sold.

A comparison has to find these ten articles:

| Finding | Articles |
|---|---|
| New in the price list | `PD-G410`, `TI-G700` |
| New price, not yet in the ERP system | `TI-M267`, `TI-M602`, `TI-M823`, `TI-R982` (the shop already has the new price of `TI-M602`) |
| Missing in the web shop | `LJ-0192-X`, `PD-T852` |
| Wrong price in the web shop | `FR-R92R-52` (1341.50 instead of 1431.50), `SE-R908` (36.14 instead of 39.14) |
