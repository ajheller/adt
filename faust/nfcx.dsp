declare name		"nfcx";
declare version 	"1.2x";
declare author 		"AmbisonicDecoderToolkit";
declare license 	"BSD 3-Clause License";
declare copyright	"(c) Aaron J. Heller 2013, 2017";

m = environment {
  // from the old math.lib
  take (1, (xs, xxs)) = xs;
  take (1, xs) = xs;
  take (nn, (xs, xxs)) = take (nn-1, xxs);

  bus(2) = _,_; // avoids a lot of "bus(1)" labels in block diagrams
  bus(n) = par(i, n, _);

  SR = min(192000, max(1, fconstant(int fSamplingFreq, <math.h>)));
  //PI = 3.1415926535897932385;
  // quad precision value
  PI = 3.14159265358979323846264338327950288;
};

// m.SR from math.lib is an integer, we need a float
SR = float(m.SR);

temp_celcius = 20;                        
c = 331.3 * sqrt(1.0 + (temp_celcius/273.15)); // speed of sound m/s



//process = _,_:nfc1x(1.0, 1), nfc1(1,1.0) :_,_;
spkr = hslider("spkr dist [unit:meters]", 1, 0.5, 4.0, 0.1);

process = nfcn(1,spkr), nfc1(spkr, 1.0), nfcn(2,spkr), nfc2(spkr, 1.0), nfcn(3,spkr), nfc3(spkr, 1.0),
	  nfcn(4,spkr), nfc4(spkr, 1.0), nfcn(5,spkr), nfc5(spkr, 1.0), nfc5o(spkr);

//nfc1n(radius) = nfc1x(radius, 1.0);

//nfc2n(radius) = nfc2x(radius, 3.0, 3.0);

//nfc3n(radius) = nfc2x(radius, 3.677814645373914, 6.459432693483369) :
//	        nfc1x(radius, 2.322185354626086);
		
//nfc4n(radius) = nfc2x(radius, 4.207578794359250, 11.487800476871168) :
//	        nfc2x(radius, 5.792421205640748, 9.140130890277934);
		
//nfc5n(radius) = nfc2x(radius, 4.649348606363304, 18.156315313452325) :
//	        nfc2x(radius, 6.703912798306966, 14.272480513279568) :
//		nfc1x(radius, 3.646738595329718);

nfc5o(radius) = nfc2x(radius, 4.649348606363304, 18.156315313452325) :
	        nfc2x(radius, 6.703912798306966, 14.272480513279568) :
		nfc2x(radius, 3.646738595329718, 0.0);

nfcn(1, radius) = 
	 nfc1x(radius, 1);

nfcn(2, radius) = 
	 nfc2x(radius, 3, 3);

nfcn(3, radius) = 
	 nfc2x(radius, 3.67781464537391, 6.45943269348336) :
	 nfc1x(radius, 2.32218535462609);

nfcn(4, radius) = 
	 nfc2x(radius, 4.20757879435926, 11.4878004768712) :
	 nfc2x(radius, 5.79242120564075, 9.14013089027794);

nfcn(5, radius) = 
	 nfc2x(radius, 4.64934860636328, 18.1563153134522) :
	 nfc1x(radius, 3.64673859532964) :
	 nfc2x(radius, 6.70391279830707, 14.27248051328);

nfcn(6, radius) = 
	 nfc2x(radius, 5.03186449562164, 26.514025344068) :
	 nfc2x(radius, 7.47141671265168, 20.8528231773968) :
	 nfc2x(radius, 8.4967187917267, 18.8011305895703);

nfcn(7, radius) = 
	 nfc2x(radius, 5.37135375788652, 36.5967851568778) :
	 nfc2x(radius, 8.14027832727618, 28.9365460932629) :
	 nfc1x(radius, 4.97178685852777) :
	 nfc2x(radius, 9.51658105630951, 25.6664447527706);

