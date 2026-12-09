options obs=100; /* cap input rows for the captured run */

/* sample data standing in for the original dane library */
libname dane '.';

data dane.ABT_SAM_BEH_TRAIN;
length cid 8 period $6 app_char_job_code $4 app_char_city $6 app_char_home_status $4 app_char_cars $3 app_char_marital_status $4;
infile datalines dsd;
input cid period $ app_char_job_code $ app_char_city $ app_char_home_status $ app_char_cars $ app_char_marital_status $
      agr9_Median_Cncr agr3_Sum_Inc beh_Max_Bal default_cus3 default_cus6 default_cus9 default_cus12;
datalines;
1,201901,A1,Lodz,OWN,1,M,12,.,500,0,0,.,.
2,201901,A2,,OWN,2,S,.,300,.,0,0,0,.
3,201902,,Krak,RENT,1,S,15,310,450,1,.,.,.
4,201904,A1,Lodz,RENT,,M,.,.,520,0,0,0,0
5,201905,B1,Warsaw,OWN,1,,18,280,.,.,1,0,0
6,201907,B2,Krak,OWN,3,M,20,.,610,0,0,.,1
7,201910,A1,Warsaw,,1,S,.,400,700,0,0,0,0
8,201911,A2,Lodz,RENT,2,M,11,390,.,1,1,.,.
9,202001,B1,Lodz,OWN,1,S,.,.,.,0,.,0,0
10,202002,B2,,OWN,,M,14,250,480,0,0,0,.
11,202004,A1,Krak,RENT,1,S,16,.,530,.,0,0,0
12,202008,A2,Warsaw,OWN,2,M,.,350,.,0,1,.,0
;
run;

data dane.ABT_SAM_BEH_VALID;
length cid 8 period $6 app_char_job_code $4 app_char_city $6 app_char_home_status $4 app_char_cars $3 app_char_marital_status $4;
infile datalines dsd;
input cid period $ app_char_job_code $ app_char_city $ app_char_home_status $ app_char_cars $ app_char_marital_status $
      agr9_Median_Cncr agr3_Sum_Inc beh_Max_Bal default_cus3 default_cus6 default_cus9 default_cus12;
datalines;
21,201901,A1,Lodz,OWN,1,M,.,310,505,0,0,.,.
22,201902,A2,Krak,RENT,2,S,13,.,.,0,.,0,.
23,201905,B1,,OWN,1,M,.,290,470,1,0,0,.
24,201907,B2,Warsaw,OWN,,S,17,.,.,0,0,.,0
25,201911,A1,Lodz,RENT,1,M,19,330,590,.,0,0,1
26,202001,A2,Krak,OWN,3,S,.,.,640,0,0,0,0
27,202004,B1,Lodz,,1,M,12,270,.,0,1,.,.
28,202008,B2,Warsaw,RENT,2,S,.,360,510,0,0,0,0
;
run;

data dane.dictionary;
length column_name $40 aggregation $8 var $12 stat $8 statc $8;
infile datalines dsd;
input column_name $ aggregation $ var $ stat $ statc $;
datalines;
agr9_Median_Cncr,agr9,Cncr,Median,Max
agr3_Sum_Inc,agr3,Inc,Sum,Sum
beh_Max_Bal,beh,Bal,Max,Max
default_cus3,def,Cus,Min,Min
default_cus6,def,Cus,Min,Min
default_cus9,def,Cus,Min,Min
default_cus12,def,Cus,Min,Min
;
run;
