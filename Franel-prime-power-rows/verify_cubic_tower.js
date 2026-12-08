"use strict";
// Node 18+. No external packages. This uses literal whole binomial rows,
// not the reflection identity, retained-index comparison or harmonic estimates.
const mod=(a,m)=>(a%m+m)%m;
function pow(x,n,m){let y=1n; for(x=mod(x,m);n;n>>=1n,x=x*x%m)if(n&1n)y=y*x%m;return y}
function inv(x,m){let a=mod(x,m),b=m,s=1n,t=0n;while(b){let q=a/b;[a,b]=[b,a%b];[s,t]=[t,s-q*t]}if(a!==1n)throw Error("nonunit");return mod(s,m)}
function chk(x,msg){if(!x)throw Error(msg)}
function row(N){let A=[],c=1n;for(let j=0;j<N;j++){A.push((j&1)?-c:c);if(j+1<N)c=c*BigInt(N-1-j)/BigInt(j+1)}return A}
function F(A,r,m){return A.reduce((y,b)=>(y+pow(b,r,m))%m,0n)}
let steps=0,largeA=0,sharp=0,channels=0,coefficients=0;
for(let p of [5,7,11,13,17])for(let a of [...new Set([1,2,3,p-1,p+1,2*p+1,p*p+2])]){
 const P=BigInt(p);let old=row(a);
 for(let q=1;q<=4&&a*p**q<=4800;q++){
  const N=a*p**q, b=row(N), m=P**BigInt(4*q+1), n=BigInt(N);
  for(let r of [0n,1n,2n,3n,4n,5n,6n,10n,16n,37n,62n,157n]){
    const delta=mod((1n-r*n)*F(b,r,m)-P*(1n-r*(n/P))*F(old,r,m),m);
    chk(delta%(m/P)===0n,"raw level mismatch");steps++;if(a>=p)largeA++;
    if(p===5&&a===1&&r===2n){chk(delta!==0n,"sharp example failed");sharp++}
  }
  old=b;
 }
}
// Direct analytic coefficient check: b^e * (b^(p-1))^t on a unit row.
// Use (1+h)^t=sum (t)_d h^d/d!; terms d>=D are all zero mod p^K
// because d-v_p(d!) >= d*(p-2)/(p-1).
function polys(A,p,e,K,D){
 const P=BigInt(p),M=P**BigInt(K), ans=Array(D+1).fill(0n);
 let sum=Array(D).fill(0n),fac=1n;
 for(const b of A){
   const h=pow(b,P-1n,M)-1n;chk(h%P===0n,"not a unit class");
   // Compute h^d/d! by stripping p first, thus no division modulo a nonunit.
   let pu=1n;
   for(let d=0;d<D;d++){
      if(d>0)pu=mod(pu*(h/P),M);
      sum[d]=mod(sum[d]+pow(b,BigInt(e),M)*pu,M);
   }
 }
 let falling=[1n],v=0;
 for(let d=0;d<D;d++){
   if(d){let t=BigInt(d);while(t%P===0n){t/=P;v++}fac=fac*t%M}
   const weight=mod(sum[d]*P**BigInt(d-v)*inv(fac,M),M);
   for(let i=0;i<falling.length;i++)ans[i]=mod(ans[i]+weight*falling[i],M);
   let next=Array(falling.length+1).fill(0n);
   for(let i=0;i<falling.length;i++){next[i]-=BigInt(d)*falling[i];next[i+1]+=falling[i]}
   falling=next.map(w=>mod(w,M));
 }
 return ans;
}
for(let p of [5,7,11])for(let a of [1,2,p-1])for(let q=1;q<=(p===5?3:2);q++){
 const P=BigInt(p),N=a*p**q,K=4*q,D=Math.ceil(K*(p-1)/(p-2)),M=P**BigInt(K);
 const f=row(N),g=row(N/p);
 for(let e=0;e<p-1;e++){
   const A=polys(f,p,e,K,D),B=polys(g,p,e,K,D),n=BigInt(N),E=BigInt(e);
   for(let i=0;i<=D;i++){
     const af=A[i]*(1n-E*n)-(i?n*(P-1n)*A[i-1]:0n);
     const bf=B[i]*(1n-E*(n/P))-(i?(n/P)*(P-1n)*B[i-1]:0n);
     chk(mod(af-P*bf,M)===0n,"analytic coefficient mismatch");coefficients++;
   }channels++;
 }
}
console.log({steps,largeA,sharp,channels,coefficients});