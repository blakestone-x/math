'use strict';
// Exact numerical guards from the pulse and all-gap concavity arguments.
const assert=require('node:assert/strict');
const gcd=(a,b)=>b?gcd(b,a%b):(a<0n?-a:a);
const q=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);const g=gcd(a,b);return[a/g,b/g]};
const add=([a,b],[c,d])=>q(a*d+c*b,b*d);
const sub=([a,b],[c,d])=>q(a*d-c*b,b*d);
const mul=([a,b],[c,d])=>q(a*c,b*d);
const lt=([a,b],[c,d])=>a*d<c*b;
const C=(n,k)=>{let v=1n;for(let j=1;j<=k;j++)v=v*BigInt(n-j+1)/BigInt(j);return v};
function derivative(c,n){
 const N=c*n+1;let D=q(0);
 for(let j=0;j<=n;j++)for(let h=0;h<=N-1-c*j;h++){
  let x=c*j+h+2;
  D=add(D,q(BigInt(2*N)*(h%2?-1n:1n)*C(N-1,c*j)*C(N-1-c*j,h),BigInt(x)*(1n<<BigInt(x))));
 }
 return D;
}
const combine=(a,b,c)=>add(sub(a,mul(q(2),b)),c);
const guard=[q(-487,53760),q(-335,12288),q(-1663059,36700160)];
for(let c=4;c<=6;c++){
 const d=combine(...[1,2,3].map(n=>derivative(c,n)));
 assert.deepEqual(d,guard[c-4]);assert(lt(d,q(-9,1000)));
}
const pulse=n=>add(q(1),q(4n**BigInt(n)+(n%2?-1n:1n),BigInt(8*(2*n+1))*4n**BigInt(n)));
assert.deepEqual(combine(pulse(1),pulse(2),pulse(3)),q(-11,2560));
assert(lt(add(add(q(-5,23),q(12870,65536)),q(1,131072)),q(-9,1000)));
assert(lt(add(q(-9,1000000),q(37,16000000)),q(-6,1000000)));
console.log('Exact shifted-Hankel and uniform concavity guards pass.');
