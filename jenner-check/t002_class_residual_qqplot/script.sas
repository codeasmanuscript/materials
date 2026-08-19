/* Tests to check assumptions in linear regression
   DNS Data-related Workshop
   2015-02-13
   Daiva Nielsen and Luke Johnston */

/*2) Residual Distribution -- 2 step process:
Step 1: Run a linear regression and output residual and predicted terms in a new dataset*/
proc reg data=sashelp.class;
model height=weight age;
output out=resid residual=r predicted=fit;
run;
quit;

/*Step 2: Plot the output of the new dataset*/
goptions reset=all;
proc univariate data=resid normal;
var r;
qqplot r / normal(mu=est sigma=est);
run;
