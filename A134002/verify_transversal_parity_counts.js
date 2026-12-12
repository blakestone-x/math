"use strict";
// Node.js. Two independent integer enumerations of the transversal parity count.
const N=100000;
const squarefree=new Uint8Array(N+1);squarefree.fill(1,1);
for(let j=2;j*j<=N;j++)for(let k=j*j;k<=N;k+=j*j)squarefree[k]=0;
const all=new Uint32Array(N+1), odd=new Uint32Array(N+1);
for(let u=1;u*u<=N;u++)for(let v=u;u*v<=N;v++){
  if(u*u+2*u*v>=v*v)continue;
  const oddUV=(u%2===1 && v%2===1);
  for(let s=1;s*u*v<=N;s++)if(squarefree[s]){
    all[s*u*v]++;
    if(oddUV&&s%2===1)odd[s*u*v]++;
  }
}
let direct=0;
for(let n=1;n<=1800;n++){
  const m=n%2===0?n/2:n;
  const counts=new Set();
  // h-x=a, h+x=b. The threshold and parity are bottom-up, not factorization
  // through squarefree parts. Test positivity only after constructing x.
  for(let a=1;a<=n;a++)if(n*n%a===0){
    const b=n*n/a;
    if(b>a && (a+b)%2===0){
      const x=(b-a)/2;
      if(x>n){const h=(a+b)/2;if(h*h!==x*x+n*n)throw new Error('triangle mismatch '+n);counts.add(x-n);}
    }
  }
  if(counts.size!==all[m])throw new Error("factorization mismatch "+n);
  if(n%2===1 && counts.size!==odd[n])throw new Error("odd subset mismatch "+n);
  direct+=counts.size;
}
const a=all.reduce((x,y)=>x+y,0), b=odd.reduce((x,y)=>x+y,0);
const total=all.slice(0,N/2+1).reduce((x,y)=>x+y,0)+b;
console.log("PASS: 1800 fixed indices; "+direct+" triangles matched.");
console.log("At X=100000: unrestricted divisor-cut sum "+a+", odd-only sum "+b+", original sum "+total+".");
