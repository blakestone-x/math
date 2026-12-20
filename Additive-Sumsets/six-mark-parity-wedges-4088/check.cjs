"use strict";
const assert=require("node:assert/strict");
const F=(a,b=1n)=>[BigInt(a),BigInt(b)];
const add=([a,b],[c,d])=>[a*d+b*c,b*d];
const sub=(x,[c,d])=>add(x,[-c,d]);
const mul=([a,b],[c,d])=>[a*c,b*d];
const p4=([a,b])=>[a**4n,b**4n];
const ge=([a,b],[c,d])=>a*d>=b*c;
for(let i=0;i<50;i++){
 const l=F(i,2000), n=BigInt(i+1);
 const A=F(2000n,2n*(2000n-n)), e=F(1,50);
 const B=sub(sub(F(2000n,2000n+n),A),e);
 const R=sub(mul(F(4),B),mul(F(3),A));
 const R1=sub(R,mul(F(3),e));
 assert(R1[0]>0n && ge(add(mul(F(1,24),sub(p4(R),p4(R1))),mul(F(1,48),mul(l,sub(F(1),l)))),F(1,2000)));
}
assert(ge(F(39,40*40*48),F(1,2000)));
assert(ge(F(2,25*160),F(1,2000)));
console.log("50 exact wedge guards and both volume-tail guards pass");
