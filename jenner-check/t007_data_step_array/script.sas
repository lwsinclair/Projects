* Source: DARRAY1.sas
* SAS Essentials 2nd Ed - Elliott & Woodward
* Illustrates the ARRAY statement in a DATA step;

TITLE "Example of using an ARRAY";
DATA A;
INPUT ONE TWO THREE FOUR;
ARRAY T{4} one two three four;
TSUM1=SUM(of one two three four);
TSUM3=SUM(of T{*});
DATALINES;
1 2 3 4
5 6 7 8
;
RUN;
proc print data=a;run;

TITLE;FOOTNOTE;
