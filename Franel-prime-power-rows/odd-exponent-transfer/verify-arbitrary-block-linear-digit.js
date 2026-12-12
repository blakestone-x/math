"use strict";
// Literal exact binomial rows; no harmonic congruence in this check.
function pow(a,b,m){let x=1n;for(;b;b>>=1n,a=a*a%m)if(b&1n)x=x*a%m;return x;}
function inv(a,m){let x=1n,y=0n,n=m;a=(a%m+m)%m;while(n){let q=a/n;[a,n]=[n,a-q*n];[x,y]=[y,x-q*y];}if(a!==1n)throw Error("nonunit");return (x%m+m)%m;}
function comb(n,j){let a=1n;for(let i=1;i<=j;i++)a=a*BigInt(n-i+1)/BigInt(i);return a;}
function bernoulli(p){
 const B=[1n], m=Number(p);
 for(let n=1;n<=m-3;n++){
  let x=0n;for(let j=0;j<n;j++)x=(x+comb(n+1,j)*B[j])%p;
  B.push((-x*inv(BigInt(n+1),p)%p+p)%p);
 }
 return B[m-3];
}
function unit(a,p){while(a%p===0n)a/=p;return a;}
function rowProducts(a,L,p,m){
 let b=1n, ans=1n, ret=[], n=a*L-1;
 for(let i=0;i<=n;i++){
  const t=i%L, u=unit(b,p)%m;
  ans=ans*(t%2===0?u:inv(u,m))%m;
  if(t===L-1){ret.push(ans);ans=1n;}
  if(i<n)b=b*BigInt(n-i)/BigInt(i+1);
 }
 return ret;
}
let N=0,sharp=0;
for(const [p0,qmax,amax] of [[5,3,9],[7,3,10],[11,2,14],[13,2,16],[17,1,20]]){
 const p=BigInt(p0),C=bernoulli(p)*inv(12n,p)%p;
 for(let q=1;q<=qmax;q++){
  const P=p**BigInt(q),U=P/p,m=p*P**3n;
  for(let a=1;a<=amax;a++)if(a%p0!==0){
   const A=BigInt(a),ch=rowProducts(a,Number(P),p,m),old=rowProducts(a,Number(U),p,m);
   const R=pow(2n,A*(P-U),m);
   for(let b=0;b<a;b++){
    const B=BigInt(b);
    const raw=ch[b]*inv(old[b]*R,m)%m;
    const got=(pow(raw,p-1n,m)-1n)*inv(p-1n,m)%m;
    const e=C*A*(A*A+7n*((1n-A)*inv(2n,p)+B*(B+1n-A)));
    if((got-e*P**3n)%m!==0n)throw Error([p0,q,a,b]);
    N++;if(p0===7&&got%m!==0n)sharp++;
   }
  }
 }
}
console.log("PASS: "+N+" exact block first-derivative checks; "+sharp+" sharp p=7 blocks.");
