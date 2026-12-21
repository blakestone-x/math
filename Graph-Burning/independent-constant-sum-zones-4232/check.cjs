'use strict';const assert=require('node:assert/strict');let profiles=0;
for(let c=2;c<=6;c++)for(let K=30;K<=58;K++)for(let x=1;x<=6;x++){
 const r=c-1,n=c*K+2*r;
 function get(x,phase){
  const holes=new Set(); for(let j=1;j<=r;j++){const a=j*K+2*j-1,y=1+(x+phase*j)%(Math.floor(K/10));holes.add(a-y);holes.add(a+y);}
  const L=[0]; for(let i=1;i<=n;i++)if(!holes.has(i))L.push(L[L.length-1]+i); return L;
 }
 const h=new Set();for(let j=1;j<=r;j++){const a=j*K+2*j-1;h.add(a-1);h.add(a+1);}
 const ref=[0];for(let i=1;i<=n;i++)if(!h.has(i))ref.push(ref[ref.length-1]+i);
 const L=get(x,2);
 for(let j=1;j<=r;j++){const y=1+(x+2*j)%(Math.floor(K/10));assert(ref[j*K]-L[j*K]===1-y);profiles++;}
}
console.log({profiles});