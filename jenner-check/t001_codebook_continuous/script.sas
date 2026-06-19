data examples_cars;
   infile datalines dsd truncover;
   length make $13 model $40 type $8 origin $6 drivetrain $5;
   input make $ model $ type $ origin $ drivetrain $ msrp horsepower mpg_city length;
   datalines;
Acura,MDX,SUV,Asia,All,36945,265,17,189
Acura,RSX Type S,Sedan,Asia,Front,23820,200,24,172
Audi,A4 1.8T,Sedan,Europe,Front,25940,170,22,179
Audi,A6 3.0,Sedan,Europe,Front,36640,220,18,192
BMW,X3 3.0,SUV,Europe,All,37000,225,16,180
BMW,330i,Sedan,Europe,Rear,35495,225,20,176
Buick,Rainier,SUV,USA,All,37895,275,15,193
Cadillac,CTS,Sedan,USA,Rear,30835,255,18,190
Chevrolet,Corvette,Sports,USA,Rear,44535,350,18,180
Chevrolet,Malibu,Sedan,USA,Front,18995,145,24,188
Dodge,Neon SE,Sedan,USA,Front,13670,132,29,174
Ford,Focus ZX3,Wagon,USA,Front,13270,130,26,168
Honda,Accord,Sedan,Asia,Front,19860,160,26,190
Honda,Civic,Sedan,Asia,Front,17900,127,32,175
Hyundai,Elantra,Sedan,Asia,Front,13839,138,26,178
Jaguar,XJ8,Sedan,Europe,Rear,59995,294,18,200
Kia,Optima LX,Sedan,Asia,Front,16040,138,24,186
Lexus,GX 470,SUV,Asia,All,45700,235,15,188
Mazda,MX-5 Miata,Sports,Asia,Rear,22388,142,23,156
Mercedes-Benz,C230,Sedan,Europe,Rear,30600,189,21,178
Nissan,Altima,Sedan,Asia,Front,17249,175,26,192
Toyota,Camry,Sedan,Asia,Front,20510,157,24,189
Toyota,Corolla,Sedan,Asia,Front,15295,130,32,178
Volkswagen,Jetta,Sedan,Europe,Front,18715,115,24,172
Volvo,S40,Sedan,Europe,Front,25135,170,22,176
;
run;

* Codebook continuous summary -- adapted from Macros/cb_calcstats.sas (means case).;
* Reports the codebook statistic set mean stddev min q1 median q3 max and builds;
* the two strip-text lines stats1 and stats2 shown beside each continuous variable.;
title "Codebook continuous summary: MSRP, HORSEPOWER, MPG_CITY, LENGTH";

proc means data=examples_cars mean stddev min q1 median q3 max maxdec=1;
   var msrp horsepower mpg_city length;
run;

proc means data=examples_cars noprint;
   var msrp;
   output out=cb_stats(drop=_type_ _freq_)
      mean=Mean stddev=StdDev min=Min q1=Q1 median=Median q3=Q3 max=Max;
run;

data _null_;
   set cb_stats;
   length stats1 stats2 $200;
   stats1 = 'Mean (StdDev) = ' || compress(put(Mean,best.)) || ' (' || compress(put(StdDev,best.)) || ')     '
      || 'Min, Max = ' || compress(put(Min,best.)) || ', ' || compress(put(Max,best.));
   stats2 = 'Median [Q1, Q3] = ' || compress(put(Median,best.)) || ' [' || compress(put(Q1,best.)) || ', ' || compress(put(Q3,best.)) || ']';
   put stats1=;
   put stats2=;
run;

proc print data=cb_stats noobs; run;
