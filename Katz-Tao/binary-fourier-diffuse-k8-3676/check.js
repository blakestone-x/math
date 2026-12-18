"use strict";
// Exact combinatorial checks for the K8 Fourier and dense anticipation examples.
const n=8, pairs=[];
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);
const bit=i=>1n<<BigInt(i);
const rows=[{a:0n,w:7}];
for(let i=0;i<n;i++)rows.push({a:bit(i),w:7});
for(const [i,j] of pairs)rows.push({a:bit(i)|bit(j),w:6});
for(let e=0;e<pairs.length;e++){
 const [i,j]=pairs[e],d=bit(n+e);
 for(const q of [0n,bit(i),bit(j),bit(i)|bit(j)])rows.push({a:d|q,w:7});
}
const fail=m=>{throw Error(m)};
if(rows.length!==149)fail("labels");
if(rows.reduce((s,r)=>s+r.w,0)!==145*7)fail("weight");
if(new Set(rows.map(r=>r.a)).size!==149)fail("distinct characters");
const h=pairs.reduce((x,_,e)=>x|bit(n+e),0n);
for(const r of rows)for(const s of rows)
 if((r.a^s.a)===h)fail("collision modulo dense parity");
for(let e=0;e<pairs.length;e++)if((h&bit(n+e))===0n)fail("nonessential channel");
const pop=x=>{let k=0;while(x){x&=x-1n;k++}return k};
const maxDiff=Math.max(...rows.flatMap(r=>rows.map(s=>pop(r.a^s.a))));
console.log(JSON.stringify({labels:149,weight:145,maxDifferenceSupport:maxDiff,paritySupport:pop(h),all28Essential:true}));
