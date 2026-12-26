/// A bitmap index needs a second bitmap of all rows, the extent index. Older IRIS versions leave it
/// out for classes (C-IDX-03), IRIS 2026.1 adds it by itself and the scanner stays silent.
Class ScannerDemo.TBITMAPNOEXTENT Extends %Persistent [ SqlTableName = T_BITMAP_NO_EXTENT ]
{

Property Status As %Integer;

Index BMNOEXTENT On Status [ Type = bitmap ];

}
