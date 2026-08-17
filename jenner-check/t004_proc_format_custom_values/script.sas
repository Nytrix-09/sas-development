/* Program to create SAS dataset Payroll  with 10 observations. */
data payroll;
input employeeID $ Fname $ Lname $ Gender $ jobTitle $ country $ Qualification $ birthDate yymmdd8. Salary hireDate yymmdd8.;
datalines;
1 Ruby Wharton F Manager UK Undergrad 19981001 40000 20200605
2 Toby Brown M SalesRepI USA Postgrad 19960520 60000 20200510
3 Decker Becker M SalesManager RU Diploma 19980605 30000 20200207
4 Joseph Andrew M SalesRepII IND Diploma 19950718 90000 20200316
5 Michael Scott M Manager UK Postgrad 20000101 120000 20201209
6 Stormie Jenner F SalesRepII RU Postgrad 19980306 40000 20201002
7 Floyd Mayweather M SalesRepI IND Undergrad 19960607 50000 20200630
8 Vettel Sabastian M SalesRepII RU Undergrad 19991201 20000 20200710
9 Richard Mills M SalesRepI UK Diploma 20000228 50000 20200408
10 Rowley Preston F Manager USA Postgrad 19980903 70000 20200608
run;

*Formatting country codes with full length country names in the payroll dataset;
proc print data=payroll;
var employeeId Lname Fname Country;
run;

proc format;
value $country
'IND' = 'India'
'UK' = 'England'
'USA' = 'United States'
'RU' = 'Russia';
run;

proc print data=payroll;
format country $country.;
var employeeId Lname Fname Country;
run;

*Creating tiers and class bifurcation for salary variable in payroll dataset;
proc format;
value tier 0 - 50000='Tier1'
		   50000 - 75000 ='Tier2'
		   75000 - 150000='Tier3';
run;
proc print data=payroll;
format salary tier.;
run;

proc format;
value class low-<50000='Class A'
            50000-<75000='Class B'
            75000-high='Class C';
run;

*Keeping length of first name to 2 characters;
proc print data=payroll;
format fname $2. salary class.;
run;
