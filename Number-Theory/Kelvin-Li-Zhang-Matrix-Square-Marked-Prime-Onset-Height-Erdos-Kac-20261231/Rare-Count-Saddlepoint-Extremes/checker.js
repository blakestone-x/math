
'use strict';
// Finite exact checks of prime-odds product, rational exponential tilting,
// count conditioning, complement decomposition, and coefficient ratio.
const assert=(x,m)=>{if(!x)throw Error(m)};
const ps=[3,5,7,11,13,17,19,23];
const choose2=l=>BigInt(l*(l-1)/2);
function params(l,r){return ps.map(pp=>{let p=BigInt(pp),s=l-2;
 let a=p**BigInt(l)-BigInt(l)*p+BigInt(l-1),n=choose2(l)*(p-1n)**2n*p**BigInt(l-2),d=2n*a*p**BigInt(r*s);
 assert(n>0n&&d>n,'proper mark probability');return [n,d-n]})}
const prod=(a)=>a.reduce((x,y)=>x*y,1n);
function poly(v){let a=[1n];for(let [n,b] of v){let w=Array(a.length+1).fill(0n);for(let k=0;k<a.length;k++){w[k]+=b*a[k];w[k+1]+=n*a[k]}a=w}return a}
function weight(v,S){return prod(v.map(([n,b],i)=>(S>>i)&1?n:b))}
const pop=x=>{let n=0;while(x){x&=x-1;n++};return n};
let polynomialCases=0,tiltChecks=0,subsetChecks=0,ratioChecks=0,splitChecks=0;
for(let [l,r] of [[3,2],[3,3],[4,1],[4,2],[5,1],[6,3]]){
 const v=params(l,r),a=poly(v),N=v.length,den=prod(v.map(([n,b])=>n+b));assert(a.reduce((x,y)=>x+y,0n)===den,'probability normalization');polynomialCases++;
 let brute=Array(N+1).fill(0n);for(let S=0;S<1<<N;S++)brute[pop(S)]+=weight(v,S);
 assert(brute.every((x,i)=>x===a[i]),'subset product exact');
 for(let k=0;k<N;k++){assert(BigInt(k+1)*a[k+1]*a[0]<=a[k]*a[1],'coefficient ratio');ratioChecks++}
 for(let [u,b] of [[1n,1n],[2n,1n],[7n,1n],[3n,2n],[13n,5n]]){
  let tilt=v.map(([n,z])=>[u*n,b*z]),c=poly(tilt);
  for(let k=0;k<=N;k++){assert(c[k]===u**BigInt(k)*b**BigInt(N-k)*a[k],'tilt coefficient');tiltChecks++}
  for(let S=0;S<1<<N;S++){let k=pop(S);assert(weight(tilt,S)*a[k]===weight(v,S)*c[k],'conditional law invariant');subsetChecks++}
  for(let cut=1;cut<N;cut++){let left=poly(tilt.slice(0,cut)),right=poly(tilt.slice(cut));for(let k=0;k<=N;k++){let sum=0n;for(let j=0;j<right.length;j++)if(k>=j&&k-j<left.length)sum+=right[j]*left[k-j];assert(sum===c[k],'rest-extreme count convolution');splitChecks++}}
 }
}
console.log({polynomialCases,tiltChecks,subsetChecks,ratioChecks,splitChecks,status:'PASS'});

