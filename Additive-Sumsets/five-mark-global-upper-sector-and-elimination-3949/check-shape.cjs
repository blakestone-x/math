'use strict';
// Exact symbolic regression for the nine-variable shape elimination.
const Q=10n, f=(n,d=1n)=>({n,d}), cmp=(a,b)=>{const v=a.n*b.d-b.n*a.d;return v<0n?-1:v>0n?1:0;};
const mid=(a,b)=>f(a.n*b.d+b.n*a.d,2n*a.d*b.d);
const zero=f(0n),one=f(1n), inDomain=t=>cmp(t,zero)>=0&&cmp(t,one)<=0;
const abs=x=>x<0n?-x:x, open=(i,t)=>cmp(i.L,t)<0&&cmp(t,i.U)<0;
const idx=[];
for(let i=-2n;i<=2n;i++)for(let j=-2n;j<=2n;j++)for(let k=-2n;k<=2n;k++){
 if((i||j||k)<=0n || (i%2n===0n&&j%2n===0n&&k%2n===0n))continue;
 idx.push([i,j,k]);
}
if(idx.length!==49)throw Error('direction universe');
const dot=(a,b)=>a[0]*b[0]+a[1]*b[1]+a[2]*b[2];
let checks=0,breaks=0,intervals=0,contact=0,universal=0,contained=0,uncovered=0;
function run(V){
 V=V.map(v=>v.map(abs)); const I=[];let Uall=false;
 for(let id=0;id<V.length;id++){
  const [x,y,z]=V[id];
  if(y===0n){ if(x+z<Q)Uall=true;continue; }
  if(y>=Q||2n*y+4n*x+4n*z>=4n*Q)continue;
  const L=f(4n*y+4n*z-4n*Q,y),U=f(4n*Q-2n*y-4n*x,y);
  if(cmp(L,U)<0)I.push({L,U,id});
 }
 intervals+=I.length;universal+=Number(Uall);
 function gauge(t, v){
  const [x,y,z]=v,{n,d}=t;
  return [d*(2n*y+4n*x+4n*z),d*(4n*x+2n*y)+n*y,d*(4n*z+4n*y)-n*y,4n*d*y];
 }
 function actual(t){ return V.some(v=>gauge(t,v).every(w=>w<4n*Q*t.d)); }
 const sorted=[zero,one,...I.flatMap(i=>[i.L,i.U]).filter(inDomain)].sort(cmp);
 const distinct=sorted.filter((x,i)=>!i||cmp(x,sorted[i-1])!==0);
 let full=true;
 for(let i=0;i<distinct.length;i++){
  for(const t of i?[distinct[i],mid(distinct[i],distinct[i-1])]:[distinct[i]]){
   breaks++;const truth=actual(t);
   if(truth!==(Uall||I.some(j=>open(j,t))))throw Error('gauge/interval');
   full &&=truth;
  }
 }
 const needs=I.filter(i=>open(i,zero)),seen=new Set(needs);
 for(let k=0;k<needs.length;k++)for(const j of I){
  const i=needs[k];
  if(seen.has(j)||cmp(i.L,j.U)>=0||cmp(j.L,i.U)>=0)continue;
  seen.add(j);needs.push(j);
 }
 const graph=Uall||needs.some(i=>open(i,one));
 const endpoints=Uall||[zero,one,...I.map(i=>i.U).filter(inDomain)].every(actual);
 if(full!==graph||full!==endpoints)throw Error('graph or endpoint equivalence');
 contained+=Number(full);uncovered+=Number(!full);
 if(!full&&actual(zero)){
  if(!needs.length)throw Error('component must exist');
  const winner=needs.reduce((a,b)=>cmp(a.U,b.U)>=0?a:b);
  if(!inDomain(winner.U)||actual(winner.U))throw Error('bad closed contact');
  const [x,y]=V[winner.id],G=gauge(winner.U,V[winner.id]), eq=4n*Q*winner.U.d;
  if(x<=0n||y<=0n||G[1]!==eq||[G[0],G[2],G[3]].some(x=>x>=eq))throw Error('not unique positive contact');
  contact++;
 }
 checks++;return full;
}
// Deliberate cases: two touching intervals, two overlapping intervals,
// shape-independent intrusion, absence at t=0, and a lattice-witness-scale set.
if(run([[5n,8n,0n],[0n,8n,3n]]))throw Error('touching without overlap');
if(!run([[4n,8n,0n],[0n,8n,3n]]))throw Error('genuine overlap');
run([[3n,0n,6n]]);
run([[7n,0n,5n]]);
run(idx.map(m=>[[6n,4n,1n],[4n,-4n,-6n],[2n,4n,-4n]].map(row=>dot(row,m))));
// Exhaustive grid of two-vector toy systems; includes exact break collisions.
const v=[];
for(let x=0n;x<=10n;x+=2n)for(let y=0n;y<=10n;y+=2n)
 for(let z=0n;z<=10n;z+=2n)v.push([x,y,z]);
for(let i=0;i<v.length;i++)for(let j=i;j<v.length;j++)run([v[i],v[j]]);
// Reproducible exact integer pseudorandom scaled lattice bases.
let state=42;
for(let j=0;j<1000;j++){
 const B=Array.from({length:3},()=>Array.from({length:3},()=>{
  state=(Math.imul(state,1664525)+1013904223)>>>0;return BigInt(state%25-12);
 }));
 run(idx.map(m=>B.map(row=>dot(row,m))));
}
if(!contact||!universal||!contained||!uncovered)throw Error('regression missing a branch');
console.log({checks,breaks,intervals,contact,universal,contained,uncovered});
