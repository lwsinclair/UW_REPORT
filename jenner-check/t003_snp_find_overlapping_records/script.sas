/* Caller for SNP_Find overlapping records in two tables.sas */
/* Creates two mock policy tables and finds duplicate policy IDs */

/* Create two sample policy datasets with overlapping IDs */
data work.policies_2020;
   input pol_id $ 1-8;
   datalines;
POL-0001
POL-0002
POL-0003
POL-0004
POL-0005
;
run;

data work.policies_2021;
   input pol_id $ 1-8;
   datalines;
POL-0003
POL-0004
POL-0006
POL-0007
POL-0008
;
run;

/* Set up macro variables as the original script expects */
%let ID_Var   = pol_id;
%let _input1  = work.policies_2020;
%let _input2  = work.policies_2021;

/*      This code will find out if we have overlapping records based off of a unique record ID  */
proc sql;
   title 'A INTERSECT B';
   Create table overlap as select &ID_Var.  from &_input1.
   intersect
   select  &ID_Var. from &_input2.;
   select count(&ID_Var) as overlap_cnt from work.overlap;
QUIT;

proc print data=work.overlap;
   title 'Overlapping policy IDs';
run;
title;
