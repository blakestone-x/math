"use strict";
const ck=(t,m)=>{if(!t)throw Error(m);};
const mod=(x,n)=>((x%n)+n)%n;
const types=(a,b,n)=>[a,a+b,a-b,-a,-a-b,-a+b].map(x=>mod(x,n)).sort((x,y)=>x-y);
function words(n,p,q) {
 const vs=new Map();
 for(let a=1;a<n;a++)if(a%p)for(let b=p;b<n;b+=p)if(b%(p*p)&&b%q){
  const s=types(a,b,n);ck(s.every(Boolean)&&new Set(s.map(x=>x%21)).size===6,"distinct nonzero types");
  vs.set(s.join(","),{a,b,s});
 }
 return [...vs.values()];
}
const E=words(63,3,7),O=words(147,7,3);

ck(E.length===126&&O.length===378,"dedup coverage");
const best={8:Infinity,9:Infinity,10:Infinity},witness={},matchCounts={0:0,2:0,4:0};
for(const e of E)for(const o of O){
 const matches=[];
 for(const x of e.s)for(const y of o.s)if(x%21===y%21){
  let z=x;while(z%147!==y)z+=63;
  ck(z<441,"CRT");
  matches.push({x,y,z});
 }
 ck(Object.hasOwn(matchCounts,matches.length),"even match count");
 matchCounts[matches.length]++;
 matches.sort((a,b)=>a.z-b.z);
 for(const k of [8,9,10]){
  if(matches.length<12-k)continue;
  const m=matches.slice(0,12-k);
  const alphabet=[...e.s.filter(x=>!m.some(w=>w.x===x)),...o.s.filter(y=>!m.some(w=>w.y===y)),...m.map(w=>w.z)].sort((a,b)=>a-b);
  const h=alphabet.at(-1);
  if(h<best[k]){best[k]=h;witness[k]={e,o,m,alphabet};}
 }
}
ck(JSON.stringify(matchCounts)==='{"0":13608,"2":27216,"4":6804}',"match counts");
ck(JSON.stringify(best)==='{"8":227,"9":221,"10":81}',"height minima");
// Independent verification: sweep just the two crucial caps as a cover problem
// over actual positive integers, rather than compute any CRT representatives.
for(const k of [8,9,10])for(const H of [best[k]-1,best[k]]){
 let feasible=0;
 for(const e of E)for(const o of O){
  if(Math.max(e.s.at(-1),o.s.at(-1))>H)continue;
  let shared=0;
  for(let j=1;j<=H;j++)if(e.s.includes(j%63)&&o.s.includes(j%147))shared++;
  if(12-shared<=k)feasible++;
 }
 ck(Boolean(feasible)===(H===best[k]),"swept threshold");
 console.log(JSON.stringify({k,H,feasible}));
}
function det(A){
 let sign=1n,d=1n,n=A.length;
 for(let k=0;k<n-1;k++){
  let i=k;while(i<n&&!A[i][k])i++;
  if(i===n)return 0n;
  if(i!==k){[A[i],A[k]]=[A[k],A[i]];sign=-sign;}
  let v=A[k][k];
  for(let j=k+1;j<n;j++){
   for(let t=k+1;t<n;t++){
    const z=v*A[j][t]-A[j][k]*A[k][t];ck(z%d===0n,"Bareiss division");A[j][t]=z/d;
   }
   A[j][k]=0n;
  }
  d=v;
 }
 return sign*A[n-1][n-1];
}
const lam=i=>i%2===0?(i%4===0?1:-1):lam((i-1)/2),b=i=>(lam(i+1)+lam(i+2))/2;
for(const k of [8,9,10]){
 let {e,o,m,alphabet}=witness[k];
 if(k===10){
  e={a:59,b:57};o={a:74,b:140};
  m=[{x:4,y:67,z:67},{x:10,y:73,z:73}];
  alphabet=[2,53,59,61,66,67,73,74,80,81];
 }
 const X=j=>{
  const t=Math.floor(j/2), odd=j%2, g=odd?o:e, M=odd?147:63;
  const r=mod((t%2?-1:1)*(g.a+g.b*b(t)),M);
  return m.find(w=>(odd?w.y:w.x)===r)?.z??r;
 };
 const seen=[...new Set(Array.from({length:256},(_,i)=>X(i)))].sort((a,b)=>a-b);
 ck(JSON.stringify(seen)===JSON.stringify(alphabet),"literal alphabet");
 let exact=0,once=0;
 for(let i=0;i<150;i++)for(let n=1;n<=22;n++){
  const prime=i%2?7n:3n;
  const d=det(Array.from({length:n},(_,r)=>Array.from({length:n},(_,s)=>BigInt(X(i+r+s)))));
  ck(d%(prime*prime)!==0n,"prime-square nonzero");
  once+=Number(d%prime===0n);exact++;
 }
 console.log(JSON.stringify({k,coefficients:[e.a,e.b,o.a,o.b],alphabet,exact,once}));
}
console.log(JSON.stringify({evenSets:E.length,oddSets:O.length,matchCounts,best}));
