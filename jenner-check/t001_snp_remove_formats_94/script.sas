/* proc contents below will show variables with their formats */
proc contents data=sashelp.cars;
run;

/* Copy the dataset to work library */
data work.temp_cars;
set sashelp.cars;
/* Strip formats by reassigning: date/money vars get blank format */
format Invoice MSRP;   /* clear numeric formats */
run;

/* proc contents below will show no formats on Invoice/MSRP */
proc contents data=work.temp_cars;
run;

/* Preview the result */
proc print data=work.temp_cars(obs=5);
run;
