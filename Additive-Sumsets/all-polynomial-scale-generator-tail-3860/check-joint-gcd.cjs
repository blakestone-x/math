"use strict";
const assert=require("node:assert/strict");
const gcd=(a,b)=>b?gcd(b,a%b):a;
const M=100;
const phi=Array.from({length:M+1},(_,n)=>n);
for(let p=2;p<=M;++p)if(phi[p]===p)for(let n=p;n<=M;n+=p)phi[n]-=phi[n]/p;
let tests=0,terms=0;
for(let b=2;b<=M;++b) {
 const div=[];let Q=1n;
 for(let d=1;d<=b;++d){Q=Q*BigInt(d)/gcd(Q,BigInt(d));if(b%d===0)div.push(d);}
 const H=[0n];for(let i=1;i<=b;++i)H[i]=H[i-1]+Q/BigInt(i);
 let pp=1n,qq=1n;
 for(let p=2;p<=b;++p)if(phi[p]===p-1&&b%p===0){pp*=BigInt(p+1);qq*=BigInt(p);}
 for(let U=0;U<=Math.ceil(Math.sqrt(b));++U)for(let S=0;S<=b;S+=1+Math.floor(b/8)){
  let a=0n,c=0n;
  for(let j=1;j<=U;++j)for(let s=1;s<=S;++s){a+=BigInt(gcd(s,gcd(j,b)))*(Q/BigInt(s));++terms;}
  // Each j*d<=S<=b, so Q/j is divisible by d in the harmonic term.
  for(const d of div)c+=BigInt(phi[d]*Math.floor(U/d))*(H[Math.floor(S/d)]/BigInt(d));
  assert.equal(a,c);
  assert(c*qq<=BigInt(U)*H[S]*pp);
  ++tests;
 }
}
console.log({tests,terms});
