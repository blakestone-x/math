"use strict";
let seed=123456789;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function pc(x){let b=0;for(;x;x&=x-1)b++;return b}
function critical(adj,f,S){return adj.every((a,v)=>S>>v&1 ? pc(a&~S)<f[v]:pc(a&S)>=f[v])}
function brute(adj,f,k){for(let S=0;S<1<<adj.length;S++)if(pc(S)<=k&&critical(adj,f,S))return true;return false}
function dp(adj,f,k){
 const n=adj.length;let F=0,P=0;for(let v=0;v<n;v++)if(f[v]>k)F|=1<<v;
 if(pc(F)>k)return false;const t=k-pc(F);
 for(let v=0;v<n;v++)if(!(F>>v&1)&&pc(adj[v])-f[v]+1<=k-1)P|=1<<v;
 let terms=[],a=[];for(let v=0;v<n;v++){
  a[v]=Math.max(0,pc(adj[v])-f[v]+1-pc(adj[v]&F));
  let d=F>>v&1?a[v]:Math.max(0,f[v]-pc(adj[v]&F));if(d>0)terms.push([v,d]);
 }
 if(terms.reduce((s,x)=>s+x[1],0)>3*k*k)return false;
 const target=terms.map(x=>x[1]),C=[];
 for(let S=P;S;S=(S-1)&P){
  if(pc(S)>t)continue;
  let have=S&-S,old=0;while(old!==have){old=have;for(let v=0;v<n;v++)if(have>>v&1)have|=adj[v]&S}
  if(have!==S)continue;
  if(a.some((x,v)=>(S>>v&1)&&pc(adj[v]&S)<x))continue;
  C.push([S,terms.map(([v,d])=>!(F>>v&1)&&(S>>v&1)?d:Math.min(d,pc(adj[v]&S)))]);
 }
 // Distinct vertex colors suffice for these finite fixtures. A mask-state dictionary
 // is evaluated for every size, adding only disjoint retained subsets.
 const R=Array.from({length:t+1},()=>new Map);R[0].set("0:"+target.map(()=>0).join(","),[0,target.map(()=>0)]);
 for(let s=0;s<=t;s++)for(const [mask,z] of R[s].values()){
  if(z.every((x,i)=>x===target[i]))return true;
  for(const [sub,w] of C){if(mask&sub||s+pc(sub)>t)continue;let m=mask|sub,b=z.map((x,i)=>Math.min(x+w[i],target[i]));R[pc(m)].set(m+":"+b.join(","),[m,b]);}
 }
 return false;
}
let checked=0,yes=0;for(let n=1;n<=10;n++)for(let rep=0;rep<100;rep++){
 let adj=Array(n).fill(0),f=[];for(let v=0;v<n;v++)for(let u=v+1;u<n;u++)if(rnd(7)<3){adj[v]|=1<<u;adj[u]|=1<<v}
 for(let v=0;v<n;v++)f.push(1+rnd(pc(adj[v])+1));
 for(let k=0;k<=n;k++){
  const B=brute(adj,f,k),D=dp(adj,f,k);if(B!==D)throw Error(JSON.stringify({n,k,adj,f,B,D}));checked++;yes+=B;
 }
}
let hashChecks=0;
for(let p of [11,17,31])for(let k of [2,3])if(p>2*k*k){
 const q=2*k*k;
 for(let x=0;x<p;x++)for(let y=x+1;y<p;y++){
  let hits=0,total=0;for(let a=1;a<p;a++)for(let b=0;b<p;b++){hits+=((a*x+b)%p)%q===((a*y+b)%p)%q;total++}
  if(hits*q>2*total)throw Error("hash collision");hashChecks++;
 }
}
console.log(JSON.stringify({status:"PASS",instances:checked,yes,hashPairChecks:hashChecks},null,2));
