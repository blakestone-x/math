"use strict";
const gcd=(a,b)=>b?gcd(b,a%b):(a<0n?-a:a);
function q(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b;}const d=gcd(a,b);return [a/d,b/d];}
const add=(a,b)=>q(a[0]*b[1]+a[1]*b[0],a[1]*b[1]);
const sub=(a,b)=>add(a,[-b[0],b[1]]),mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]);
const gt=(a,b)=>a[0]*b[1]>b[0]*a[1],z=q(0);
let R=z,dirs=0;
for(let A=1n;A<=12n;A++)for(let B=1n;B<=A;B++)if(gcd(A,B)===1n){
  const D=A+B;
  const T=m=>{
    let s=z;
    for(let h=1n;h<m*D;h++)s=add(s,h<=m*B?q(h,2n*B*B*D*(m*D-h)):q(m*D-h,2n*A*A*D*h));
    return mul(s,q(1,m));
  };
  const r=sub(T(1n),T(3n));
  if(gt(z,r))throw Error("convex comparison");
  R=add(R,mul(q(A===B?1:2),r));dirs++;
}
if(!gt(R,q(111,1000)))throw Error("strong rational bound");
let low=z;
for(let k=0n;k<6n;k++)low=add(low,q(1,2n**(2n*k)*(2n*k+1n)));
if(!gt(low,q(549,500)))throw Error("log3 bound");
if(!gt(mul(q(12n*49n,22n*22n),low),q(2667,2000)))throw Error("order 3");
console.log({directions:dirs, finiteLowerBoundVerified:">111/1000", strictOrderThree:true});
