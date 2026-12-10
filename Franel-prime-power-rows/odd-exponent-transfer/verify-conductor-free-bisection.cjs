'use strict';
function row(n){let v=[1n];for(let k=1;k<=n;k++)v.push(v.at(-1)*BigInt(n-k+1)/BigInt(k));return v}
let tests=0,coords=0,cen=0;for(let a=3;a<=17;a+=2){const b=(a-1)/2,R=row(a-1),m0=BigInt((a+1)/2),cen0=R[b]**m0;if(R.reduce((s,x)=>s+x**m0,0n)>=2n*cen0)throw Error('width-one peak domination');cen++;
 for(const T of [21,25,27,33,35]){let V=row(a*T-1);for(let m=2n;m<BigInt((a+1)/2);m++){const B=Array.from({length:a},(_,i)=>V.slice(i*T,(i+1)*T).reduce((s,x,k)=>s+(k%2?-1n:1n)*x**m,0n));let sum=0n;for(let i=0;i<b;i++){if(B[i]<=sum)throw Error('child superincrease');sum+=B[i];coords++}for(let sign=0;sign<1<<b;sign++){let H=R[b]**m,K=B[b];for(let i=0;i<b;i++){const w=BigInt(sign>>i&1?-2:2);H+=w*R[i]**m;K+=w*B[i]}if(H===0n&&K===0n)throw Error('simultaneous signed bisection');tests++}}}}
console.log('width-one central dominance checks:',cen);console.log('composite-width outer superincrease checks:',coords);console.log('symmetric sign profiles with no simultaneous zero:',tests);
