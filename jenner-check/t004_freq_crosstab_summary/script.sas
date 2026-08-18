/******
Adapted from: Homework12.3.sas
Written by: Arielle Thibeault
Date: February 9, 2023

This program reads background survey data, uses PROC FREQ to capture summary
statistics for each combination of sex and marital status into a dataset (rather
than printing the crosstab directly), then prints that summary dataset with
formatting applied.

Adaptation for Jenner: the original `set 'C:\...\back.sas7bdat'` (a course-provided
teaching dataset not shipped in this repo) is replaced with a small inline DATALINES
block matching the same two-column shape (sex code, marital-status code) so the
FREQ/FORMAT/PRINT logic below is exercised unmodified. All PROC logic is
byte-identical to the original.
*****/
OPTIONS PS = 60 LS = 80 NODATE NONUMBER;
/**Mock data standing in for back.sas7bdat (sex code, marital status code)**/
DATA summary;
	input sex mar_st;
	DATALINES;
1 1
1 2
1 4
2 1
2 1
2 3
2 5
1 6
2 2
1 1
;
RUN;
/**Setting up but not printing the two-way Frequency Table. This output saves over the current "summary" data set**/
PROC FREQ data=summary;
	TABLE sex*mar_st/list out=summary NOCUM NOPRINT SPARSE;
RUN;
/**Setting up formatting for the variables sex and mar_st**/
PROC FORMAT;
	VALUE sexfmt 1 = 'Male'
				2 = 'Female';

	VALUE marfmt 1 = 'Married'
				2 = 'Partner'
				3 = 'Separated'
				4 = 'Divorced'
				5 = 'Widowed'
				6 = 'Never';
RUN;
/**Printing the new summary data set with formatting**/
PROC PRINT data=summary;
	TITLE 'Summary data set';
	FORMAT sex sexfmt.;
	FORMAT mar_st marfmt.;
RUN;
