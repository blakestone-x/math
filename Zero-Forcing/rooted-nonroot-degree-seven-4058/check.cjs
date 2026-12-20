"use strict";
const assert=require("node:assert/strict");
const Max=150;
const C=Array.from({length:Max+1},(_,n)=>Array(n+1).fill(0n));
C[0][0]=1n;
for(let n=1;n<=Max;n++)for(let j=0;j<=n;j++)C[n][j]=(C[n-1][j]??0n)+(C[n-1][j-1]??0n);
const ch=(n,k)=>C[n]?.[k]??0n;
let total=0,certUnion=0,certDelete=0;const bad=[];
for(let n=8;n<Max;n++)for(let k=1;2*k<n;k++){
  total++;
  const path=ch(n-k,k), all=ch(n,k);
  if(7n*BigInt(n-1)*ch(n-8,k-7)<=all-path){certUnion++;continue;}
  const Bden=ch(n,8);
  let ok=false;
  for(let ell=k;ell<=n;ell++){
    // a given closed 8-set has at least 7 of its vertices present, specifically
    // the actor plus 6 or 7 chosen neighbors. Exactly 7 has 7 allowed choices.
    const numerator=7n*ch(ell,7)*BigInt(n-ell)+ch(ell,8)*8n;
    const denominator=8n*Bden;
    // expectation (n−1)*numerator/denominator; Markov on ≥ell−k+1 bad.
    const den=BigInt(ell-k+1)*denominator;
    const num=den-BigInt(n-1)*numerator;
    if(num>0n && num*all>=den*ch(ell,k)*path){ok=true;break;}
  }
  if(ok)certDelete++;else bad.push([n,k]);
}
assert(bad.length===0);
assert(total===5467 && certUnion===4873 && certDelete===594);
console.log({total,certUnion,certDelete});

const S=10n**28n, N=34n;
const floor=(n,d)=>n>=0n ? n/d : -((-n+d-1n)/d);
const ceil=(n,d)=>-floor(-n,d);
const add=([a,b],[c,d])=>[a+c,b+d];
const scale=([a,b],n,d=1n)=>n>=0n?[floor(a*n,d),ceil(b*n,d)]:[floor(b*n,d),ceil(a*n,d)];
function logUnit(x,y) {
  // 1 <= x/y <= 2. The positive tail is bounded by its value at t=1/3.
  assert(y<=x && x<=2n*y);
  const u=x-y, v=x+y;
  let l=0n,h=0n;
  for(let j=0n;j<N;j++) {
    const k=2n*j+1n, a=2n*S*u**k,b=k*v**k;
    l+=floor(a,b);h+=ceil(a,b);
  }
  h+=ceil(18n*S,8n*(2n*N+1n)*3n**(2n*N+1n));
  return [l,h];
}
const L2=logUnit(2n,1n);
function log(x,y) {
  assert(x>0n&&y>0n);
  let e=0n;
  while(x<y){x*=2n;e--;}
  while(x>=2n*y){y*=2n;e++;}
  return add(scale(L2,e),logUnit(x,y));
}
function entropy(a,b) {
  const q=b-a,m=b-2n*a;
  return add(scale(log(m,b),m,b),scale(log(q,b),-2n*q,b));
}
function kl(a,b,p,q) {
  return add(scale(log(a*q,b*p),a,b),scale(log((b-a)*q,b*(q-p)),b-a,b));
}

function cost7(p,q){
  const all=q**8n;
  return scale(log(all-p**7n*(7n*q-6n*p),all),-1n);
}
const harris=[[1n,12n,11n,50n,3n,10n],[11n,50n,9n,25n,53n,100n]];
for(const [a,b,c,d,p,q] of harris) {
  const neg=scale(cost7(p,q),-1n);
  const e=add(entropy(a,b),neg),f=add(kl(c,d,p,q),neg);
  assert(500n*e[0]>3n*S);assert(500n*f[0]>3n*S);
  if(a===11n&&b===50n){assert(100n*e[0]>S);assert(100n*f[0]>S);}
  console.log("Harris scaled lower margins",e[0].toString(),f[0].toString());
}
const deletion=[
 [36n,39n,43n,1n,4n,1n,50n],
 [39n,42n,46n,1n,4n,1n,50n],
 [42n,46n,53n,1n,4n,1n,50n],
 [46n,50n,60n,1n,100n,1n,10n]
];
for(const [a,b,p,u,v,w,z] of deletion) {
  const U=100n, N0=150n;
  const neg=add(scale(log(a,p),a,U),scale(log(p-a,p),p-a,U));
  const h=add(entropy(a,U),neg);
  assert(h[0]*z>w*S);
  const den=U**8n*(N0-7n);
  const num=p**7n*((7n*U-6n*p)*(N0-7n)+42n*(U-p));
  assert(num*U*v <den*(p-b)*(v-u));
  console.log("Deletion scaled entropy gap",h[0].toString());
}
console.log("All interval inequalities pass at scale",S.toString());

const L=(p,q)=>[(q-p)**2n,q*(q-2n*p)];
let [a,b]=L(22n,100n);assert(10n*a<11n*b);
[a,b]=L(36n,100n);assert(2n*a<3n*b);
[a,b]=L(46n,100n);assert(a<4n*b);
// x=.9: e^x>1+x+x²/2=2.305>2.1.
// x=1.5: e^x>1+x=2.5 (strict).
// x=3: first five terms of e^x exceed 16.
assert(24+72+108+108+81>16*24);
// x=15: use terms 8 and 9.
assert(9n*15n**8n+15n**9n>15000n*362880n);
console.log("PASS: rooted correction factors and exponential bounds");
