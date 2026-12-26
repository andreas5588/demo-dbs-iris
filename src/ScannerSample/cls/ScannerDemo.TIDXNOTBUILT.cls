/// C-META-06: IXNOTBUILT is added after the rows were stored and never built (see 02_state.sql).
Class ScannerDemo.TIDXNOTBUILT Extends %Persistent [ SqlTableName = T_IDX_NOT_BUILT ]
{

Property Code As %Integer;

Index IXNOTBUILT On Code;

}
