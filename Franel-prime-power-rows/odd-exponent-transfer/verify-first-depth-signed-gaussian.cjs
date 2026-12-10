'use strict';
const prime=n=>{for(let i=2;i*i<=n;i++)if(n%i===0)return false;return n>=2};let ratios=0,geoms=0,phase=0;
for(let a=9;a<=101;a+=2){let b=(a-1)/2,R=[1n];for(let j=1;j<a;j++)R.push(R.at(-1)*BigInt(a-j)/BigInt(j));for(let j=1;j<=b;j++){for(let i=2;i<=j;i++){if(R[i-2]*BigInt(a-j)>R[i-1]*BigInt(j))throw Error('successive-tip ratio');ratios++}
 for(const m of [2n,3n,4n,7n]){let B=BigInt(a-j)**m,C=BigInt(j)**m;let sum=R.slice(0,j).reduce((s,h)=>s+h**m,0n);if(sum*(B-C)>R[j-1]**m*B)throw Error('geometric envelope');geoms++;}}
}for(let a=3;a<=13;a+=2)for(const p of [17,19,23,29,31]){let N=a*p-1,B=[1n];for(let k=1;k<=N;k++)B.push(B.at(-1)*BigInt(N-k+1)/BigInt(k));for(let j=1;j<=(a-1)/2;j++){for(const m of [2n,3n,5n]){let s=0n;for(let k=0;k<p;k++)s+=(k%2?-1n:1n)*B[(j-1)*p+k]**m;const c=B[j*p-1]**m;if(2n*s<c||s>c)throw Error('convex child block');phase++;}}}
console.log('exact parent successive-tip tests:',ratios);console.log('integer-power geometric envelopes:',geoms);console.log('signed convex child-block bounds:',phase);
