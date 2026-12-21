'use strict';
const assert=require('node:assert/strict');
let s=572934;const rand=m=>{s=(Math.imul(s,1664525)+1013904223)>>>0;return (s>>>7)%m;};
let models=0,coreChecks=0,threadChecks=0,necessaryDirect=0,loops=0,parallel=0,counts=0,largeLowSlack=0;
for(let rep=0;rep<1200;rep++){
 const u=1+rand(5),p=1+rand(7),k=1+rand(10),G=Array.from({length:u},()=>[]),T=[],where=Array(u).fill(null),seen=new Set();
 for(let j=0;j<p;j++){
  const a=rand(u),b=rand(u),L=3+rand(12),v=[a],key=[Math.min(a,b),Math.max(a,b)].join(',');
  if(a===b)loops++;
  if(seen.has(key))parallel++;seen.add(key);
  for(let x=1;x<L;x++){v.push(G.length);where.push([j,x]);G.push([]);}
  v.push(b);T.push(v);
  for(let x=1;x<=L;x++){G[v[x]].push(v[x-1]);G[v[x-1]].push(v[x]);}
 }
 const S=[];for(let r=0;r<k;r++)if(rand(5)!==0)S.push([rand(G.length),r]);
 const dist=S.map(([v])=>{
  const D=Array(G.length).fill(Infinity),queue=[v];D[v]=0;
  for(let k=0;k<queue.length;k++){const x=queue[k];for(const y of G[x])if(D[y]===Infinity){D[y]=D[x]+1;queue.push(y);}}
  return D;
 });
 const marks=new Set();
 for(let i=0;i<u;i++){
  const xs=S.map((x,j)=>x[0]===i?j:-1).filter(j=>j>=0);
  if(xs.length)marks.add(xs.at(-1)); // radii appear in increasing order
 }
 for(let e=0;e<T.length;e++){
  const L=T[e].length-1;
  const xs=S.map((x,j)=>where[x[0]]?.[0]===e?j:-1).filter(j=>j>=0);
  if(!xs.length)continue;
  for(const side of [0,1]){
   let b=-1,re=-1;
   for(const j of xs){const [v,r]=S[j],x=where[v][1],eff=r-(side?L-x:x);
    if(eff>re){re=eff;b=j;}
   }
   if(b>=0)marks.add(b);
  }
 }
 const cf=(v,j)=>dist[j][v]<=S[j][1],covers=(v,js)=>[...js].some(j=>cf(v,j));
 for(let v=0;v<u;v++){assert.equal(covers(v,marks),S.some((_,j)=>cf(v,j)));coreChecks++;}
 for(let e=0;e<T.length;e++){
  const V=T[e],L=V.length-1,holes=[];
  for(let y=1;y<L;y++)if(!covers(V[y],marks))holes.push(y);
  assert(holes.length>=Math.max(0,L-1-4*(k-1)));
  assert(!holes.length||holes.at(-1)-holes[0]+1===holes.length);threadChecks++;
  for(const y of holes){
   if(!S.some((_,j)=>cf(V[y],j)))continue;
   assert(S.some(([v,r],j)=>!marks.has(j)&&where[v]?.[0]===e&&Math.abs(where[v][1]-y)<=r));
   necessaryDirect++;
  }
 }
 models++;
}
for(let rep=0;rep<3500;rep++){
 const n=1+rand(52),J=1+rand(12),b=2+rand(6),t=Math.max(n,Math.ceil((n*(n+1)+J)/(2*J)))+rand(100),k=t+n,a=2*t-1;
 assert(n*(n+1)<=J*a);
 const q=Array(b).fill(0),M=Array(b).fill(0);
 for(let i=1;i<=n;i++)if(rand(6)!==0){const j=rand(b);q[j]++;M[j]+=a+2*i;}
 if(q.includes(0))continue;
 let W=0,G=[];
 for(let j=0;j<b;j++){
  const d=rand(Math.min(M[j],Math.floor((2*k-2)/2)+1));G.push(M[j]-d);W+=d;
 }
 if(W>=(b-1)*(2*k-2))continue;
 largeLowSlack++;
 for(let j=0;j<b;j++){
  const L=G[j]+1+rand(4*(k-1)+1),lo=L-1-4*(k-1)-n*(n+1),hi=L-1+(b-1)*(2*k-2)-1;
  assert(lo<=a*q[j]&&a*q[j]<=hi);
  assert(Math.floor(hi/a)-Math.ceil(lo/a)+1<=2*b+J+2);counts++;
 }
}
console.log({models,coreChecks,threadChecks,necessaryDirect,loops,parallel,counts,largeLowSlack});