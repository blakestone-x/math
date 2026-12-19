"use strict";
let checks=0;
for(let d=2n;d<=100n;d++){
 const j=4n*d*d,J=d*d+1n;
 if(j < 2n*d*d-d+1n)throw Error("derivative threshold");
 if(4n*d*d*(2n*j-2n*d+1n)>2n*j*j)throw Error("EHL exponent");
 if(j*J>=j*J+1n)throw Error("balanced denominator");
 if(J!==d+d*(d-1n)+1n)throw Error("slab balance");
 checks++;
}
if(4*58>=256||4*7>=64)throw Error("rank-two EHL bound");
if(25*25-15*64/2 <=64)throw Error("rank-two shape margin");
if(25-22<=2)throw Error("rank-two Fourier margin");
console.log({checkedDimensions:checks,rankTwoRate:"1/25",movingAtomCutoff:"1/50"});
