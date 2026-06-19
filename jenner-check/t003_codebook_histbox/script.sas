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

* Codebook continuous graphic -- adapted from Macros/cb_makerow.sas.;
* Builds the histogram-over-boxplot panel with PROC TEMPLATE GTL and SGRENDER.;
* The cosmetic outlier SYMBOLCHAR glyph is omitted -- lattice and plots unchanged.;
%let name = msrp;

proc template;
   define statgraph hist;
   begingraph;
      layout lattice / rowweights=(0.80 0.20) columndatarange=union;
         layout overlay /
               yaxisopts=(
                  linearopts=(tickvalueformat=percent.)
                  display=(ticks tickvalues)
                  );
            histogram msrp /
               scale=proportion
               binaxis=false
               fillattrs=(color=lightgray)
               ;
         endlayout;
         layout overlay;
            boxplot y=msrp /
               orient=horizontal
               boxwidth=0.9
               fillattrs=(color=lightgray)
               whiskerattrs=(color=black)
               meanattrs=(color=black)
               display=(CAPS FILL MEDIAN OUTLIERS)
               ;
         endlayout;
      endlayout;
   endgraph;
   end;
run;

proc sgrender data=examples_cars template=hist;
run;
