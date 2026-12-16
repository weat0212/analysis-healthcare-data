/* cap input rows for the captured run */
options obs=100;

/* sample stand-ins for the NHIRD tables the script reads (the real tables are not in the repo) */
libname Opdte (work);
libname Ipdte (work);
libname Enrol (work);
libname HW (work);

%macro mkdata;
	%do m=1 %to 12;
		%let mm=%sysfunc(putn(&m,z2.));
		data Opdte.h_nhi_opdte103&mm._10;
			length id $4 ICD9CM_1-ICD9CM_3 $5;
			do i=1 to 3;
				id=put(i+&m-1,z4.);
				ICD9CM_1="25000"; ICD9CM_2=""; ICD9CM_3="";
				if mod(i+&m,4)=0 then ICD9CM_1="41011";
				else if mod(i+&m,4)=1 then ICD9CM_2="4139";
				else if mod(i+&m,4)=2 then ICD9CM_3="41401";
				output;
			end;
			drop i;
		run;
	%end;
%mend;
%mkdata

data Ipdte.H_nhi_ipdte103;
	length id $4 ICD9CM_1-ICD9CM_5 $5;
	do i=1 to 10;
		id=put(i,z4.);
		ICD9CM_1="4019"; ICD9CM_2=""; ICD9CM_3=""; ICD9CM_4=""; ICD9CM_5="";
		if mod(i,5)=0 then ICD9CM_2="41001";
		else if mod(i,5)=1 then ICD9CM_4="4111";
		else if mod(i,5)=2 then ICD9CM_5="41400";
		output;
		if i<4 then output;
	end;
	drop i;
run;
