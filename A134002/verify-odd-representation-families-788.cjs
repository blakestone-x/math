"use strict";
const assert=require("node:assert/strict");
function square(n){if(n<0||!Number.isSafeInteger(n))return false;const s=Math.floor(Math.sqrt(n));return s*s===n||(s+1)*(s+1)===n;}
function orbitCount(k){let d=1,h=k;for(let p=2;p*p<=h;p++)if(h%p===0){let e=0;while(h%p===0){e++;h/=p;}if(p%8===1||p%8===7)d*=2*e+1;}if(h>1&&(h%8===1||h%8===7))d*=3;return d;}
function seeds(k){const list=[];for(let x=k%2||2;x*x<=8*k*k;x+=2){const z=x*x+k*k;if(z%2||!square(z/2))continue;const y=Math.round(Math.sqrt(z/2));if(y%2===k%2){assert(3*x-4*y<=0);list.push([x,y]);}}return list;}
let total=0, peak=0,matches=0, kPeak=[];
for(let k=1;k<=1000;k++){
 const S=seeds(k);assert.equal(S.length,orbitCount(k));total+=S.length;
 if(S.length>peak){peak=S.length;kPeak=[];}if(S.length===peak)kPeak.push(k);
 if(k>100)continue;
 const B=new Set(),limit=2000;
 for(let [x,y] of S)while(x<=2*limit+k){if(x>k){const n=(x-k)/2,a=(y-k)/2;assert(n>0&&a>0&&Number.isInteger(a)&&n*(n+k)===2*a*(a+k));assert(!B.has(n));B.add(n);}
  [x,y]=[3*x+4*y,2*x+3*y];
 }
 for(let n=1;n<=limit;n++){assert.equal(B.has(n),square(n*n+(n+k)*(n+k)));matches++;}
}
console.log(JSON.stringify({total,peak,kPeak,matches,exampleSeeds:seeds(7)}));
