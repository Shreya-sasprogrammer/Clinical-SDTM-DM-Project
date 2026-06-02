data dmraw;
	infile datalines dlm=',' dsd truncover;
	length STUDYID $8 SITEID $4 SUBJID $6 USUBJID $20 SEX $1 RACE $20 ETHNIC $20 COUNTRY $3;
	informat BIRTHDT DATE9. RFSTDAT DATE9. RFENDAT DATE9.;
 	format BIRTHDT RFSTDAT RFENDAT DATE9.;
	input STUDYID SITEID SUBJID USUBJID SEX RACE ETHNIC COUNTRY BIRTHDT RFSTDAT RFENDAT ARMCD $ ARM $;
	datalines;
	ST01,1001,001,ST01-1001-001,M,WHITE,NOT HISPANIC,USA,01JAN1980,05MAY2024,15MAY2024,ARM1,Placebo
	ST01,1001,002,ST01-1001-002,F,ASIAN,NOT HISPANIC,CAN,10FEB1975,06MAY2024,16MAY2024,ARM2,Drug X
	ST01,1002,003,ST01-1002-003,M,BLACK,HISPANIC,USA,22MAR1990,07MAY2024,17MAY2024,ARM1,Placebo
	ST01,1002,004,ST01-1002-004,F,WHITE,NOT HISPANIC,GBR,30APR1985,08MAY2024,18MAY2024,ARM2,Drug X
;
run;


proc sql;
	create table dm as select
	STUDYID LABEL="Study Identifier" ,
	"DM" as DOMAIN length=2 Label="Domain Abbreviation",
	strip(USUBJID) AS USUBJID length=20 label="Unique Subject Identifier",
	SUBJID length=6 label="Subject Identifier for the Study",
    SITEID length=4 label="Study Site Identifier",
	put(birthdt , yymmdd10.) as BRTHDTC length=10 label="Birth Date\Time in ISO 8601",
	int((rfstdat - birthdt)/365.25)as AGE  label="Age",
	"YEARS" as AGEU length=10 label="Age Units",
	SEX label="Sex",
    RACE label="Race",
    ETHNIC label="Ethnicity",
    COUNTRY label="Country Code",
	put(rfstdat ,yymmdd10.) as RFSTDTC Length=10 label="Subject Reference Start Date\Time",
	put(rfendat ,yymmdd10.) as RFENDTC Length=10 label="Subject Reference End Date\Time",
	ARMCD label="Planned Arm Code",
    ARM label="Planned Arm"
	from dmraw;
quit;

proc contents data=dm position;
run;

Proc print data=dm noobs label;
	title 'Sample SDTM DM Domain Dataset';
run;