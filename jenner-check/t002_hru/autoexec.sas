options obs=100; /* cap input rows for the captured run */

/* mock inputs standing in for the project's cohort and encounter tables */
libname sasfile "%sysfunc(pathname(work))";
libname projfile "%sysfunc(pathname(work))";

data sasfile.cohort;
    length patient_id $6 cohort $20;
    input patient_id $ cohort $ cohortn cohort1n;
    datalines;
P001 NOAC 1 1
P002 Warfarin 2 2
P003 Aspirin 3 2
;
run;

data projfile.encounter;
    length patient_id $6 encounter_type $12;
    format encounter_start_date datetime20.;
    input patient_id $ encounter_type $ encounter_start_date : datetime20.;
    datalines;
P001 Inpatient 05MAR2018:08:00:00
P001 Outpatient 10JUN2016:09:30:00
P002 Outpatient 14FEB2019:10:00:00
P002 ER 01DEC2023:12:00:00
P003 Inpatient 20SEP2020:07:15:00
P004 Outpatient 01JAN2019:09:00:00
;
run;
