/* Check if a table exists; create it only if it does not exist */
/* Adapted from SNP_Table exists code.sas — uses work library instead of UW_Data */

%IF %sysfunc(exist(work.tblRecords, data)) %THEN %DO;
   %put NOTE: work.tblRecords already exists — skipping creation.;
%END;
%ELSE %DO;

proc sql;
   create table work.tblRecords
          (Records num, tblName char(32), timestamp num
           informat=DATETIME19. format=DATETIME19., Analyst char(32));
quit;

   %put NOTE: work.tblRecords was created.;
%END;

/* Verify we can see it */
proc contents data=work.tblRecords;
run;

/* Run the check a second time — table now exists, should skip creation */
%IF %sysfunc(exist(work.tblRecords, data)) %THEN %DO;
   %put NOTE: Second check — work.tblRecords exists as expected.;
%END;
%ELSE %DO;
   %put ERROR: work.tblRecords should exist but does not.;
%END;
