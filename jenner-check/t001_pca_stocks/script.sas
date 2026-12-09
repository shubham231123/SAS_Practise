* Read in data on 19 stocks (inline sample standing in for Stock data.xlsx);
data stocks;
  input P_E PROFIT GROWTH;
datalines;
10 5 3
12 6 4
8 4 2
15 9 6
11 5 5
9 3 2
14 8 7
13 7 5
;
run;

* Extract principal components of stocks data;
proc princomp data=stocks;
  var P_E   PROFIT   GROWTH;
RUN; 
