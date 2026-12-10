"use strict";
const assert=require("node:assert/strict");
const gcd=(a,b)=>b?gcd(b,a%b):a;
const square=n=>{const s=Math.floor(Math.sqrt(n));return s*s===n||(s+1)*(s+1)===n;};
function pell(N){
 const a0=Math.floor(Math.sqrt(N)), BN=BigInt(N);
 let m=0,d=1,a=a0, p0=0n,p1=1n,q0=1n,q1=0n;
 for(let steps=1;steps<=100000;steps++){
  const p=BigInt(a)*p1+p0,q=BigInt(a)*q1+q0;
  if(p*p-BN*q*q===1n)return [p,q];
  [p0,p1]=[p1,p];[q0,q1]=[q1,q];
  m=d*a-m;d=(N-m*m)/d;a=Math.floor((a0+m)/d);
 }
 throw Error("Pell iteration limit");
}
function diagonal(k,n){
 let lo=1,hi=n;
 while(lo<=hi){
  const a=(lo+hi)>>1,d=2*a*(a+k)-n*(n+k);
  if(!d)return true;
  if(d<0)lo=a+1;else hi=a-1;
 }
 return false;
}
let finite=0, count=0, maxDigits=0, early7=[], divisorChecks=0, firstMulti=null;
for(let n=1;n<=150;n++){
 const M=n%2?n:n/2, divisor=[], direct=[];
 for(let u=1;u<=M;u++)if(M*M%u===0&&M*M-u*u>2*M*u){
  const A=(M*M/u-u)/(n%2?2:1);divisor.push(A-n);
 }
 for(let k=1;k<=n*n;k++){if(square(n*n+(n+k)*(n+k)))direct.push(k);divisorChecks++;}
 assert.deepEqual(divisor.sort((a,b)=>a-b),direct);
 if(!firstMulti&&direct.length>1)firstMulti=[n,direct];
}
assert.deepEqual(firstMulti,[9,[3,31]]);
for(let n=1;n<=450;n++)for(let k=1;k<=300;k++){
 assert.equal(diagonal(k,n),square(n*n+(n+k)*(n+k)));finite++;
}
for(let d=1;d<=10000;d++){
 const allowed=Array.from({length:d-1},(_,i)=>i+1).filter(t=>2*t*t>d*d&&(d-t)%2===0);
 if(d<=6){assert.equal(allowed.length,0);continue;}
 if(d===10){assert.deepEqual(allowed,[8]);continue;}
 const t=!square(d-1)?d-2:d===17?13:d-6;
 assert(allowed.includes(t));
 const g=gcd(d,t),D=BigInt(d/g),T=BigInt(t/g),N=D*D-T*T,G=BigInt(g);
 assert(!square(Number(N)));
 let [x,z]=pell(Number(N));
 const dbl=()=>{[x,z]=[x*x+N*z*z,2n*x*z];};
 dbl();
 let n,k,y,A;
 for(let rounds=0;rounds<20;rounds++){
  const j=G*x;
  assert.equal((T*j-BigInt(d))%2n,0n);assert.equal((D*j-BigInt(t))%2n,0n);
  A=(T*j-BigInt(d))/2n;y=(D*j-BigInt(t))/2n;n=G*N*z/2n;k=A-n;
  if(k>0n)break;
  dbl();
 }
 assert(k>0n&&n>0n&&y>0n);
 assert.equal(n*n+A*A,y*y);
 assert.equal(n*n+(A+BigInt(d))**2n,(y+BigInt(t))**2n);
 maxDigits=Math.max(maxDigits,n.toString().length);count++;
}
for(let j=2;j<=485;j++){
 const s=6*(j*j-1);if(!square(s))continue;
 const n=Math.round(Math.sqrt(s)),k=(5*j-7)/2-n;
 early7.push([j,n,k]);
}
assert.deepEqual(early7,[[5,12,-3],[49,120,-1],[485,1188,21]]);
console.log(JSON.stringify({diagonalChecks:finite,constructedGaps:count,maxWitnessDigits:maxDigits,early7,divisorChecks,firstMulti}));
