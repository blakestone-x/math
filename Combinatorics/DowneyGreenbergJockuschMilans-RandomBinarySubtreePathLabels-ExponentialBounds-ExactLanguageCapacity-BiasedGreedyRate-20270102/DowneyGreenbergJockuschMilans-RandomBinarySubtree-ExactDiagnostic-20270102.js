// Exact rational certificate and finite model checks. Node >= 16, no dependencies.
"use strict";
const assert = require("node:assert/strict");
const T=[[46,0,95,636577],[47,0,96,645810],[73,46,86,926288],[75,47,88,943634],[76,47,90,954564],[77,47,91,964267],[79,47,94,985467],[80,47,96,1000000],[82,73,73,1016030],[85,75,77,1046373],[86,76,77,1052367],[87,76,79,1063994],[88,75,82,1074762],[90,75,86,1094691],[91,77,87,1112383],[94,85,86,1151037],[95,86,87,1160701],[96,86,90,1177537]];
const W=new Map(T.map(([i,j,k,w])=>[i,BigInt(w)]));W.set(0,0n);
let minP=null,minW=null;
for(const [i,j,k,w] of T){
  assert(W.has(j)&&W.has(k));
  const z=BigInt(j+k);
  const p=600n*z*z-2n*z*z*z-80000n*BigInt(i);
  const c=182335n*BigInt(w)-100000n*(W.get(j)+W.get(k));
  assert(p>=0n&&c>=0n);
  minP=minP===null||p<minP?p:minP;
  minW=minW===null||c<minW?c:minW;
}
assert(2n*W.get(46)>W.get(80));
let sizes=new Map([...W.keys()].map(i=>[i,i?1n:0n]));let A=1n,B=1n;
for(let n=0;n<=100;n++){
  for(const i of W.keys())assert(sizes.get(i)*W.get(46)*B<=W.get(i)*A);
  const next=new Map([[0,0n]]);
  for(const [i,j,k] of T)next.set(i,sizes.get(j)+sizes.get(k));
  sizes=next; A*=182335n; B*=100000n;
}
function G(x,D){return 6n*D*x*x-2n*x*x*x;}
function pop(x){let s=0;while(x){s+=x&1;x>>>=1;}return s;}
let p=[0n,1n], h=[0n,1n], den=1n, checked=0;
for(let n=1;n<=4;n++){
  const half=2**(n-1),count=2**(2*half),mask=2**half-1;
  const next=[]; const H=Array(2*half+1).fill(0n);
  for(let a=0;a<h.length;a++)for(let b=0;b<h.length;b++){
    const z=G(h[a]+h[b],den);if(z>H[a+b])H[a+b]=z;
  }
  const actual=Array(H.length).fill(0n);
  for(let s=0;s<count;s++){
    const z=G(p[s&mask]+p[s>>>half],den);next[s]=z;
    const j=pop(s);if(z>actual[j])actual[j]=z;checked++;
    assert(z<=H[j]);
  }
  assert.deepEqual(H,actual); den=8n*den**3n; p=next; h=H;
  assert.equal(p[0],0n);assert.equal(p[p.length-1],den);
  for(let j=0;j<p.length;j++)assert.equal(p[j]+p[p.length-1-j],den);
}
// Independently enumerate all 2^12 depth-two assignments and all 3^3 binary subtrees.
let sums=0n,greedy=0n;
const subsets=[[0,1],[0,2],[1,2]];
for(let labels=0;labels<4096;labels++){
  const bit=(u,j)=>(labels>>(3*u+j))&1;
  const best=(u)=>[0,1,2].sort((i,j)=>bit(u,i)-bit(u,j)||i-j).slice(0,2);
  let min=4,gset=new Set;
  for(const i of best(0))for(const j of best(i+1))gset.add(2*bit(0,i)+bit(i+1,j));
  greedy+=BigInt(gset.size);
  for(const [i,j] of subsets)for(const a of subsets)for(const b of subsets){
    const z=new Set;
    for(const k of a)z.add(2*bit(0,i)+bit(i+1,k));
    for(const k of b)z.add(2*bit(0,j)+bit(j+1,k));
    min=Math.min(min,z.size);
  }
  sums+=BigInt(min);
}
assert(greedy>=sums);
console.log("PASS",JSON.stringify({states:T.length,minProbabilitySlack:String(minP),minWeightSlack:String(minW),languageDepths:101,exactLanguageMasks:checked,randomAssignments:4096,adaptiveCountSum:String(sums),greedyCountSum:String(greedy)}));
