"use strict";
const assert=require("node:assert/strict");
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
function c9(p,q){
  const all=q**10n;
  return scale(log(all-p**9n*(9n*q-8n*p),all),-1n);
}
const rows=[[1n,12n,1n,4n,37n,100n],[1n,4n,429n,1000n,31n,50n]];
for(const [a,b,c,d,p,q] of rows) {
  const neg=scale(c9(p,q),-1n);
  const em=add(entropy(a,b),neg), dm=add(kl(c,d,p,q),neg);
  assert(150n*em[0]>S);assert(150n*dm[0]>S);
  console.log("Scaled lower margins",em[0].toString(),dm[0].toString(),"at scale",S.toString());
}
const P=171n,Q=500n,R=Q-P;
// E|W'|/n <= P/Q + (R/Q)^10 + 9(P/Q)(R/Q)^9.
assert(1000n*(P*Q**9n+R**10n+9n*P*R**9n)<429n*Q**10n);
assert(18n*105n*429n**9n<1000n**9n);
// 1+0.7+0.7^2/2+0.7^3/6 > 2, scaled by 6000.
assert(6000+4200+1470+343>12000);
console.log("PASS: exact entropy, Chernoff, fort and small-order margins");
