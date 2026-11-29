proc sort data=sasfile.cohort;
    by patient_id;
run;

proc sort data=projfile.encounter;
    by patient_id;
run;

data HRU_1;
    merge sasfile.cohort(in=a) projfile.encounter;
    by patient_id;
    if a;
run;

data HRU_2;
    set HRU_1;
    where '01Jan2017'd <= datepart(encounter_start_date) <= '30Nov2022'd;
    keep patient_id encounter_type cohort cohortn cohort1n;
run;
