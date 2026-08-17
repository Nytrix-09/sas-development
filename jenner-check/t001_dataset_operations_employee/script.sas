*Employee Dataset;
data Employee;
input EmpID EmpFName $ EmpLName $ EmpGen $ Salary;
datalines;
1 Markk Twain Male 95000
2 Jack Frost Male 79500
3 Linda Brooks Female 88800
Melinda Jones Female  72000
Joel Sinfried Male 82000
;

proc print data = WORK.Employee noobs;
run;

proc contents data = WORK.Employee;
run;

*Creating and Displaying Company Dataset;
data Company;
input CompID CompName $ Country $ CMMLevel $ NumberofHeadquarter;
datalines;
1 Netflix Washington 6 2
2 Amazon Seattle 8 6
3 Google California 7 8
5 IBM NewYork 5 2
6 Sigma6 Texas 4 1
;

proc print data = WORK.Company noobs;
run;

proc contents data = WORK.Company;
run;
