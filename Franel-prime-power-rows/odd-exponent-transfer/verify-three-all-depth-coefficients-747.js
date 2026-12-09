"use strict";
// Direct coefficientwise comparison: p-adic logs of the literal signed binomial
// units, not values of the candidate polynomial on F_3 (which miss z^4-z^2).
function assert(c,s){if(!c)throw Error(s);}
function mod(x,m){return (x%m+m)%m;}
function pow(x,k,m){let y=1n;x=mod(x,m);while(k){if(k&1n)y=y*x%m;x=x*x%m;k>>=1n;}return y;}
function inv(x,m){let a=mod(x,m),b=m,s=1n,t=0n;while(b){let d=a/b;[a,b]=[b,a-d*b];[s,t]=[t,s-d*t];}assert(a===1n,"nonunit");return mod(s,m);}
function row(n){let t=[1n];for(let j=1;j<=n;j++)t.push(t[j-1]*BigInt(n+1-j)/BigInt(j));return t;}
function log3(u,M,t){
 const y=u-1n;assert(y%3n===0n,"principal");let s=0n,yp=1n;
 for(let j=1;j<=2*t+4;j++){
  let d=BigInt(j),v=1n;while(d%3n===0n){d/=3n;v*=3n;}
  yp*=y;assert(yp%v===0n,"log denominator");s+=BigInt(j%2?1:-1)*mod(yp/v,M)*inv(d,M);
 }
 return mod(s,M);
}

for(let q=2;q<=7;q++){
const P=3**q,U=P/3,H=3n**BigInt(3*q-1),K=9n*H,t=3*q+8,M=3n**BigInt(t),R=pow(2n,BigInt(P-U),M);
const calc=(N,f)=>row(N-1).map((v,i)=>log3(mod(v*f*BigInt(i%2?-1:1),M),M,t));
const x=calc(P,1n),y=calc(U,R); let fac=1n,res=[];
for(let j=1;j<=9;j++){fac*=BigInt(j);let d=1n,u=fac;while(u%3n===0n){u/=3n;d*=3n}
const sum=a=>a.reduce((s,v,i)=>s+BigInt(i%2?-1:1)*pow(v,BigInt(j),M),0n);
const raw=sum(x)-sum(y); assert(raw%d===0n,'factorial valuation');
const normalized=mod(raw/d*inv(u,K),K); assert(normalized%H===0n,'transfer precision');
res.push(Number(normalized/H));}
const want=q===2?[1,6,6,8,6,0,0,0,0]:[1,0,6,5,6,0,0,0,0];
assert(res.every((a,j)=>a===want[j]),"polynomial mismatch "+q);
console.log("q="+q+" normalized terms z^1 through z^9: "+res.join(","));
}