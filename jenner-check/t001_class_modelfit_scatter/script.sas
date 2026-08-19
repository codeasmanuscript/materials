/* Tests to check assumptions in linear regression
   DNS Data-related Workshop
   2015-02-13
   Daiva Nielsen and Luke Johnston */

proc contents data=sashelp.class;
run;

/*1) Model Fit -- scatter plot*/
proc sgplot data=sashelp.class;
scatter x=height y=weight;
run;
