"use strict";
const assert=require("node:assert/strict");
const prime=n=>{for(let j=2;j*j<=n;j++)if(n%j===0)return false;return n>1;};
const floor=(n,p)=>Math.floor(n/p);
const fact=(n,p)=>{let z=0;while(n){n=floor(n,p);z+=n;}return z;};
const pow=(x,m,p)=>{let z=1;for(;m;m>>=1,x=x*x%p)if(m&1)z=z*x%p;return z;};
let profiles=0,entries=0,branches=0;
for(const p of [7,11,13,17,19,23,29,31,37,41])for(let P=p;P<=2500;P*=p){
 let ell=Math.floor(5*P/3)+1;while(!prime(ell))ell++;
 assert(3*ell>5*P&&ell<2*P&&ell>p&&ell>6*P/p-1&&ell*ell>6*P-1);
 const N=6*P-1,a=Array(6).fill(0),b=Array(6).fill(0);
 for(let k=0;k<=N;k++){
  const v=fact(N,ell)-fact(k,ell)-fact(N-k,ell);assert(v===0||v===1);
  const i=floor(k,P),w=k%P%2?-1:1;(v?b:a)[i]+=w;entries++;
 }
 assert.deepEqual(a,[1,1,0,0,1,1]);assert.deepEqual(b,[0,0,1,1,0,0]);
 const coeff=[1,5,10,10,5,1];
 for(let e=1;e<p-1;e+=2){
  const c=b.reduce((z,x,i)=>(z+x*pow(coeff[i],e,p))%p,0);
  assert(c!==0&&c===2*pow(10,e,p)%p);branches++;
 }
 profiles++;
}
console.log(JSON.stringify({profiles,entries,branches}));
