title "Blood Pressure by Cholesterol Status";
proc freq data=sashelp.heart;
	tables BP_Status*Chol_Status;
run; 
title; 
