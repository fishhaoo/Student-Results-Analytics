data edudata;
	infile datalines dlm=',';
	input Gender Subject MidTermTest Login DiscussionMarks OnTimeSubmission AbsenceDays FinalExamMarks FinalExamPass;
	datalines;
1,Math,62,49,43,1,1,62.77,1
1,BM,70,63,93,1,0,81.95,1
1,Math,74,25,29,0,0,57.44,1
0,English,35,30,13,0,1,30.35,0
0,IT,87,72,89,1,1,92.72,1
0,English,70,32,29,1,1,51.53,1
1,BM,82,3,73,0,0,95.73,1
0,English,34,12,17,0,1,33.15,0
1,IT,67,14,57,0,1,64.26,1
0,Science,85,52,43,1,0,70.66,1
0,Math,90,55,19,1,0,50.52,1
1,Math,80,95,70,1,0,92.7,1
1,Math,86,15,85,0,1,84.45,1
1,Math,79,14,80,0,1,79.61,1
1,BM,50,29,23,0,0,52.14,1
0,English,74,32,17,0,1,42.06,0
0,IT,17,0,30,0,1,39.23,0
0,English,15,18,19,0,1,27.75,0
1,IT,75,28,90,1,0,98.37,1
1,IT,27,52,34,1,1,48.16,0
0,BM,87,50,41,0,0,66.52,1
1,English,82,82,70,1,0,92.93,1
0,Science,80,66,51,1,0,73.91,1
0,Math,51,10,40,1,0,51.66,1
0,IT,80,11,70,1,1,70.66,1
;
run;

/** backward selection method **/
proc reg data=edudata;
	model FinalExamMarks = MidTermTest Login DiscussionMarks OnTimeSubmission AbsenceDays / selection=backward;
	title 'Edu data: using backward selection';
run;
