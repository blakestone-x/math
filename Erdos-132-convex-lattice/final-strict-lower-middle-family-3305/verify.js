"use strict";
function verify(){
 const ck=(x,s)=>{if(!x)throw Error(s);};
 // Bound the three subtractions in B^2 by 271/1000, 41/1000 and 5/1000.
 ck(676*1000<2500*271,"first B2 subtraction");
 ck(51*1000<1250*41,"second B2 subtraction");
 ck(51*51*1000*1000<5*625*625*16*87,"third B2 subtraction");
 ck(3*(271+41+5)<1000,"B squares bound");
 ck(2*43*1000<7*18*8*87,"quotient coefficient");
 ck(11*750*625>103*51*375,"positive affine difference");
 ck(591*591>87*4000,"first two sine terms at 3/10");
 ck(25*50*200<8*4*41*191,"outer angular coefficient");
 ck(382*197>200*375,"quadratic at one");
 ck(2*262*197>200*375,"quadratic derivative at one");
 return "Exact rational constants verified; the adjacent two-paid-switch final row contradicts the middle and outer wedge equations.\n";
}
if(typeof console!=="undefined")console.log(verify().trimEnd());
