data web;
  input month : date9. Sales;
  format month date9.;
datalines;
01JAN2018 992.32
01FEB2018 1075.9
01MAR2018 1101.77
01APR2018 1124.05
01MAY2018 1103.05
01JUN2018 1097.44
01JUL2018 1095.19
01AUG2018 1031.61
01SEP2018 1020.58
01OCT2018 992.22
01NOV2018 1021.3
01DEC2018 1066.02
01JAN2019 1077.51
01FEB2019 1221.43
01MAR2019 1265.08
01APR2019 1292.98
01MAY2019 1224.4
01JUN2019 1192.25
01JUL2019 1170.53
01AUG2019 1134.74
01SEP2019 1124.79
01OCT2019 1108.93
01NOV2019 1153.79
01DEC2019 1176.4
01JAN2020 1280.51
01FEB2020 1360.05
01MAR2020 1389.41
01APR2020 1492.49
01MAY2020 1454.41
01JUN2020 1439.16
01JUL2020 1331.25
01AUG2020 1273.07
01SEP2020 1247.54
01OCT2020 1248.68
01NOV2020 1302.24
01DEC2020 1355.57
01JAN2021 1419.91
01FEB2021 1491.41
01MAR2021 1573.3
01APR2021 1661.31
01MAY2021 1596.78
01JUN2021 1589.5
01JUL2021 1534.76
01AUG2021 1415.7
01SEP2021 1419.69
01OCT2021 1450.67
01NOV2021 1386.46
01DEC2021 1510.35
01JAN2022 1612.89
01FEB2022 1689.41
01MAR2022 1806.43
01APR2022 1829.95
01MAY2022 1783.76
01JUN2022 1808.71
01JUL2022 1736.09
01AUG2022 1674.97
01SEP2022 1642.28
01OCT2022 1602.31
01NOV2022 1634.94
01DEC2022 1674.81
;
run;

data web;
	set web;
	
	trend=_n_;
	log_sales=log(Sales);
	M1 = (put(month,monname3.)='Jan');
  	M2 = (put(month,monname3.)='Feb');
  	M3 = (put(month,monname3.)='Mar');
  	M4 = (put(month,monname3.)='Apr');
  	M5 = (put(month,monname3.)='May');
  	M6 = (put(month,monname3.)='Jun');
  	M7 = (put(month,monname3.)='Jul');
  	M8 = (put(month,monname3.)='Aug');
  	M9 = (put(month,monname3.)='Sep');
  	M10= (put(month,monname3.)='Oct');
  	M11= (put(month,monname3.)='Nov');
  	M12= (put(month,monname3.)='Dec');
  	
  	lag_log_sales1=lag(log_sales);
  	lag_log_sales2=lag2(log_sales);
  	lag_log_sales3=lag3(log_sales);
  	lag_log_sales4=lag4(log_sales);
  	lag_log_sales5=lag5(log_sales);
  	lag_log_sales6=lag6(log_sales);
  	lag_log_sales7=lag7(log_sales);
  	lag_log_sales8=lag8(log_sales);
  	lag_log_sales9=lag9(log_sales);
  	lag_log_sales10=lag10(log_sales);
  	lag_log_sales11=lag11(log_sales);
  	lag_log_sales12=lag12(log_sales);
  	
Run;


Proc plot data=web;
	plot sales*month;
	plot log_sales*month;
Run;

Proc Reg Data=web;
	model log_sales=month / Spec;
run;

/* Testing Linearity, Independence of residuals using Ramsey and DurbinWatson Tests respectively that are available as options in Autoreg procedure  */

Proc Autoreg Data=web;
	model log_sales=month / RESET dwprob;
	output out=web r=residual_web;
Run;
/* Testing for Normality of residuals stored in the web data  */

Proc univariate data=web normal;
	var residual_web;
Run;

Proc reg Data=web;
	model log_sales=month M1-M11;
	output out=web r=residual_web;
Run;


Proc reg Data=web;
	model log_sales=month lag_log_sales1-lag_log_sales12;
	output out=web r=residual_web;
Run;

Proc reg Data=web;
	model log_sales=month lag_log_sales1 lag_log_sales12;
	output out=web r=residual_web;
Run;

data web;
	set web;
	log_log_sales=log(log_sales);
run;


