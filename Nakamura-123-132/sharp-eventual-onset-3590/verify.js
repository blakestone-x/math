// Replay onset boundary and literal permutation counts. Run: node sharp-onset-check.js
"use strict";
const N=9, M=9, map=Array.from({length:M+1},()=>new Map());
function C(n,k){let x=1n;for(let j=1;j<=k;j++)x=x*BigInt(n-j+1)/BigInt(j);return x;}
function stats(p){let r=0,s=0;for(let i=0;i<p.length;i++)for(let j=i+1;j<p.length;j++)if(p[i]>p[j])for(let k=j+1;k<p.length;k++)if(p[i]>p[k]){if(p[j]>p[k])r++;else s++;}return [r,s];}
function cluster(w,q,K){if(!q){const unused=Array.from({length:w.length+1},(_,i)=>i);const p=[...w,0].map(e=>unused.splice(e,1)[0]);if(new Set(p).size!==p.length)throw Error("invalid rank word");const [r,s]=stats(p);if(r+s!==K)throw Error("literal cost mismatch");const key=[r,s,w.length].join(",");map[K].set(key,(map[K].get(key)||0n)+1n);return;}
for(let e=0;K+e*(e-1)/2<=M;e++){const k=K+e*(e-1)/2;const b=Math.max(q-(e<q),e>=2?e:1);cluster([...w,e],b>1?b:0,k);}}
for(let e=2;e*(e-1)/2<=M;e++)cluster([e],e,e*(e-1)/2);
const tuples=Array.from({length:M+1},()=>new Map());tuples[0].set("0,0,0",1n);
for(let K=0;K<M;K++)for(const [t,m] of tuples[K]){const [r,j,L]=t.split(",").map(Number);for(let h=1;h+K<=M;h++)for(const [s,c] of map[h]){const [v,_,W]=s.split(",").map(Number);const u=[r+v,j+1,L+W].join(",");const out=tuples[K+h];out.set(u,(out.get(u)||0n)+m*c);}}
let shapeChecks=0, sumChecks=0, nperm=0;
function replay(n){const seen=new Map();const p=[];function go(mask){if(p.length===n){const [r,s]=stats(p),t=[r,s].join(",");seen.set(t,(seen.get(t)||0n)+1n);nperm++;return;}for(let j=0;j<n;j++)if(!(mask>>j&1)){p.push(j);go(mask|1<<j);p.pop();}}go(0);
for(let K=0;K<=Math.min(M,n+1);K++)for(let r=0;r<=K;r++){let A=0n,P=0n;for(const [key,m] of tuples[K]){const [u,j,L]=key.split(",").map(Number);if(u!==r)continue;const b=C(n-1-L+j,j);P+=(1n<<BigInt(2*K-L))*m*b;if(n>L)A+=(1n<<BigInt(n-1-L))*m*b;}
const a=seen.get([r,K-r].join(","))||0n;if(n===0&&K===0)A=1n;if(A!==a)throw Error("literal enumerator mismatch");shapeChecks++;
const comp=2*K+1-n;
const same=comp>=0? (a<<BigInt(comp))===P:a===(P<<BigInt(-comp));
const onset=K===0?1:K>=4&&K===(2*r-K)**2?K:K+1;if(n===onset-1&&same||n>=onset&&!same)throw Error("sharp boundary mismatch "+[K,r,n]);if(n>=onset-1)sumChecks++;}}
for(let n=0;n<=N;n++)replay(n);
console.log(JSON.stringify({nperm,shapeChecks,sumChecks,clusterRecords:map.reduce((s,x)=>s+x.size,0),tupleRecords:tuples.reduce((s,x)=>s+x.size,0)}));
