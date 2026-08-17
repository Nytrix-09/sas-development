proc sort data = sashelp.stocks out=sortstock;
by descending volume;
run;

*formatting for SASHELP.stock dataset;

*Dollar9.2, Dollar8. Dollar12.,Dollar5.2;
proc print data = work.sortstock;
format high Dollar9.2 low Dollar8. close Dollar12. adjclose Dollar5.2;
var stock high low close volume adjclose;
run;

*Comma12.2;
proc print data = work.sortstock;
format volume Comma12.2;
var stock volume;
run;

*Comma8.;
proc print data = work.sortstock;
format volume Comma8.;
var stock volume;
run;

*Commax12.2;
proc print data = work.sortstock;
format volume Commax12.2;
var stock volume;
run;

*MMDDYY8;
proc print data = work.sortstock;
format date MMDDYY8.;
run;

*DDMMYY10;
proc print data = sashelp.stocks;
format date DDMMYY10.;
run;

*date9 length;
proc print data = sashelp.stocks;
format date date9.;
run;

*month and year 7 length(monyy7);
proc print data = sashelp.stocks;
format date Monyy7.;
run;

*year length 4;
proc print data = sashelp.stocks;
format date Year4.;
run;
