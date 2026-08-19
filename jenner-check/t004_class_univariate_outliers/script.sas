/* Tests to check assumptions in linear regression
   DNS Data-related Workshop
   2015-02-13
   Daiva Nielsen and Luke Johnston */

/*5) Influence/outliers*/
/*Proc univariate to determine extreme observations*/
proc univariate data=sashelp.class;
var height weight;
run;
