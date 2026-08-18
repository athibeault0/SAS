/******
Adapted from: Homework11.sas
Written by: Arielle Thibeault
Date: February 8, 2023

This program reads in the ICDB backhem teaching data set, creates summarizing variables,
and produces two reports using PROC MEANS and PROC PRINT with formatting.

Adaptation for Jenner: the original `set 'C:\...\backhem.sas7bdat'` (a course-provided,
already-de-identified teaching dataset the author doesn't ship in this repo) is replaced
with a small inline DATALINES block matching the same column shape (race code, mcv value)
so the MEANS/FORMAT/PRINT logic below is exercised unmodified. All PROC logic is
byte-identical to the original.
*****/
OPTIONS PS = 60 LS = 80 NODATE NONUMBER;
/**Mock data standing in for the course-provided backhem.sas7bdat (race code + mcv value)**/
DATA temp;
	input race mcv;
	if race = . then delete; *removes any missing race values;
	DATALINES;
1 88.2
1 91.4
2 85.0
2 89.9
3 79.5
3 83.1
3 90.2
4 92.6
4 88.8
4 95.1
5 84.4
6 90.0
6 87.7
;
RUN;
/**Format for race variable**/
PROC FORMAT;
	VALUE racefmt 1 = 'AmIndian'
	2 = 'Asian'
	3 = 'Black'
	4 = 'Caucasian'
	5 = 'Multi-racial'
	6 = 'Other';
RUN;
/**Initial printed summary data set with added vairables**/
PROC MEANS data = temp maxdec = 2 mean std min max;
	VAR mcv;
	CLASS race;
	OUTPUT OUT = summary /**outputs our desired summary data set**/
		min = minmcv
		max = maxmcv
		N = n
		median = medmcv;
	FORMAT race racefmt.;
RUN;
/**Secondary set of procedures to get our final output.
   We do this section separately because the previously desired report format works best with the CLASS sorting and to achieve a 'no total row' for our future output, we need to use the SORT then BY statements**/
PROC SORT data = temp out = temp1;
   BY race;
RUN;
PROC MEANS data = temp1 maxdec = 2 mean std min max NOPRINT;
	VAR mcv;
	BY race;
	OUTPUT OUT = summary /**again, outputs our desired summary data set**/
		min = minmcv
		max = maxmcv
		N = n
		median = medmcv;
	FORMAT race racefmt.;
RUN;
/**Final printed summary data set with formatting**/
PROC PRINT data = summary NOOBS LABEL SPLIT = '/';
	VAR race minmcv medmcv maxmcv n;
	TITLE 'The summary data set';
	LABEL race = 'Race'
			minmcv = 'Minimum/MCV'
			medmcv = 'Median/MCV'
			maxmcv = 'Maximum/MCV'
			n = 'Sample/Size';
RUN;
