/// C-META-09: a bitmap index counts rows by a number, but the rows are identified by a text.
/// SQL offers no bitmap for such a table, a class does with a number of its own (BID).
Class ScannerDemo.TBITMAPTEXTID Extends %Persistent [ SqlTableName = T_BITMAP_TEXT_ID ]
{

Parameter BIDField = "RowNumber";

Property Code As %String [ Required ];

Property RowNumber As %Counter;

Property Status As %Integer;

Index IDKEY On Code [ IdKey, Unique ];

Index UXROWNUMBER On RowNumber [ Type = key, Unique ];

Index BMTEXTID On Status [ Type = bitmap ];

}
