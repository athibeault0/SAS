/******
Adapted from: Homework10.2.sas
Written by: Arielle Thibeault
Date: February 5, 2023

This program reads national-park facility data via column input, derives a total
facilities count, and produces a grouped summary via PROC REPORT.

Adaptation for Jenner: the original `infile 'C:\...\natparks.dat'` (a course-provided
raw data file not shipped in this repo) is replaced with an inline DATALINES block
using the same column layout the INPUT statement expects (park name, type, region,
museum count, camping count), built from real U.S. national park names. All INPUT,
DATA step, and PROC REPORT logic is byte-identical to the original.
*****/
OPTIONS PS = 60 LS = 90 NODATE NONUMBER;
/**Mock data standing in for natparks.dat, laid out to the original column positions**/
DATA parks;
	input ParkName $ 1-21 @23 Type $ @26 Region $ @31 Museums @33 Camping;
	Facil = Museums + Camping;
	DATALINES;
Yellowstone           N  W    4 9
Yosemite              N  W    3 13
Everglades            N  E    2 6
Acadia                N  E    1 8
Denali                N  W    1 3
Shenandoah            N  E    2 4
;
RUN;
/**Creating and modifying the report output**/
PROC REPORT data = parks NOWINDOWS;
	TITLE 'National Parks';
	COLUMN Region Museums Camping Facil;
	DEFINE Region / group;
	DEFINE Museums / format = 2.0 width = 8 center;
	DEFINE Camping / format = 2.0 width = 8 center;
	DEFINE Facil / 'Facilities' format = 2.0 width = 10 center;
RUN;
