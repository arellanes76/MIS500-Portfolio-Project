*Create subset of data called DIAB_INSEC from PUBLIB.H201 dataset;
DATA DIAB_INSEC;
	SET puflib.h201;
*Subset of data includes adults 18 and older who have a diabetes diagnosis 
of Yes or No;
	IF DOBYY LE 1999 AND (DIABDX EQ 1 OR DIABDX EQ 2);
*Runs code;
RUN;

*Creats MEANS summary statistics;
PROC MEANS DATA=DIAB_INSEC;
RUN;

PROC TTEST DATA=diab_insec SIDES=2 ALPHA=0.05 H0=0;
	TITLE "Two Sample T-Test";
	CLASS DIABDX;
	VAR POVLEV17;
RUN;