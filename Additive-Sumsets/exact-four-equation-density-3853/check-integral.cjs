"use strict";
const assert=require("node:assert/strict");
function J(a,b) {return Math.abs(a-b)<1e-9?Math.log(a):(b*Math.log(b)-a*Math.log(a))/(b-a)-1}
let count=0,maxError=0,total=0;
for(let i=1;i<90;++i) for(let j=1;j<90;++j) {
  const x=i/90,y=j/90,w=x+y,A=(1-y)/(1+x),B=(1+y)/(1-x);
  const f=J(A,B)-J(A,1)-J(1,B);
  const g=1-((1-y)*(1+x)*Math.log((1+x)/(1-y))+(1+y)*(1-x)*Math.log((1+y)/(1-x)))/(2*w);
  maxError=Math.max(maxError,Math.abs(f-g)); ++count;
}
assert(maxError<1e-11);
for(let i=0;i<100000;++i) {
  const r=(i+.5)/200000;
  total+=(Math.log(2)/(1-r)**2+r*Math.log(r)/(1-r)**3)/200000;
}
assert(Math.abs(total-(Math.log(2)-.5))<1e-8);
console.log({count,maxError,total,p4:total/(Math.PI**2/6)});

const D=a=>-Math.log(a)/(a-1)+(a+1)*Math.log((a-1)/a);
const answer=Math.log(3)/2-2*Math.log(2)/3;
const I1=Math.log(4/3)-(D(3)-D(2))/3;
const I2=(D(2)/2-D(1.5)/6-D(3)/3)/2 + Math.log(2)/3-(D(4)-D(2))/8;
assert(Math.abs(I1-answer)<1e-12 && Math.abs(I2-answer)<1e-12);
let g1=0,g2=0;
const N=700;
for(let i=0;i<N;++i) for(let j=0;j<N;++j) {
  const x=(i+.5)/N, yy=(j+.5)/N, B=(y)=>(1+y)/(1-x);
  const A=(y,K)=>(1-K*y)/(1+K*x);
  const F=(y,K)=>J(A(y,K),B(y))-J(A(y,K),1)-J(1,B(y));
  g1+=F(1+yy,.5)/(x+1+yy)**2/N**2;
  g2+=(F(yy/2,2)-F(yy/2,1))/(x+yy/2)**2/(2*N**2);
}
assert(Math.abs(g1-answer)<1e-4 && Math.abs(g2-answer)<1e-4);
const p3=3/Math.PI**2,p4=(Math.log(2)-.5)/(Math.PI**2/6),p5=(I1+I2)/(Math.PI**2/6);
console.log({I1,I2,g1,g2,p3,p4,p5,cdf4:p3+p4,cdf5:p3+p4+p5});
