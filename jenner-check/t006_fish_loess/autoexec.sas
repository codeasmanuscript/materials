options obs=100;
/* cap input rows for the captured run */

/* SAScodeAssumptions-fish.sas reads sashelp.fish throughout. The hosted
   Jenner sashelp library does not currently ship sashelp.fish (filed
   upstream as a compatibility gap), so this bundle substitutes a small
   sample built to sashelp.fish's own documented schema and value ranges
   (Species Weight Length1 Length2 Length3 Height Width; SAS/STAT User's
   Guide, "Sashelp Data Sets"), so the script's own PROC LOESS logic runs
   unmodified against real-shaped data. */
data fish;
  length Species $10;
  input Species $ Weight Length1 Length2 Length3 Height Width;
  datalines;
Bream 242.0 23.2 25.4 30.0 38.4 13.4
Bream 290.0 24.0 26.3 31.2 40.0 13.8
Bream 340.0 23.9 26.5 31.1 39.8 15.1
Bream 363.0 26.3 29.0 33.5 38.0 13.3
Bream 430.0 26.5 29.0 34.0 36.6 15.1
Roach 40.0 12.9 14.1 16.2 25.6 14.0
Roach 69.0 16.5 18.2 20.3 26.1 13.9
Roach 78.0 17.4 18.7 21.2 26.3 13.7
Roach 87.0 18.5 20.0 22.4 27.8 15.3
Roach 120.0 19.4 21.0 23.7 25.8 14.2
Perch 5.9 7.5 8.4 8.8 24.0 16.0
Perch 32.0 12.5 13.7 14.7 24.3 15.3
Perch 78.0 16.8 18.7 19.4 26.6 14.6
Perch 90.0 17.4 19.4 20.5 26.5 14.9
Perch 120.0 18.6 20.6 22.2 28.0 16.1
Perch 145.0 19.5 21.5 23.5 25.3 17.3
Perch 200.0 21.2 23.0 25.0 26.7 15.9
Perch 300.0 23.5 25.7 27.6 25.9 14.7
Pike 200.0 30.0 32.3 34.8 16.0 9.7
Pike 300.0 32.3 34.8 37.3 14.8 10.0
Pike 456.0 40.0 42.5 45.5 16.3 9.7
Pike 685.0 44.0 46.6 49.6 13.6 9.5
Smelt 6.7 9.3 9.8 10.8 16.1 10.0
Smelt 9.9 10.4 11.3 11.8 16.1 11.7
Smelt 12.2 11.3 11.8 13.1 16.9 11.3
Smelt 13.4 11.4 12.0 13.2 20.0 12.2
Whitefish 270.0 24.1 26.5 29.3 39.2 13.4
Whitefish 270.0 25.6 28.0 30.8 43.5 13.8
Whitefish 306.0 25.6 28.0 30.8 33.5 12.0
;
run;
