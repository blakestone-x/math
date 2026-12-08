// Node.js 18+, no packages. Uses literal binomial rows, not the block identity.
"use strict";
function mod(a,m){return (a%m+m)%m}
function pow(a,r,m){let x=1n;for(a=mod(a,m);r;r>>=1n,a=a*a%m)if(r&1n)x=x*a%m;return x}
function row(n){const b=[1n];for(let k=1;k<=n;k++)b.push(b[k-1]*BigInt(n-k+1)/BigInt(k));return b}
function F(b,r,m){return b.reduce((s,v)=>(s+pow(v,r,m))%m,0n)}
function eq(a,b){if(a!==b)throw Error("mismatch "+a+" vs "+b)}
let tower=0,anchors=0,double=0,irregularFull=0;
for(const p of [5,7,11,13,17])for(const a of [...new Set([1,2,Math.floor(p/2),p-1])]){
 const P=BigInt(p);let prev=row(a-1);
 for(let q=1;q<=(p===5?4:p===7?3:2);q++){
  const z=P**BigInt(q),w=z/P,m=P**BigInt(q+2),cur=row(Number(BigInt(a)*z-1n));
  for(const r of [0n,2n,4n,6n,10n,26n,48n,170n]){
   const raw=F(cur,r,m*z),old=F(prev,r,m*w);eq(raw%z,0n);eq(old%w,0n);
   eq(mod((1n-BigInt(a)*r*z)*raw/z,m),mod((1n-BigInt(a)*r*w)*old/w,m));tower++;
  }prev=cur;
 }
}
const pairs=[[37,32,14],[59,44,25],[67,58,13],[101,68,38],[103,24,52],[131,22,89],[149,130,65],[157,62,138],[157,110,99]];
for(const [p,e,s] of pairs){
 const P=BigInt(p),b=row(p-2),M=P**3n;
 const y=Array.from({length:p},(_,t)=>{const r=BigInt(e+(p-1)*t),v=F(b,r,M);eq(v%(P*P),0n);return v/(P*P)});
 const inv2=(P+1n)/2n,C=mod((y[2]-2n*y[1]+y[0])*inv2,P),B=mod(y[1]-y[0]-C,P);if(!C)throw Error("not quadratic");
 for(let t=0;t<p;t++){const T=BigInt(t),r=(e+(p-1)*t)%p;
  eq(y[t],mod(y[0]+B*T+C*T*T,P));eq(y[t]===0n,r===0||r===s);anchors++}
 if(p===37){
  const full=row((p-1)*p-1);
  for(let t=0;t<p;t++){const r=BigInt(e+(p-1)*t);
   const v=F(full,r,P**4n);eq(v%(P**3n),0n);
   eq(v/P**3n,mod((1n+r)*y[t],P));irregularFull++}
 }
}
for(const [p,a,e,c,d0,d1,d2] of [[7,5,2,6,4,1,1],[11,7,2,5,3,3,10],[13,9,2,12,7,1,5]]){
 const P=BigInt(p),b=row(a*p-1);
 for(let u=0;u<p;u++){
  const raw=F(b,BigInt(e+(p-1)*(c+p*u)),P**5n);
  eq(raw%(P**4n),0n);eq(raw/P**4n,BigInt((d0+d1*u+d2*u*u)%p));double++;
 }
}
console.log({tower,anchors,double,irregularFull});