nfcn(8, radius) = 
	 nfc2x(radius, 5.67796789779518, 48.4320186526374) :
	 nfc2x(radius, 8.73657843440522, 38.5692532750951) :
	 nfc2x(radius, 10.4096815812733, 33.9347400851831) :
	 nfc2x(radius, 11.1757720865263, 31.9772252582785);

nfcn(9, radius) = 
	 nfc2x(radius, 5.95852159635988, 62.0414376219868) :
	 nfc2x(radius, 9.2768797743618, 49.7885026573687) :
	 nfc2x(radius, 11.2088436390157, 43.6466457531526) :
	 nfc1x(radius, 6.29701918172097) :
	 nfc2x(radius, 12.2587358085416, 40.5892679098592);

nfcn(10, radius) = 
	 nfc2x(radius, 6.21783246729812, 77.4427005312809) :
	 nfc2x(radius, 9.77243913371701, 62.6255859125013) :
	 nfc2x(radius, 11.9350566571813, 54.8391562024182) :
	 nfc2x(radius, 13.2305819309432, 50.5823615627195) :
	 nfc2x(radius, 13.8440898108604, 48.6675485642231);


// state variable filters
svf1a(g,d1)   = _ : *(g) :  ((_,_):> _   <: +~_, _ ) ~ *(d1)                   : !,_ ;
svf1(g,d1)    = _ : *(g) :       (+      <: +~_, _ ) ~ *(d1)                   : !,_ ;
svf2(g,d1,d2) = _ : *(g) : (((_,_,_):> _ <: +~_, _ ) ~ *(d1) : +~_, _) ~ *(d2) : !,_ ;

nfc1x(radius,a1) = svf1(g,d1) // r in meters
  with {
    omega = c/(float(radius)*SR);
    r = omega/2.0;

    b1 = a1 * r;
    g = 1.0 / (1.0 + b1);

    d1 = 0.0 - (2.0*b1) * g;
  };

// polynomial is a0 + a1*x + a2*x^2, we assume a0 = 1
nfc2x(radius,a1,a2) = svf2(g,d1,d2)
  with {
    omega = c/(float(radius)*SR);
    r = omega/2.0;

    b1 = a1 * r;
    b2 = a2 * r * r;
    g = 1.0 / (1.0 + b1 + b2);

    d1 = 0.0 - (2.0*b1 + 4.0*b2) * g;
    d2 = 0.0 - (4.0*b2) * g;
  };

// the old filters
//  these are Bessel filters, see [1,2]
nfc1(r,gain) = svf1(g,d1)  // r in meters
 with {
   omega = c/(float(r)*SR);
   //  1  1
   b1 = omega/2.0;
   g1 = 1.0 + b1;
   d1 = 0.0 - (2.0 * b1) / g1;
   g = gain/g1;
};

nfc2(r,gain) = svf2(g,d1,d2)
 with {
   omega = c/(float(r)*SR);
   r1 = omega/2.0;
   r2 = r1 * r1;

   // 1.000000000000000   3.00000000000000   3.00000000000000
   b1 = 3.0 * r1;
   b2 = 3.0 * r2;
   g2 = 1.0 + b1 + b2;

   d1 = 0.0 - (2.0 * b1 + 4.0 * b2) / g2;  // fixed
   d2 = 0.0 - (4.0 * b2) / g2;
   g = gain/g2;
};

nfc3(r,gain) = svf2(g,d1,d2):svf1(1.0,d3)
 with {
   omega = c/(float(r)*SR);

   r1 = omega/2.0;
   r2 = r1 * r1;

   // 1.000000000000000   3.677814645373914   6.459432693483369
   b1 = 3.677814645373914 * r1;
   b2 = 6.459432693483369 * r2;         
   g2 = 1.0 + b1 + b2;
   d1 = 0.0 - (2.0 * b1 + 4.0 * b2) / g2;  // fixed
   d2 = 0.0 - (4.0 * b2) / g2;

   // 1.000000000000000   2.322185354626086
   b3 = 2.322185354626086 * r1;
   g3 = 1.0 + b3;
   d3 = 0.0 - (2.0 * b3) / g3;

   g = gain/(g3*g2);
};

