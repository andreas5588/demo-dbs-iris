/// C-IDX-07: the index stores Name as it is, the column compares without upper and lower case.
/// SQL cannot give an index a collation of its own, hence the class.
Class ScannerDemo.TIDXCOLLATION Extends %Persistent [ SqlTableName = T_IDX_COLLATION ]
{

Property Name As %String;

Index IXCOLLATION On (Name As Exact);

}
