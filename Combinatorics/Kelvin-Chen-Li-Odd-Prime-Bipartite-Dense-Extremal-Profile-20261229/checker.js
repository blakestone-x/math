"use strict";
const assert=(x,m)=>{if(!x)throw Error(m)};
const ps=[3,5,7,11], stats={profiles:0,feasibleExtremeCandidates:0,smallInstances:0,shoreSizes:0,bruteCuts:0,finiteExtremeCandidates:0};
const types=(a,P)=>P.reduce((x,p,j)=>x|(a%p===0?1<<j:0),0);
function cost(x,w){let z=0;for(let i=1;i<x.length;i++)if(x[i])for(let j=1;j<x.length;j++)if(i&j)z+=x[i]*(w[j]-x[j]);return z}
function allExtrema(w,targets,stat){const m=w.length, n=w.reduce((a,b)=>a+b,0),best=Array(n+1).fill(Infinity),witness=Array(n+1);const tset=new Set(targets);
for(let S=0;S<(1<<m);S++){let a=0;const x=w.map((v,i)=>S>>i&1?v:0);a=x.reduce((s,t)=>s+t,0);
for(let j=0;j<m;j++)if(!(S>>j&1))for(const t of tset){if(t<a||t>a+w[j])continue;x[j]=t-a;const v=cost(x,w);stats[stat]++;if(v<best[t]){best[t]=v;witness[t]=x.slice()}x[j]=0}
if(tset.has(a)){const v=cost(x,w);stats[stat]++;if(v<best[a]){best[a]=v;witness[a]=x.slice()}}
}return {best,witness};}
for(const P of [ps.slice(0,3),ps]){const D=P.reduce((a,b)=>a*b,1),w=Array.from({length:1<<P.length},(_,i)=>2*P.reduce((a,p,j)=>a*((i>>j)&1?1:p-1),1));const {best,witness}=allExtrema(w,[D],"feasibleExtremeCandidates");const v=best[D];assert(v===(P.length===3?189:33005),"balance certificate");console.log(JSON.stringify({P,num:v,den:4*D*D,witness:witness[D]}));stats.profiles++;}
for(let n=1;n<=16;n++)for(let k=1;k<=3;k++){const P=ps.slice(0,k),m=1<<k,w=Array(m).fill(0),lab=Array.from({length:n},(_,i)=>types(2*i+1,P));lab.forEach(i=>w[i]++);
const targets=Array.from({length:n+1},(_,a)=>a),{best}=allExtrema(w,targets,"finiteExtremeCandidates"),brute=Array(n+1).fill(Infinity);
for(let S=0;S<(1<<n);S++){let a=0,c=0;const x=Array(m).fill(0);for(let i=0;i<n;i++)if(S>>i&1){a++;x[lab[i]]++}c=cost(x,w);stats.bruteCuts++;brute[a]=Math.min(brute[a],c)}
for(let a=0;a<=n;a++){assert(best[a]===brute[a],"finite extreme theorem");stats.shoreSizes++}stats.smallInstances++}
console.log(JSON.stringify(stats));
