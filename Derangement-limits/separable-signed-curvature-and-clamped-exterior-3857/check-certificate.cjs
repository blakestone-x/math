"use strict";
const assert=require("node:assert/strict");
// Outward propagation identity on exact, artificially small substochastic solves.
let systems=0,curvature=0;
for(let a=0;a<=5;++a) for(let b=0;b<=5-a;++b)
for(let c=0;c<=5;++c) for(let d=0;d<=5-c;++d){
 const det=(6-a)*(6-d)-b*c;
 assert(det>0);
 const inverseNumerator=[[6-d,b],[c,6-a]];
 for(let s=0;s<=3;++s) for(let t=0;t<=3;++t) {
  const lo=[s,t],hi=[2*s,2*t];
  const apply=z=>inverseNumerator.map(q=>q[0]*z[0]+q[1]*z[1]);
  const L=apply(lo),U=apply(hi);
  assert(L.every((v,i)=>U[i]===2*v&&v>=0));++systems;
 }
}
// Enumerate sequences with |centered second difference|<=2 and compare chords.
for(let w=1;w<=7;++w){
 const h=[0,0];
 function go(i){
  if(i>w){
   for(let j=0;j<=w;++j){assert(Math.abs(w*h[j]-j*h[w])<=w*j*(w-j));++curvature;}
   return;
  }
  for(let delta=-2;delta<=2;++delta){h[i]=2*h[i-1]-h[i-2]+delta;go(i+1);}
 }
 go(2);
}
console.log({systems,curvature});
