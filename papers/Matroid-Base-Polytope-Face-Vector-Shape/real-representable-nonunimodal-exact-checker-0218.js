// Exact certificate; Node >= 18.
const assert=require('node:assert/strict');
function C(n,k){if(k<0||k>n||n<0)return 0n;let x=1n;for(let i=1;i<=k;i++)x=x*BigInt(n-i+1)/BigInt(i);return x}
const n=47,k=22,b=n-k,s=364;
const D=Array.from({length:k+1},()=>Array(s+1).fill(0n));D[0][0]=1n;
for(let i=1;i<=n;i++)for(let j=Math.min(k,i);j>=1;j--)for(let u=s;u>=i;u--)D[j][u]+=D[j-1][u-i];
const R=D[k][s];assert.equal(R,205675108n);console.log('nonbases',R.toString());
function f(j){let y=0n;for(let l=1;l<=j;l++)y+=C(n-j-1,k-l);
return C(n,j+1)*y+R*(C(n,j+2)-C(k,j+2)-C(b,j+2)-BigInt(k)*C(b,j+1)-BigInt(b)*C(k,j+1)-BigInt(k)*C(b,j)-BigInt(b)*C(k,j))}
const expected=[3858763117960247557500n,3876882827857119000250n,3876243539434852389210n,3890885885723968095910n,3893072497517296971090n,3813968660131506774630n];
for(let j=16;j<=21;j++){assert.equal(f(j),expected[j-16]);console.log('f_'+j,f(j).toString())}
assert(f(17)>f(16)&&f(17)>f(18));assert(f(20)>f(19)&&f(20)>f(21));console.log('PASS: separated strict peaks at 17 and 20');
