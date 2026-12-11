'use strict';
const assert=require('node:assert/strict');
const fact=(n)=>{let f=1n;for(let i=2;i<=n;i++)f*=BigInt(i);return f;};
const fall=(n,k)=>fact(n)/fact(n-k);
function edgePaths(n,r,len){return Array.from({length:Math.max(0,n-len*r)},(_,a)=>Array.from({length:len+1},(_,j)=>a+j*r));}
function disjointRods(n,r,ls){const sets=ls.map(l=>edgePaths(n,r,l).map(row=>row.reduce((a,i)=>a|(1<<i),0)));
 function f(i,seen){if(i===sets.length)return 1;let c=0;for(const z of sets[i])if(!(z&seen))c+=f(i+1,seen|z);return c}
 return f(0,0);}
function* permutations(a,i=0){if(i===a.length){yield a;return;}
 for(let j=i;j<a.length;j++){[a[i],a[j]]=[a[j],a[i]];yield* permutations(a,i+1);[a[i],a[j]]=[a[j],a[i]];}}
let momentChecks=0, rodChecks=0, literalPermutations=0;
for(let n=4;n<=8;n++){
 const sums=Array.from({length:n},()=>Array.from({length:n},()=>[0,0,0,0,0]));
 for(const p of permutations(Array.from({length:n},(_,i)=>i))){
  literalPermutations++;
  for(let r=1;r<n;r++){
   const plus=Array(n).fill(0),minus=Array(n).fill(0);
   for(let i=0;i<n-r;i++){const d=p[i+r]-p[i]; if(d>0)plus[d]++;else minus[-d]++;}
   for(let s=1;s<n;s++){const a=plus[s],b=minus[s],q=sums[r][s];q[0]+=a;q[1]+=b;q[2]+=a*(a-1);q[3]+=b*(b-1);q[4]+=a*b;}
  }
 }
 for(let r=1;r<n;r++)for(let s=1;s<n;s++){
  const A=BigInt(n-r),B=BigInt(n-s),C=BigInt(Math.max(0,n-2*r)),E=BigInt(Math.max(0,n-2*s));
  const separated=(A*A-A-2n*C)*(B*B-B-2n*E);
  const bothSigns=separated*fact(n-4),sameSign=bothSigns+2n*C*E*fact(n-3);
  const first=A*B*fact(n-2);
  assert.deepEqual(sums[r][s].map(BigInt),[first,first,sameSign,sameSign,bothSigns]);momentChecks+=5;
  assert.equal(BigInt(disjointRods(n,r,[1,1])), A*A-A-2n*C);
  assert.equal(BigInt(disjointRods(n,s,[2])),E);rodChecks+=2;
 }
}
let coefficientChecks=0;
for(let n=40;n<=320;n+=7)for(let r=1;r<n;r+=7)for(let s=1;s<n;s+=9){
 const a=(n-r)/n,b=(n-s)/n,c=Math.max(0,n-2*r)/n,d=Math.max(0,n-2*s)/n;
 const base=2*a*a*b*b-((a+2*c)*b*b+(b+2*d)*a*a)/2;
 const A=n-r,B=n-s,C=Math.max(0,n-2*r),D=Math.max(0,n-2*s),mu=A*B/(n*(n-1));
 const mixed=(A*A-A-2*C)*(B*B-B-2*D)/(n*(n-1)*(n-2)*(n-3));
 assert(Math.abs(mixed-mu*mu-2*base/n)*n*n<100);
 coefficientChecks++;
}
console.log(JSON.stringify({literalPermutations,momentChecks,rodChecks,coefficientChecks}));
