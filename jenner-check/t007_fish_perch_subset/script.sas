/* Tests to check assumptions in linear regression
   DNS Data-related Workshop
   2015-02-13
   Daiva Nielsen and Luke Johnston */

/* mock sample of sashelp.fish's documented schema
   (Species Weight Length1 Length2 Length3 Height Width),
   substituted here because the hosted Jenner sashelp library does not
   include the sashelp.fish sample table -- see autoexec.sas */

/*Analyses specifically on Perch species -- still not fit for linear regression*/

/*Model Fit*/
proc sgplot data=fish;
scatter x=weight y=length1;
where species="Perch";
run;

/*Residual Distribution -- 2 step process*/
proc reg data=fish;
model length1=weight;
output out=resid residual=r predicted=fit;
where species="Perch";
run;
quit;

goptions reset=all;
proc univariate data=resid normal;
var r;
qqplot r / normal(mu=est sigma=est);
run;

/*Residual Variance*/
proc reg data=fish;
model length1=weight;
plot r.*p.;
where species="Perch";
run;
quit;
