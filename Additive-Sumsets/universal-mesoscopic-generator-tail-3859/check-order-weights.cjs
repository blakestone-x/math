"use strict";
const assert=require("node:assert/strict");
const gcd=(a,b)=>b?gcd(b,a%b):a;
const N=4096,phi=Array.from({length:N+1},(_,n)=>n),pr=[];
for(let k=2;k<=N;++k)if(phi[k]===k){pr.push(k);for(let n=k;n<=N;n+=k)phi[n]-=phi[n]/k;}
let compared=0;
for(let b=2;b<=N;++b){
 let sum=0,J=BigInt(b)**2n;
 for(const p of pr){if(p>b)break;if(b%p===0) {const x=BigInt(p);J=J/(x*x)*(x*x-1n);}}
 for(let g=1;g<=b;++g)if(b%g===0){let n=b/g;sum+=n*phi[g]*phi[n];++compared;}
 assert.equal(BigInt(sum),J);
 if(phi[b]===b-1)assert.equal(BigInt(b*phi[b])*BigInt(b+1),J*BigInt(b));
}
let prefix=1,primorials=0;
for(const p of pr.slice(0,5)){
 prefix*=p;
 let J=1; const factors=pr.slice(0,++primorials);
 for(const q of factors)J*=q*q-1;
 for(let g=1;g<=prefix;g++)if(prefix%g===0){
  const n=prefix/g, numerator=n*phi[g]*phi[n];
  let u=1,v=1;
  for(const q of factors){u*=g%q===0?1:q;v*=q+1;}
  assert.equal(numerator*v,J*u);
 }
}
console.log({compared,primorials});
