"use strict";
const assert = require("node:assert/strict");

function choose(n,k) {
  if (k < 0 || k > n) return 0;
  let b=1;
  for(let i=1;i<=k;i++) b=(b*(n+1-i))/i;
  return b;
}
function count(a) {
  const n=a.length, ranks=Array.from({length:n+1},()=>Array(n+1).fill(0));
  const pop=x=>{let k=0; for(;x;x&=x-1)k++; return k;};
  for(let s=0;s<(1<<n);s++) {
    let ends=0, ok=true;
    for(let i=0;i<n;i++)if(s>>i&1) {
      const d=pop(s&a[i]); if(d>1){ok=false;break;} ends+=d;
    }
    if(ok)ranks[pop(s)][ends/2]++;
  }
  for(let k=0;k<=n;k++){
    const c=ranks[k], d=c.reduce((x,y)=>x+y,0);
    const j1=c.reduce((x,y,j)=>x+j*y,0),j2=c.reduce((x,y,j)=>x+j*j*y,0);
    for(let j=1;j<=k/2;j++)
      assert(2*j*(n-4*k+2*j+2)*c[j]<=3*(k-2*j+2)*(k-2*j+1)*c[j-1]);
    assert(2*(n+2*k-1)*j1-8*j2<=3*k*(k-1)*d);
    if(k<n){
      const dp=ranks[k+1].reduce((x,y)=>x+y,0);
      assert(2*(k+1)*dp>=(2*n-5*k)*d-2*j1);
    }
    if(k<=Math.floor(n/5)+1)
      assert(d>=choose(n-k-1,k));
  }
}
function add(a,i,j){a[i]|=1<<j;a[j]|=1<<i;}
let graphs=0;
for(const n of [4,6]) {
  const E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);
  for(let m=0;m<(1<<E.length);m++){
    const a=Array(n).fill(0),d=Array(n).fill(0);
    for(let e=0;e<E.length;e++)if(m>>e&1){
      const [i,j]=E[e];d[i]++;d[j]++;add(a,i,j);
    }
    if(d.every(x=>x===3)){count(a);graphs++;}
  }
}
let state=704451;const ran=m=>((state=(Math.imul(1664525,state)+1013904223)>>>0)%m);
for(const n of [8,10,12,14,16]){
  for(let i=0;i<40;i++){
    const a=Array(n).fill(0), unused=Array.from({length:n},(_,i)=>i);
    for(let j=0;j<n;j++)add(a,j,(j+1)%n);
    let good=true;
    while(unused.length){
      const u=unused.pop(), choices=unused.filter(v=>!(a[u]>>v&1));
      if(choices.length===0){good=false;break;}
      const v=choices[ran(choices.length)]; unused.splice(unused.indexOf(v),1);add(a,u,v);
    }
    if(!good){i--;continue;}
    count(a);graphs++;
  }
}
console.log("PASS",graphs,"cubic graphs (exact rank enumeration)");

let laws=0;
for(let n=5;n<=500;n++) for(let k=1;k<=Math.floor(n/5);k++){
  const N=BigInt(n), K=BigInt(k), l=Math.floor(k/2);
  let prod=1n;
  // Use a common denominator equal to the product of all recurrence denominators.
  for(let j=1;j<=l;j++)prod*=BigInt(2*j*(n-4*k+2*j+2));
  let w=prod, t=prod, m=0n, s=0n;
  for(let j=1;j<=l;j++){
    const J=BigInt(j), num=3n*(K-2n*J+2n)*(K-2n*J+1n);
    const den=2n*J*(N-4n*K+2n*J+2n);
    assert(w*num%den===0n); w=w*num/den;
    t+=w; m+=J*w; s+=J*J*w;
  }
  assert(2n*(N+2n*K-1n)*m-8n*s===3n*K*(K-1n)*t);
  assert(s*t-m*m<=m*t);
  assert(2n*(N-K)*m<=K*(N-3n*K)*t);
  laws++;
}
console.log("PASS",laws,"exact reference weight laws");
