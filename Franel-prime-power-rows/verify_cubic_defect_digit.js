"use strict";
// Node 18+. No external packages. This uses literal whole binomial rows,
// not the reflection identity, retained-index comparison or harmonic estimates.
const mod=(a,m)=>(a%m+m)%m;
function pow(x,n,m){let y=1n; for(x=mod(x,m);n;n>>=1n,x=x*x%m)if(n&1n)y=y*x%m;return y}
function inv(x,m){let a=mod(x,m),b=m,s=1n,t=0n;while(b){let q=a/b;[a,b]=[b,a%b];[s,t]=[t,s-q*t]}if(a!==1n)throw Error("nonunit");return mod(s,m)}
function chk(x,msg){if(!x)throw Error(msg)}
function row(N){let A=[],c=1n;for(let j=0;j<N;j++){A.push((j&1)?-c:c);if(j+1<N)c=c*BigInt(N-1-j)/BigInt(j+1)}return A}
function F(A,r,m){return A.reduce((y,b)=>(y+pow(b,r,m))%m,0n)}

let cases=0;
for(const p0 of [5,7,11,13]){
 const p=BigInt(p0);let H=0n;
 for(let k=1n;k<p;k++)H=mod(H+inv(k*k,p*p),p*p);
 chk(H%p===0n,"bad harmonic sum");
 const eta=H/p;
 for(let a0=1;a0<=3*p0+1;a0++)if(a0%p0){
  const a=BigInt(a0),base=row(a0),layers=[];
  for(let q=1;q<=3;q++){const N=a0*p0**q;if(N>1400)break;layers.push([q,N,row(N),row(N/p0)])}
  for(let r=0n;r<=40n;r++){
   const c=mod(-r*(r*r-1n)*inv(12n,p),p);
   let predicted=0n;
   for(let j=0;j<a0;j++){
    const A=pow(base[j],r,p),x=mod((2n*BigInt(j)-a+1n)*inv(2n,p),p);
    const w=r*(3n-r*a)*x*x*inv(2n,p)+r*(1n-a*a)*(1n-r*a)*inv(8n,p)
             +c*a*a*(1n-3n*r*a*inv(2n,p));
    predicted=mod(predicted+eta*A*w,p);
   }
   for(const [q,N,cur,prev] of layers){
    const n=BigInt(N),z=p**BigInt(q),m=p*z**4n;
    const delta=mod((1n-r*n)*F(cur,r,m)-p*(1n-r*n/p)*F(prev,r,m),m);
    chk(delta%(z**4n)===0n,"divisibility failure");
    chk(delta/z**4n===mod(a*predicted,p),"leading digit failure");
    cases++;
   }
  }
 }
}
console.log({integerLeadingDigits:cases});
