"use strict";
// Node 18+. No external packages. This uses literal whole binomial rows,
// not the reflection identity, retained-index comparison or harmonic estimates.
const mod=(a,m)=>(a%m+m)%m;
function pow(x,n,m){let y=1n; for(x=mod(x,m);n;n>>=1n,x=x*x%m)if(n&1n)y=y*x%m;return y}
function inv(x,m){let a=mod(x,m),b=m,s=1n,t=0n;while(b){let q=a/b;[a,b]=[b,a%b];[s,t]=[t,s-q*t]}if(a!==1n)throw Error("nonunit");return mod(s,m)}
function chk(x,msg){if(!x)throw Error(msg)}
function row(N){let A=[],c=1n;for(let j=0;j<N;j++){A.push((j&1)?-c:c);if(j+1<N)c=c*BigInt(N-1-j)/BigInt(j+1)}return A}
function F(A,r,m){return A.reduce((y,b)=>(y+pow(b,r,m))%m,0n)}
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

let channels=0, coefficients=0, mismatchWithoutException=0;
for(let p0 of [5,7,11])for(let a0 of [1,2,p0-1])for(let q=1;q<=(p0===5?3:2);q++){
 const p=BigInt(p0),a=BigInt(a0),K=4*q+1,D=Math.ceil(K*(p0-1)/(p0-2)),M=p**BigInt(K),Z=p**BigInt(q),N=a0*p0**q,n=BigInt(N);
 const cur=row(N),prev=row(N/p0),base=row(a0);
 let eta=0n;for(let k=1n;k<p;k++)eta=mod(eta+inv(k*k,p*p),p*p);eta/=p;
 const cn=x=>[mod(x,p)], add=(x,y)=>Array.from({length:Math.max(x.length,y.length)},(_,i)=>mod((x[i]||0n)+(y[i]||0n),p));
 const mul=(x,y)=>{let o=Array(x.length+y.length-1).fill(0n);x.forEach((v,i)=>y.forEach((w,j)=>o[i+j]=mod(o[i+j]+v*w,p)));return o};
 const scale=(x,y)=>mul(x,cn(y)), sub=(x,y)=>add(x,scale(y,-1n));
 for(let e0=0;e0<p0-1;e0++){
  const e=BigInt(e0),r=[e,p-1n],rc=scale(mul(r,sub(mul(r,r),cn(1n))),-inv(12n,p));
  const C=polys(cur,p0,e0,K,D),B=polys(prev,p0,e0,K,D);
  let pred=[],mass=0n;
  for(let j=0;j<a0;j++){
   const A=pow(base[j],e,p),x=mod((2n*BigInt(j)-a+1n)*inv(2n,p),p);
   const c1=scale(mul(r,sub(cn(3n),scale(r,a))),x*x*inv(2n,p));
   const c2=scale(mul(r,sub(cn(1n),scale(r,a))),(1n-a*a)*inv(8n,p));
   const c3=scale(mul(rc,sub(cn(1n),scale(r,3n*a*inv(2n,p)))),a*a);
   pred=add(pred,scale(add(add(c1,c2),c3),eta*A));mass+=A;
  }
  let pred0=pred;
  if(p0===5&&q===1)pred=add(pred,scale(sub(mul(mul(r,r),mul(mul(r,r),r)),r),a**4n*mass));
  for(let i=0;i<=D;i++){
   const X=C[i]*(1n-e*n)-(i?n*(p-1n)*C[i-1]:0n);
   const Y=B[i]*(1n-e*(n/p))-(i?(n/p)*(p-1n)*B[i-1]:0n);
   const raw=mod(X-p*Y,M);chk(raw%(Z**4n)===0n,"nondivisible");
   if(raw/Z**4n!==mod(a*(pred0[i]||0n),p))mismatchWithoutException++;
   chk(raw/Z**4n===mod(a*(pred[i]||0n),p),"analytic formula failed: "+[p,a,q,e,i]);coefficients++;
  }channels++;
 }
}
chk(mismatchWithoutException>0,"exception not tested");
console.log({analyticChannels:channels,analyticDigits:coefficients,affectedCoefficients:mismatchWithoutException});
