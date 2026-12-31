# Shop sample

One supplier price list and two product tables that should agree with it, but do not.

| Source | Where |
|---|---|
| Price list of the supplier, 50 articles | [data/PriceList.csv](data/PriceList.csv) |
| Products in the ERP system, 48 current articles | `Adventureworks.DimProduct` in `ADVENTUREWORKSDW_SAMPLE`, `Status = 'Current'` |
| Products in the web shop, 46 articles | `Shop.Product` in `SHOP_SAMPLE` |

The key is the article number: `ArticleNo` in the price list and in the shop, `ProductAlternateKey` in the ERP system.

A comparison has to find these ten articles:

| Finding | Articles |
|---|---|
| New in the price list | `PD-G410`, `TI-G700` |
| New price, not yet in the ERP system | `TI-M267`, `TI-M602`, `TI-M823`, `TI-R982` (the shop already has the new price of `TI-M602`) |
| Missing in the web shop | `LJ-0192-X`, `PD-T852` |
| Wrong price in the web shop | `FR-R92R-52` (1341.50 instead of 1431.50), `SE-R908` (36.14 instead of 39.14) |
