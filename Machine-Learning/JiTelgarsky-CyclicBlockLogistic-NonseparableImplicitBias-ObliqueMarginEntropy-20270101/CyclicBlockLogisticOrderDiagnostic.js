'use strict';
// node CyclicBlockLogisticOrderDiagnostic.js
const assert=(x,m)=>{if(!x)throw Error(m)};
const dot=(a,b)=>a.reduce((s,x,j)=>s+x*b[j],0);
// Verify projected triangular equations in integer arithmetic with all
// numerators scaled by 14: B=(1/2)*(2I+strict-lower ones).
const v1=[1,-1,0],v2=[2,0,-2];
function projectCheck(num,v,reverse){
 let out=num.map((n,i)=>2*n+num.reduce((s,x,j)=>s+((reverse?j>i:j<i)?x:0),0)-14*v[i]);
 assert(num.reduce((s,n)=>s+n,0)===0&&out.every(n=>n===out[0]),'projected linear solve');
}
const f1=[8,-10,2],f2=[20,-4,-16],r1=[10,-8,-2];
projectCheck(f1,v1,false);projectCheck(f2,v2,false);projectCheck(r1,v1,true);
assert(dot(v1,f1)===18&&dot(v1,f2)===24&&dot(v2,f1)===12&&dot(v2,f2)===72,'matrix numerators');
assert(18*8+24===7*24&&12*8+72===7*24,'forward KKT, multiplier denominators24');
assert(dot(v1,r1)===18&&dot(v2,r1)===24,'reverse KKT, positive multiplier7/18');
const V=[[1,1,1],[-1,-1,-1],v1,v2];
function run(order,N=1000000){
 const x=[0,0,0],out=[];
 for(let k=1;k<=N;k++){
  for(const a of order){let update=0;for(const v of V)update+=v[a]/(1+Math.exp(dot(v,x)));x[a]+=update;}
  if(k===1000||k===10000||k===100000||k===1000000){
   let margins=V.slice(2).map(v=>dot(v,x));
   out.push({k,xLog:x.map(y=>y/Math.log(k)),scaled:margins.map(m=>k/(1+Math.exp(m))),margins,risk:k*(V.reduce((s,v)=>s+Math.log1p(Math.exp(-dot(v,x))),0)-2*Math.log(2))});
  }
 }
 return out;
}
const forward=run([0,1,2]),reverse=run([2,1,0]);
const slopes=arr=>arr[3].margins.map((x,i)=>(x-arr[2].margins[i])/Math.log(10));
const fs=slopes(forward),rs=slopes(reverse);
assert(Math.abs(forward[3].risk-3/8)<.001&&Math.abs(reverse[3].risk-7/18)<.001,'risk trend');
assert(Math.abs(fs[0]-1)<.005&&Math.abs(fs[1]-1)<.01,'forward exponent finite-difference trend');
assert(Math.abs(rs[0]-1)<.005&&Math.abs(rs[1]-4/3)<.01,'reverse exponent finite-difference trend');
console.log(JSON.stringify({exact:{forwardDirection:[.5,-.5,0],reverseDirection:[5/9,-4/9,-1/9],forwardExponents:[1,1],reverseExponents:[1,4/3],forwardCoefficients:[1/3,1/24],reverseCoefficients:[7/18,0]},forward,reverse,finiteDifferenceSlopes:{forward:fs,reverse:rs},note:"Triangular and KKT checks are exact integer arithmetic; finite trajectories only diagnostic."},null,2));
