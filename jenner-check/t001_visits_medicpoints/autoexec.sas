/* cap input rows for the captured run */
options obs=100;

/* sample stand-ins for the NHIRD tables the script reads (the real tables are not in the repo) */
libname Opdte (work);
libname Ipdte (work);
libname Enrol (work);
libname Course (work);

%macro mkdata;
	%do m=1 %to 12;
		%let mm=%sysfunc(putn(&m,z2.));
		data Opdte.h_nhi_opdte103&mm._10;
			length id $4;
			do i=1 to 4;
				id=put(i+&m-1,z4.);
				fee_ym="103&mm"; appl_type="1"; appl_date=20140100+&m; case_type="A1";
				seq_no=i; hosp_id="H00"||put(i,1.);
				t_dot=100*i+&m;
				output;
			end;
			drop i;
		run;
		data Enrol.H_nhi_enrol103&mm;
			length id $4;
			do i=1 to 12;
				id=put(i,z4.);
				output;
			end;
			drop i;
		run;
	%end;
%mend;
%mkdata

data Ipdte.H_nhi_ipdte103;
	length id $4;
	do i=1 to 6;
		id=put(i*2,z4.);
		med_dot=1000*i;
		output;
		if mod(i,2)=0 then do; med_dot=500; output; end;
	end;
	drop i;
run;
