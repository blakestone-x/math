"use strict";
const assert=require("node:assert/strict");
const fac=[1n];for(let i=1;i<=180;i++)fac.push(fac[i-1]*BigInt(i));
const C=(n,k)=>fac[n]/fac[k]/fac[n-k];
const falling=(x,r)=>fac[x]/fac[x-r];
let conditional=0,path=0;
for(let L=4;L<=80;L++)for(let j=0;j<=Math.floor(L/4);j++){
  for(let a=0;a<=Math.floor(L/4);a++)for(let b=0;a+b<=Math.floor(L/4);b++){
    const H=a+b;
    assert.equal(C(2*L-H,L-b+j)*falling(2*L,H),
      C(2*L,L+j)*falling(L+j,b)*falling(L-j,a));
    conditional++;
  }
  for(let s=0;s<=8;s++){
    const lhs=C(2*(L+s),L+s+j)*falling(L+s+j,s)*falling(L+s-j,s);
    const rhs=C(2*L,L+j)*falling(2*(L+s),2*s);
    assert.equal(lhs,rhs);path++;
  }
}
console.log(JSON.stringify({conditional,path,failures:0}));
