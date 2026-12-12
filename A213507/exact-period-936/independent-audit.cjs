'use strict';
const assert=require("node:assert/strict");
const N=200,Cat=[1n],a=[1n];
for(let n=1;n<=N;n++){
 const j=BigInt(n);
 Cat.push(Cat[n-1]*(4n*j-2n)/(j+1n));
 let F=1n,S=0n;
 for(let k=0;k<n;k++){S+=F*Cat[k+1]*a[n-1-k];F*=BigInt(n-1-k);}
 assert.equal(S,(j*j+5n*j-5n)*a[n-1]-(n===1?0n:2n*(j-1n)**2n*(2n*j-1n)*a[n-2]));
 assert.equal(S%j,((-1n)**j+j)%j); a.push(S);
}
const list=[];
for(let p=2;p<=97;p++){
 if(Array.from({length:p-2},(_,i)=>i+2).some(q=>p%q===0))continue;
 const M=BigInt(p);
 if(a.slice(0,p).every(x=>x%M!==0n))list.push(p);
 for(let j=0;j<p;j++)assert.equal((a[j+p]-(p===2?1n:-1n)*a[j])%M,0n);
}
assert.deepEqual(list,[2,5,13,29,31,37,41,43,53,71,97]);
let checked=0;
for(let k=1n;k<=256n;k++){
 const period=k<=2n?1n:(k%2n===1n?2n*k:k);
 const U=[1n%k,1n%k];
 for(let j=1n;j<2n*period;j++)U.push(((j*j+7n*j+1n)*U.at(-1)-2n*j*j*(2n*j+1n)*U.at(-2))%k);
 for(let i=0;i<Number(period);i++)assert.equal((U[i+Number(period)]-U[i])%k,0n);
 for(let d=1n;d<period;d++)if(period%d===0n)assert(U.slice(0,Number(period)).some((x,i)=>(x-U[(i+Number(d))%Number(period)])%k!==0n));
 checked++;
}
console.log(JSON.stringify({exactCatalanConvolutionRows:N,moduli:checked,nondividingPrimesThrough97:list}));
