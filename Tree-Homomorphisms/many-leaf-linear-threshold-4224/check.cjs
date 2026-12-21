'use strict';
const assert=require('node:assert/strict');
let total=0,boundary=0;
for(let m=3n;m<=59n;m+=2n)for(let l=m+1n;l<=m+35n;l++){
 const p=l-2n;
 for(let b=1n;b<=p;b++){
  const s=p+2n*b,lo=(s*m+p-1n)/p;
  for(let e=lo;e<lo+10n;e++){
   if(e<l+b-1n)continue;
   const h=l*(e*p-s*m), f=2n*e*(m-1n)*p-l*m*(p+s);
   let t=1n,w=1n;
   if(e*p===s*m){t=0n;boundary++}
   else if(f>h){t=h;w=f}
   assert(0n<=t&&t<=w);
   const r=(p+s)*t-s*w, denom=p*w;
   assert(l*(e*denom+r*m)>=2n*t*e*(m-1n)*p);
   assert(p*(e*denom-r*m)>=2n*(w-t)*e*(m-1n)*p);
   total++;
  }
 }
}
console.log({total,boundary});