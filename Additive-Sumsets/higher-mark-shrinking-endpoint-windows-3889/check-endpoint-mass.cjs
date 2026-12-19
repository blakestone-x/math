"use strict";
// Regression of exact endpoint mass balancing; not a proof of the arithmetic tail.
let seed=19;
const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};
function assert(q){if(!q)throw Error("endpoint balance");}
let sums=0,side=[0,0],adjacent=0;
for(let d=3;d<=9;d++)for(let j=0;j<600;j++){
 const b=17+rand(500),q=new Set();
 while(q.size<d)q.add(1+rand(b-1));
 const w=[0,...[...q].sort((x,y)=>x-y),b].map(BigInt);
 if(w.slice(1).some((v,i)=>v-w[i]===1n))adjacent++;
 const B=BigInt(1+rand(100)),S=B*BigInt(d+1),sum=w.reduce((a,v)=>a+v,0n);
 for(let i=1;i<=d;i++){
  const p=w[i],T=B*(sum-p),high=T>=p*S,den=high?p:BigInt(b)-p,
      extra=high?T-p*S:p*S-T;
  const mass=S*den+extra,weighted=T*den+(high?0n:BigInt(b)*extra);
  assert(weighted===p*mass && extra>=0n && mass>=S*den);
  assert(extra<=BigInt(b)*S);side[high?0:1]++;sums++;
 }
}
console.log({sums,side,adjacent});
