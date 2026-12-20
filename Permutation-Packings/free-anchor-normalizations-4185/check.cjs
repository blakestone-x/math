"use strict";
const assert=require("node:assert/strict");
function fact(n){let r=1n;for(let i=2n;i<=n;i++)r*=i;return r;}
function ratio(c,a,n){
 const d=c+a;let den=fact(c-1n)*(d*n+c)*c**(c*n);
 for(let s=1n;s<=n;s++)for(let j=0n;j<c;j++)den*=d*s+j;
 return [fact(c*(n+1n))*d**(c*n),den];
}
for(const [c,a,b,n,p,q] of [[3n,1n,2n,1n,64n,63n],[3n,2n,1n,2n,12500n,11583n],[4n,1n,1n,1n,625n,576n]]){
 const [x,y]=ratio(c,a,n);
 assert.equal(x*q,y*p);
 assert(x*(1000n-b*(n+1n)-(c+a)*n)>1000n*y);
}
let prefixChecks=0;
for(let c=2n;c<=16n;c++)for(let a=0n;a<=20n;a++){
 // Use A*=a(c+1)/(2c), and all denominator factors scaled by 2c(c+a).
 const d=c+a,L=2n*c*d,A=a*(c+1n);
 const r=A+2n*c*(c+1n);
 const aa=[r],bb=[];
 for(let j=2n;j<=c+1n;j++)aa.push(L+2n*d*j);
 for(let j=1n;j<=c;j++)bb.push(L+A+2n*c*j);
 bb.push(r+L);
 assert(aa.every((v,i)=>i===0||v>=aa[i-1]));
 assert(bb.every((v,i)=>i===0||v>=bb[i-1]));
 let diff=0n;for(let i=0;i<aa.length;i++){diff+=bb[i]-aa[i];assert(diff>=0n);}
 assert.equal(diff,0n);prefixChecks++;
}
console.log({rationalBoundaryWitnesses:3,thresholdPrefixChecks:prefixChecks});
