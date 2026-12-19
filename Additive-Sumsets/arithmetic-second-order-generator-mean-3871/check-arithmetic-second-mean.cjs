"use strict";
const gcd=(a,b)=>b?gcd(b,a%b):(a<0n?-a:a);
function q(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b;}const d=gcd(a,b);return [a/d,b/d];}
const add=(a,b)=>q(a[0]*b[1]+a[1]*b[0],a[1]*b[1]);
const mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]),sub=(a,b)=>add(a,[-b[0],b[1]]);
const eq=(a,b)=>a[0]===b[0]&&a[1]===b[1];
const Q0=q(0), Q1=q(1);
let pairedLevels=0,templates=0,tails=0,weights=0,finiteLines=0;
for(let A=1n;A<=18n;A++)for(let B=1n;B<=A;B++)if(gcd(A,B)===1n)for(let g=1n;g<=28n;g++){
  let tot=0n;for(let j=1n;j<=g;j++)if(gcd(j,g)===1n)tot++;
  let amt=Q0;
  for(let h=1n-B*g;h<0;h++)if(gcd(h,g)===1n){
     amt=add(amt,q(B*g+h,g*A*A*B*B));pairedLevels++;
  }
  const L=sub(mul(amt,q(1,tot)),q(1,2n*A*A));
  if(!eq(L,g===1n?q(-1,2n*A*A*B):Q0))throw Error("opposite slice");
  templates++;
}
for(const p of [2n,3n,5n,7n,11n,13n,17n,19n,23n,29n,31n])for(let a=1n;a<=12n;a++){
 const W=Array.from({length:Number(a+1n)},(_,i)=>{
    const j=BigInt(i);
    return j===0n?q(p,p+1n):j===a?q(p,(p+1n)*p**j):q(p-1n,(p+1n)*p**j);
 });
 if(!eq(W.reduce(add,Q0),Q1))throw Error("weights");
 const mean=W.reduce((z,t,j)=>add(z,mul(t,q(j))),Q0);
 if(!eq(mean,q(p*(p**a-1n),(p*p-1n)*p**a)))throw Error("mean");
 for(let j=1n;j<=a;j++){
   if(!eq(W.slice(Number(j)).reduce(add,Q0),q(p,(p+1n)*p**j)))throw Error("tail");
   tails++;
 }
 weights+=W.length;
}
// Independent exact-order primitive line parametrization across composite degrees.
const abs=a=>a<0n?-a:a;
for(let b=4n;b<=56n;b++)for(let a=1n;a<=4n;a++)for(let c=-3n;c<=3n;c++)if(c&&gcd(a,c)===1n){
  let u=0n;while((1n-a*u)%c!==0n)u++;
  const w=(1n-a*u)/c;
  for(let p=1n;p<b;p++)for(let z=p+1n;z<b;z++){
   const m=a*p+c*z,g=b/gcd(m,b),n=b/g,h=m/n;
   if(gcd(h,g)!==1n||m!==n*h)throw Error("order");
   const j=u*z-w*p;
   if(p!==n*h*u-c*j||z!==n*h*w+a*j)throw Error("unimodular");
   if((gcd(gcd(p,z),b)===1n)!==(gcd(abs(j),n)===1n))throw Error("primitivity");
   finiteLines++;
  }
}
console.log({templates,pairedLevels,weights,tails,finiteLines});
