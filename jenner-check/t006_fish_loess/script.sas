/* Tests to check assumptions in linear regression
   DNS Data-related Workshop
   2015-02-13
   Daiva Nielsen and Luke Johnston */

/* mock sample of sashelp.fish's documented schema
   (Species Weight Length1 Length2 Length3 Height Width),
   substituted here because the hosted Jenner sashelp library does not
   include the sashelp.fish sample table -- see autoexec.sas */

/*Example of a non-parametric test that can handle the fish data: PROC LOESS*/

/*LOESS stands for Local Regression - a way of fitting curves to data. Strength of relationship between variables
depends on the fit of the curve. Does not generate a p-value, but instead gives a smoothing parameter (alpha).
Intermediate alphas represent the best fit (small alpha = over-fitting, large alpha = lack of fit).
Helpful info:
http://www.ats.ucla.edu/stat/sas/library/loesssugi.pdf
http://www.med.upenn.edu/beat/docs/Jacoby2000.pdf */

proc loess data=fish;
model length1 = weight;
run;
