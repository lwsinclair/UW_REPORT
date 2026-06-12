/* Create a table with specific variable lengths using PROC SQL */
/* Adapted from SNP_Create new table using proc sql to specificy variable lengths.sas */
/* Original used UW_Data libname; here we use work library */
proc sql;
   create table work.tblRecords
          (Records num, tblName char(32),
           timestamp num informat=DATETIME19. format=DATETIME19.,
           Analyst char(32));
quit;

/* Verify the table was created with correct column definitions */
proc contents data=work.tblRecords;
run;

/* Insert a sample row using a subquery to get current datetime */
proc sql;
   insert into work.tblRecords (Records, tblName, Analyst)
   values (42, 'PREM_LOSS_CLEAN', 'Bailey');
quit;

/* Show the result */
proc print data=work.tblRecords;
run;

/* Clean up */
proc sql;
  delete from work.tblRecords;
quit;

proc print data=work.tblRecords;
   title 'After delete - should be empty';
run;
title;
