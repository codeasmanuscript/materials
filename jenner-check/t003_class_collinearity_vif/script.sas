/* Tests to check assumptions in linear regression
   DNS Data-related Workshop
   2015-02-13
   Daiva Nielsen and Luke Johnston */

/*4) Collinearity*/
proc reg data=sashelp.class;
model height = weight age / vif tol;
run;
quit;
