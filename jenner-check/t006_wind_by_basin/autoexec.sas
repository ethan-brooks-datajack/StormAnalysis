options obs=100; /* cap input rows for the captured run */

/* small stand-in for PG1.STORM_FINAL: the two columns the script reads */
libname pg1 ".";
data pg1.storm_final;
	length BasinName $ 14;
	do i=1 to 30;
		select (mod(i,5));
			when (0) BasinName="North Atlantic";
			when (1) BasinName="West Pacific";
			when (2) BasinName="South Pacific";
			when (3) BasinName="North Indian";
			otherwise BasinName="South Indian";
		end;
		MaxWindMPH = 35 + mod(i*37,120);
		output;
	end;
	drop i;
run;
