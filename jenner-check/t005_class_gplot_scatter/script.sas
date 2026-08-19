/* Tests to check assumptions in linear regression
   DNS Data-related Workshop
   2015-02-13
   Daiva Nielsen and Luke Johnston */

/*5) Influence/outliers*/
/*Visual inspection of scatterplot -- this is the more complex code to make a scatterplot.
Using the code from "1) Model Fit" will also work.*/
proc gplot data=sashelp.class;
plot height*weight=1 / vaxis=axis1;
run;
quit;
