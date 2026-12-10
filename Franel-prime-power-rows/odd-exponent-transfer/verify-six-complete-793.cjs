"use strict";const assert=require("node:assert/strict");
const jobs=[];
const widths=[7,11,13,17,19,23,29,31];
for(const U of widths){let C=1n,X=1n;for(let j=2*U;j<3*U;j++){C*=BigInt(j);X*=BigInt(6*U-j);}
 for(let m=2;BigInt(32*U*(3*U+1)**2)*C**BigInt(m)>=X**BigInt(m);m++)for(const u of [-1,1])for(const v of [-1,1])jobs.push({U,P:U*U,m,u,v});}
const pow=(a,m,p)=>{let r=1;for(;m;m=Math.floor(m/2),a=a*a%p)if(m%2)r=r*a%p;return r;};
let left=jobs,history=[];
for(const p of [101,103,107,109,113,127]){
 const cache=new Map(),f=[1];for(let i=1;i<p;i++)f.push(f[i-1]*i%p);
 const inv=f.map(v=>pow(v,p-2,p));
 function binom(N,k){let v=1;while(N){const a=N%p,b=k%p;if(a<b)return 0;v=v*f[a]%p*inv[b]%p*inv[a-b]%p;k=Math.floor(k/p);N=Math.floor(N/p);}return v;}
 function terms(T,m){const key=T+","+m;if(cache.has(key))return cache.get(key);const sums=[0,0,0];for(let j=0;j<3*T;j++){const z=Math.floor(j/T);sums[z]=(sums[z]+pow(binom(6*T-1,j),m,p))%p;}cache.set(key,sums);return sums;}
 left=left.filter(({U,P,m,u,v})=>{const [a,b,c]=terms(P,m),[A,B,C]=terms(U,m);return (a+u*b+v*c-pow(2,6*(P-U)*m,p)*(A+u*B+v*C))%p===0});
 history.push([p,left.length]);if(!left.length)break;
}
assert.equal(left.length,0);
let S=0n,C=1n,x7=0n;for(let j=0;j<=21;j++){if(j>=7&&j<14)S+=C;if(j===20)x7=C;C=C*BigInt(41-j)/BigInt(j+1);}
assert(8n*S<2n**41n);assert(8n*x7<2n**41n);
assert(7n*729n**6n<1024n**6n);assert(55n*729n**10n<4n*1024n**10n);
assert(2n*729n**6n<1024n**6n);assert(98n*729n**42n<1024n**42n);assert(7n*729n**6n<3125n**6n);
assert(512n*35n**3n < 7n**9n); // e^18 > 7^9
console.log(JSON.stringify({profiles:jobs.length,history,smallSecondBlock:String(S),centralNumerator:String(x7)}));