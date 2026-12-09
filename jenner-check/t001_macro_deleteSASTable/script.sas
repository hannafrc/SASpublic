
%macro deleteSASTable(NAME=, SASLIB=);
/*	
	Makro usuwa wskazaną tabelę SASową.

	Przykład: 
				%deleteSASTable(NAME=CLASS, SASLIB=WORK); 
*/
	proc datasets library=&SASLIB.;
	   delete &NAME.;
	run;

%mend deleteSASTable;

/* caller: build a work table, delete it with the macro, check it is gone */
data work.class_copy;
   set sashelp.class;
run;

%deleteSASTable(NAME=CLASS_COPY, SASLIB=WORK);

%put NOTE: exists after delete = %sysfunc(exist(work.class_copy));

proc datasets library=work nolist;
   contents data=_all_ nodetails;
run;
