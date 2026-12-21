'use strict';
const assert=require('node:assert/strict');
const F=(n,d=1n)=>[BigInt(n),BigInt(d)];const add=([a,b],[c,d])=>F(a*d+b*c,b*d),sub=([a,b],[c,d])=>F(a*d-b*c,b*d),mul=([a,b],[c,d])=>F(a*c,b*d),div=([a,b],[c,d])=>F(a*d,b*c),cmp=([a,b],[c,d])=>a*d-c*b;
let sizes=0,shifts=0;
for(let g=3n;g<=180n;g++){
const a0=F(g,g-2n),d0=add(F(g),a0),A=F(2n,g),D=div(add(a0,F(2n)),d0),Q=g===3n?F(4n,3n):F(3n,g),one=F(1n);
assert.equal(cmp(A,div(add(a0,one),d0)),0n);assert(cmp(A,D)<0n&&cmp(D,Q)<0n&&cmp(Q,add(A,one))<0n&&cmp(Q,add(D,one))<0n);
const exponent=div(sub(Q,D),sub(Q,A));assert.equal(cmp(exponent,g===3n?F(3n,4n):F(1n,g-1n)),0n);
for(let i=1n;i<g;i++){const p=i===g-1n?F(g+1n,g):F(i+1n,g),b=i===g-1n?add(one,A):div(add(a0,F(i+1n)),d0);assert(cmp(p,b)<0n);if(i===1n)assert.equal(cmp(p,A),0n);if(i===2n)assert.equal(cmp(p,Q),0n);if(i>2n)assert(cmp(p,Q)>0n);shifts++;}
sizes++;
}console.log({sizes,shifts});
