'use strict';
function prime(x){for(let i=2;i*i<=x;i++)if(x%i===0)return false;return x>=2}
let nvec=0,rows=0;for(let a=3;a<=15;a+=2){const b=(a-1)/2;for(const T of [17,19,23]){let n=a*T-1,B=[1n];for(let k=1;k<=n;k++)B.push(B.at(-1)*BigInt(n-k+1)/BigInt(k));let sums=Array.from({length:a},(_,i)=>[2n,3n].map(m=>{let t=0n;for(let k=0;k<T;k++)t+=(k%2?-1n:1n)*B[i*T+k]**m;return t}));
 for(let z=0;z<(1<<b);z++){let s=[1,...Array.from({length:b},(_,i)=>1-2*(z>>i&1))],h=s.findIndex((v,i)=>i>0&&s[i-1]===v);if(h<0)continue;nvec++;let H=[0n,0n];for(let i=0;i<a;i++)for(let m=0;m<2;m++)H[m]+=BigInt(s[Math.min(i,a-1-i)])*sums[i][m];for(let l=(a-h)*T+1;l<a*T;l++)if(prime(l)){if(H.some(v=>v%BigInt(l)!==0n))throw Error('sign-run product');rows+=2}}
 }}if(40n**5n<=2500n*3n*1024n)throw Error('two-width bound');console.log('symmetric sign-run profiles:',nvec);console.log('full row/prime exact divisibility tests:',rows);