nfc4(r,gain) = svf2(g,d1,d2):svf2(1.0,d3,d4)
 with {
   omega = c/(float(r)*SR);

   r1 = omega/2.0;
   r2 = r1 * r1;
   
   // 1.000000000000000   4.207578794359250  11.487800476871168
   b1 =  4.207578794359250 * r1;
   b2 = 11.487800476871168 * r2;         
   g2 = 1.0 + b1 + b2;
   d1 = 0.0 - (2.0 * b1 + 4.0 * b2) / g2;  // fixed
   d2 = 0.0 - (4.0 * b2) / g2;

   // 1.000000000000000   5.792421205640748   9.140130890277934
   b3 = 5.792421205640748 * r1;
   b4 = 9.140130890277934 * r2;         
   g3 = 1.0 + b3 + b4;
   d3 = 0.0 - (2.0 * b3 + 4.0 * b4) / g3;  // fixed
   d4 = 0.0 - (4.0 * b4) / g3;
   
   g = gain/(g3*g2);
};

nfc5(r,gain) = svf2(g,d1,d2):svf2(1.0,d3,d4):svf1(1.0,d5)
 with {
   omega = c/(float(r)*SR);

   r1 = omega/2.0;
   r2 = r1 * r1;
   
   // 1.000000000000000   4.649348606363304  18.156315313452325
   b1 =  4.649348606363304 * r1;
   b2 = 18.156315313452325 * r2;         
   g2 = 1.0 + b1 + b2;
   d1 = 0.0 - (2.0 * b1 + 4.0 * b2) / g2;  // fixed
   d2 = 0.0 - (4.0 * b2) / g2;

   // 1.000000000000000   6.703912798306966  14.272480513279568
   b3 =  6.703912798306966 * r1;
   b4 = 14.272480513279568 * r2;         
   g3 = 1.0 + b3 + b4;
   d3 = 0.0 - (2.0 * b3 + 4 * b4) / g3;  // fixed
   d4 = 0.0 - (4.0 * b4) / g3;

   // 1.000000000000000   3.646738595329718
   b5 = 3.646738595329718 * r1;
   g4 = 1.0 + b5;
   d5 = 0.0 - (2.0 * b5) / g4;

   g = gain/(g4*g3*g2);
 };

nfc6(r,gain) = svf2(g,d11,d12):svf2(1.0,d21,d22):svf2(1.0,d31,d32)
with {
   omega = c/(float(r)*SR);

   r1 = omega/2.0;
   r2 = r1 * r1;

   // reverse Bessel Poly 6:
   //   1          21         210        1260        4725       10395       10395
   // factors:
   //   1.000000000000000   5.031864495621642  26.514025344067996
   //   1.000000000000000   7.471416712651683  20.852823177396761
   //   1.000000000000000   8.496718791726696  18.801130589570320


   // 1.000000000000000   5.031864495621642  26.514025344067996
   b11 =  5.031864495621642 * r1;
   b12 = 26.514025344067996 * r2;         
   g1 = 1.0 + b11 + b12;
   d11 = 0.0 - (2.0 * b11 + 4.0 * b12) / g1;
   d12 = 0.0 - (4.0 * b12) / g1;

   // 1.000000000000000   7.471416712651683  20.852823177396761
   b21 =  7.471416712651683 * r1;
   b22 = 20.852823177396761 * r2;         
   g2 = 1.0 + b21 + b22;
   d21 = 0.0 - (2.0 * b21 + 4.0 * b22) / g2;
   d22 = 0.0 - (4.0 * b22) / g2;

   // 1.000000000000000   8.496718791726696  18.801130589570320
   b31 =  8.496718791726696 * r1;
   b32 = 18.801130589570320 * r2;         
   g3 = 1.0 + b31 + b32;
   d31 = 0.0 - (2.0 * b31 + 4.0 * b32) / g3;
   d32 = 0.0 - (4.0 * b32) / g3;

   g = gain/(g3*g2*g1);
};

