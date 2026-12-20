"use strict";
const assert=require("node:assert/strict");
function C(n,k){if(k<0||k>n)return 0n;let a=1n;for(let j=0;j<k;j++)a=a*BigInt(n-j)/BigInt(j+1);return a;}
const gaps=[];
for(let g=2;g<=6;g++){
 const r=g>>1, m0=g%2===0?2*(2**r-1):3*2**r-2;
 for(let m=m0+(m0%2);3*m<5*(2*g-2);m+=2)
  for(let k=Math.floor(3*m/5)+2;k<2*g&&2*k<=3*m;k++){
   const lb=2n**BigInt(k)*C(3*m/2,k)-(k<3?0n:BigInt(m)*2n**BigInt(k-3)*C(3*m/2-3,k-3));
   assert(lb>=C(3*m-k,k)); gaps.push([m,g,k]);
  }
}
assert(gaps.length===15);
console.log(JSON.stringify(gaps));
