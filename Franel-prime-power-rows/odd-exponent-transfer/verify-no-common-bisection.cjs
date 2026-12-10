'use strict';
const ok=(b,s)=>{if(!b)throw Error(s)}, row=n=>{let h=[1n];for(let i=1;i<=n;i++)h.push(h[i-1]*BigInt(n+1-i)/BigInt(i));return h};
let small=0,profiles=0,passed=0,all=0;
// With real symmetric signs, normalize central coefficient to +1; m<a/2.
for(let a=3;a<=31;a+=2){const b=(a-1)/2,H=row(a-1);for(let m=2;m<=b;m++){const Z=H.map(h=>h**BigInt(m));for(let z=0;z<2**b;z++){let L=Z[b];for(let i=0;i<b;i++)L+=BigInt(z>>i&1?-2:2)*Z[i];ok(L!==0n,'small signed bisection');small++}}}
const pows=Array.from({length:200},(_,i)=>i?BigInt(i)**BigInt(i):1n);
for(let a=33;a<=199;a+=2){const b=(a-1)/2,A=BigInt(a),H=row(a-1),Q=pows[a];let Z=H.slice();
 for(let m=2;m<=b;m++){const M=BigInt(m);Z=Z.map((v,i)=>v*H[i]);let J=Z.reduce((t,x,i)=>t+(i%2?-x:x),0n);if(J<0n)J=-J;
 // cos(pi/(2m)) < cos(157/(100m)) <= 1-x^2/2+x^4/24.
 const f=157n,g=100n*M,den=24n*g**4n,num=den-12n*f*f*g*g+f**4n;
 const lhs=(5n*M-2n)*Q*den**A, scale=5n*M*(2n*num)**A;
 const poss=j=>lhs<scale*pows[j]*pows[a-j]; // includes all ma log(R/G)<2/5
 let lo=0,hi=b+1;while(hi-lo>1){const k=(hi+lo)>>1;if(poss(k))lo=k;else hi=k}
 ok(!lo||poss(lo),'low endpoint');ok(hi>b||!poss(hi),'high endpoint');let S=0n;for(let i=0;i<lo;i++)S+=Z[i];
 ok(J>4n*S,'parent/outer comparison '+[a,m,lo]);profiles++;passed+=lo;all+=b;
 }}console.log('small normalized real-sign tests:',small);console.log('exact rational cutoff profiles:',profiles);console.log('outer indices excluded by parent dominance:',passed);console.log('outer indices excluded by spectral cutoff:',all-passed);
