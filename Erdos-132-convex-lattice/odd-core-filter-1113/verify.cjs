'use strict';
const assert=require('node:assert/strict');
let angleCuts=0, sides=0, points=0;
for(let m=5;m<=401;m+=2){
 const k=(m-1)/2, t=Math.PI/m, c=Math.cos(t);
 const threshold=Math.sqrt(1+c*c+2*c*Math.cos(2*t));
 const coreSecond=2*Math.cos(1.5*t), diameter=2*Math.cos(t/2);
 assert(Math.abs(threshold**2-coreSecond**2-Math.sin(t)**2*(4*c-1))<1e-11);
 assert(coreSecond<threshold && threshold<1+c && 1+c<diameter);
 for(let a=1;a<=k;a++){
  const b=m-a, d=b-a;
  for(const denom of [m,d]){
   for(let j=1;j<=((denom-1)/2);j++){
    if(2*j*(m-2)>(m-3)*denom) assert(denom===m && j===k);
    angleCuts++;
   }
  }
 }
 // Put the tested supporting side at x=cos(t) with the core to its left.
 const A=Array.from({length:m},(_,i)=>[Math.cos((2*i+1)*t),Math.sin((2*i+1)*t)]);
 assert(Math.abs(A[k][0]+1)<1e-10);
 for(const j of [k-1,k+1]){
  const dist=(p,q)=>Math.hypot(p[0]-q[0],p[1]-q[1]);
  const near=A.map((p,i)=>[p,i]).filter(([p])=>Math.abs(dist(p,A[k])-diameter)<1e-10&&Math.abs(dist(p,A[j])-diameter)<1e-10);
  assert.equal(near.length,1);
  const U=A[k],V=A[j],X=near[0][0];
  const w=[V[0]-U[0],V[1]-U[1]], v=[X[0]-U[0],X[1]-U[1]], a=(w[0]*v[0]+w[1]*v[1])/(w[0]**2+w[1]**2);
  assert(Math.hypot(2*(U[0]+a*w[0])-X[0],2*(U[1]+a*w[1])-X[1])>1);
  sides++;
 }
 for(let i=0;i<20;i++)for(let j=-10;j<=10;j++){
  const x=c+i/1000,y=j/1000, a=Math.hypot(x-A[k][0],y-A[k][1]);
  const b=Math.max(Math.hypot(x-A[k-1][0],y-A[k-1][1]),Math.hypot(x-A[k+1][0],y-A[k+1][1]));
  assert(a>=threshold-1e-10&&b>=threshold-1e-10); points++;
 }
}
console.log(JSON.stringify({exactIntegerAngleCuts:angleCuts,reflectionChecks:sides,projectionChecks:points}));
