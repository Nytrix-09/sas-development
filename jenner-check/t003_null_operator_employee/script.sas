*Employee Dataset;
data Employee;
input EmpID EmpFName $ EmpLName $ EmpGen $ Salary;
datalines;
1 Markk Twain Male 95000
2 Jack Frost Male 79500
3 Linda Brooks Female 88800
4 Melinda Jones Female  72000
5 Joel Sinfried Male ""
;

*NULL opearator;
proc print data=WORK.Employee noobs;
where Salary is null;
run;
