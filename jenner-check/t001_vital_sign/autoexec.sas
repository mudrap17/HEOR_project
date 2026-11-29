options obs=100; /* cap input rows for the captured run */

/* mock inputs standing in for the project's cohort_3 and sasfile.vital_sign tables */
libname sasfile "%sysfunc(pathname(work))";

data cohort_3;
    length patient_id $6 cohort $20;
    format index_date death_date date9.;
    input patient_id $ cohort $ index_date : date9. death_date : date9. cohortn cohort1n;
    datalines;
P001 NOAC 10JAN2018 . 1 1
P002 Warfarin 12FEB2019 01JUN2019 2 2
P003 NOAC 03MAR2017 . 1 1
;
run;

data sasfile.vital_sign;
    length patient_id $6 loinc $8;
    format vital_date date9.;
    input patient_id $ loinc $ vital_date : date9. value;
    datalines;
P001 8462-4 20DEC2017 82
P001 8462-4 15JAN2018 80
P001 8462-4 20MAR2018 78
P001 8480-6 15JAN2018 130
P001 8480-6 20MAR2018 124
P001 8867-4 15JAN2018 72
P002 8462-4 20JAN2019 90
P002 8462-4 01MAR2019 85
P002 8462-4 01AUG2019 70
P002 8480-6 01MAR2019 140
P003 8462-4 01MAR2017 75
P003 8462-4 01JUN2017 77
P003 8480-6 01JUN2017 120
P003 8480-6 01DEC2017 118
;
run;
