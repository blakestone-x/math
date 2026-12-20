'use strict';
const assert=require('node:assert/strict');
const grid=1000000n;
function bound(n,j){
 const a=j*grid/2n; let lo=0n,hi=a+1n;
 function good(q){return 2n*(n+2n*j-5n)*q*grid-8n*q*q>=3n*j*(j-1n)*grid*grid}
 if(!good(a))return a+1n;
 while(hi-lo>1n){let m=(lo+hi)/2n;if(good(m))hi=m;else lo=m}
 return hi;
}
function finite(N){let count=0;const G=10n**20n;for(let n=4n;n<BigInt(N);n+=2n){
 let score=G;
 for(let j=0n;j<n/4n;j++){
 let q=j<2n?0n:bound(n,j);
 score=score*((2n*n-5n*j)*grid-2n*q)*(n-j)/(2n*grid*(n-2n*j)*(n-2n*j-1n));
 if(j>=n/5n+1n){assert(score>=G); count++}
 }
}return count}

function large(Bi,Ni){
const B=BigInt(Bi),N=BigInt(Ni),G=1000000000n;let pos=0n,neg=0n,prev=0n,variation=0n;
const floor=(a,b)=>a>=0n?a/b:(a-b+1n)/b;
for(let i=0n;i<B/4n;i++){
 const a=i,b=i+1n;
 function good(q){return 2n*((B+2n*a)*N-5n*B)*q*B*G-8n*q*q*B*B*N>=3n*b*b*N*G*G}
 let lo=0n,hi=G/4n;
 while(hi-lo>1n){let m=(lo+hi)/2n;if(good(m))hi=m;else lo=m}
 if(!good(hi))throw Error('root');
 // ratio (1-5b/(2B)-hi/G)(1-a/B)/(1-2a/B)^2
 let u=((2n*B-5n*b)*G-2n*B*hi)*(B-a);
 let v=2n*G*(B-2n*a)**2n;
 let delta=u-v,M=u<v?u:v;
 const l=floor(G*(2n*M*M*delta-delta*delta*v),2n*M*M*v);
 const f=i<B/5n?(l>0n?l:0n):(l<0n?l:0n);variation+=f>=prev?f-prev:prev-f;prev=f; if(i<B/5n && l>0n) pos+=l;
 if(i>=B/5n && l<0n) neg+=l;
 assert(u>0n);
}
assert(pos+neg>0n); assert(N*(pos+neg)>B*(variation-prev)); return [pos,neg,variation,prev];
}
assert.equal(finite(300),994);
console.log(large(4000,300).map(String));
console.log('994 finite ranks and 1000 large-order bins passed.');
