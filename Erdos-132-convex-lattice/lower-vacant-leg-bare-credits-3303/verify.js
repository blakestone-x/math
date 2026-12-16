"use strict";
function verify(){
 const ck=(q,s)=>{if(!q)throw Error(s);};
 ck(6*51*6+5*5*625<5*6*625, "6p/5+5/6<1");
 ck(306*306<6*125*125,"(6p/5)^2<6sigma^2 (ratio)");
 ck(183*183*25<21*200*200,"arcsine slope <5/2");
 ck(48*48*3*625*625>51*51*1000*1000,"m0<48/1000");
 for (const n of [25,26]){const e=n-18;if(e-8>0)throw Error("population");}
 return "Exact rational bounds checked; strict lower residual exterior+interior surplus: -1 at 25, 0 at 26.\n";
}
if(typeof console!=="undefined") console.log(verify().trimEnd());
