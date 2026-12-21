'use strict';
const A=b=>{if(!b)throw Error('assert')};
function test(w,C,Q,F){
 let den=Q.reduce((x,q)=>x*q.length,1),E=0,total=0,pos=0;
 for(let i=0;i<w.length;i++){
  if(F.some(v=>C[i].has(v)))continue;
  let u=den;
  for(const q of Q){let r=q.filter(v=>C[i].has(v)).length;if(r>1){u=0;break}if(r===1)u/=q.length}
  E+=u*w[i];
 }
 for(let i=0;i<den;i++){
  let j=i,bad=new Set(F);
  for(const q of Q){let p=j%q.length;j=(j-p)/q.length;q.forEach((v,k)=>{if(k!==p)bad.add(v)})}
  let ok=C.map(S=>[...S].every(v=>!bad.has(v)));
  A(Q.every(q=>q.filter(v=>ok[v]).length<=1));
  A(F.every(v=>!ok[v]));
  A(C.every((S,v)=>!ok[v]||[...S].every(u=>ok[u])));
  let m=w.reduce((s,t,v)=>s+(ok[v]?t:0),0);
  total+=m;if(m>0)pos++;
 }
 A(E===total);return {den,E,pos};
}
let seed=72919;
const R=n=>(seed=(Math.imul(seed,1664525)+1013904223)>>>0)%n;
let randomOutcomes=0;
for(let rep=0;rep<240;rep++){
 let n=3+R(7), arcs=Array.from({length:n},()=>[]),Q=[],F=[],w=Array.from({length:n},()=>1+R(2));
 for(let i=0;i<2*n;i++){let a=R(n),b=R(n);if(a!==b)arcs[a].push(b)}
 for(let i=0;i<3;i++){let s=new Set;for(let j=0;j<3;j++)s.add(R(n));if(s.size>1)Q.push([...s])}
 if(rep%4===0)F.push(R(n));
 let C=arcs.map((_,a)=>{let s=new Set([a]),q=[a];for(let i=0;i<q.length;i++)for(let v of arcs[q[i]])if(!s.has(v)){s.add(v);q.push(v)}return s});
 randomOutcomes+=test(w,C,Q,F).den;
}
let orientationOutcomes=0,positiveOrientations=0,cliqueOutcomes=0;
for(let h of [12,24,48,96,144,300]){
 let b=2*h+3,n=4*h+7,d=b-Math.floor(468*n/1000);
 let Q=[[0,1,2],[3,4,5]], edges=Q.flatMap(q=>[[q[0],q[1]],[q[0],q[2]],[q[1],q[2]]]);
 let w=Array.from({length:h+3},(_,i)=>i<3?1:2);
 let C=w.map((_,i)=>new Set(i<3?[i]:[i,(i-3)%3]));
 let e=test(w,C,edges,[]),c=test(w,C,Q,[]);
 orientationOutcomes+=e.den;positiveOrientations+=e.pos;cliqueOutcomes+=c.den;
 A(e.E*8===e.den*(4*h-3));
 A(c.E*3===c.den*(2*h-1));
 A(e.E>=d*e.den);
 let D=b;
 for(let i=0;i<C.length;i++)for(let j=i+1;j<C.length;j++){
  let U=new Set([...C[i],...C[j]]);
  if(edges.some(q=>q.every(v=>U.has(v))))D+=w[i]+w[j];
 }
 if(h>=48)A(b*b<d*D);
}
console.log({randomSystems:240,randomOutcomes,orientationOutcomes,positiveOrientations,cliqueOutcomes});
