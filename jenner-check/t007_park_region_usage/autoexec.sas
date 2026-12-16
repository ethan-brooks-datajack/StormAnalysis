options obs=100; /* cap input rows for the captured run */

/* small stand-in for PG1.NP_FINAL: the three columns the script reads */
libname pg1 ".";
data pg1.np_final;
	length Region $ 13;
	do i=1 to 24;
		select (mod(i,4));
			when (0) Region="Alaska";
			when (1) Region="Intermountain";
			when (2) Region="Pacific West";
			otherwise Region="Southeast";
		end;
		DayVisits = 20000 + mod(i*7919,90000);
		Campers = 500 + mod(i*131,4000);
		output;
	end;
	drop i;
run;
