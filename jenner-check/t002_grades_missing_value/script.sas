/******
Adapted from: Homework7.sas
Written by: Arielle Thibeault

This program reads student exam grades via column input, including one deliberately
malformed numeric value ("9O" with a letter O instead of a zero), and computes an average.
Unmodified from the original except this header.
*****/
DATA grades;
	input student $ 1-5 g1 7-9 g2 11-13;
	avg = (g1+g2)/2;
	DATALINES;
Smith 100 9O
Jones  84 86
Black  95 75
White  90  .
;
RUN;
PROC PRINT data = grades;
RUN;
