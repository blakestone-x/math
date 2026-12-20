"use strict";
const assert=require("node:assert/strict");
const C=(n,k)=>{if(k<0||k>n)return 0n;let a=1n;for(let i=0;i<k;i++)a=a*BigInt(n-i)/BigInt(i+1);return a;};
const falling=(n,k)=>{let v=1n;for(let j=0;j<k;j++)v*=BigInt(n-j);return v;};
const common=[[1,0,2],[4,0,-2],[3,5,-6],[4,4,-12],[5,3,-12]];
const ext=[[[6,4,-12],[8,3,-12],[5,7,12]],[[6,4,-6],[7,3,-3],[8,3,-3],[5,6,6],[5,7,3]],[[7,3,-6],[5,5,6]]];
for(const [n,k,l] of [[14,4,4],[18,5,5],[22,6,7]]) for(const terms of ext){
 const num=BigInt(n)*[...common,...terms].reduce((s,[a,b,c])=>s+BigInt(c)*falling(l,a)*falling(n-l,b)*falling(n-a-b,12-a-b),0n),den=2n*falling(n,12);
 assert(num>=BigInt(k-1)*den);
 let L=1n,R=1n;
 for(let i=0;i<k;i++){
  L*=(num-BigInt(i)*den)*BigInt(n-i);
  R*=den*BigInt(l-i)*BigInt(n-k-i);
 }
 assert(L>=R);
}
for(const r of [1,2,3,4])
 assert(2n*C(3*r,r+1)-C(2*r-2,r+1)>=C(3*r+1,r+1));
for(const r of [3,4])
 assert(2n*C(3*r-2,r+1)-C(2*r-4,r+1)>=C(3*r-1,r+1));
for(const r of [6,7])
 assert(BigInt(2*r-3)**BigInt(r+1)*BigInt(3*(3*r+1)) < BigInt(3*r+1)**BigInt(r+1)*BigInt(r-5));
console.log({sampleModelChecks:9,smallRatioChecks:8});
