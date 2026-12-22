// Exact residual split-graph guard: b<=m, k>m/2, n<=500.
"use strict";
const assert=require("node:assert/strict");
const N=500,C=Array.from({length:N+1},()=>Array(N+1).fill(0n));
for(let n=0;n<=N;n++){C[n][0]=1n;for(let k=1;k<=n;k++)C[n][k]=C[n-1][k-1]+C[n-1][k]}
const choose=(n,k)=>n<0||k<0||k>n?0n:C[n][k];
let profiles=0,minMargin=null;
for(let n=4;n<=N;n++)for(let m=Math.ceil(n/2);m<n;m++){
 const b=n-m;
 for(let k=Math.floor(m/2)+1;k<=b-1;k++){
  if(k<3||2*k>n||m>=n-k||b>=n-k)continue;
  const j=20*k>=9*n?Math.floor(9*m/20):Math.floor(k*m/n);
  assert(j<=Math.min(k,m-2));
  const den=choose(m,3);
  const good=den-choose(j,2)*BigInt(m-j)-choose(j,3);
  const e=Number(BigInt(b)*good/den);
  const margin=choose(m,j)*choose(e,k-j)-choose(n-k,k);
  assert(margin>=0n,JSON.stringify({n,m,b,k,j,e}));
  if(minMargin===null||margin<minMargin)minMargin=margin;
  profiles++;
 }
}
assert.equal(profiles,862846);
console.log("PASS",{profiles,minMargin:minMargin.toString()});