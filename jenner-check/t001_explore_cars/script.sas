proc print data=sashelp.cars(obs=10);
	var Make Model Type MSRP;
run;

proc means data=sashelp.cars;
	var EngineSize Horsepower MPG_City MPG_Highway;
run;

proc univariate data=sashelp.cars;
	var MPG_Highway;
run;

proc freq data=sashelp.cars;
	tables Origin Type DriveTrain;
run;
