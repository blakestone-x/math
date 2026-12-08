"use strict";
const base=[30,43,9,22,35,14,1,27,40,6,19,32,11,24,37,16,3,29,42,8,21,34,13,26,39,5,18,31,44,10,23,36,2,15,28,41,7,20,33,12,25,38,4,17];
const row28=[9,22,14,1,27,6,19,11,24,16,3,8,21,13,26,5,18,10,23,2,15,28,7,20,12,25,4,17];
function canonical(p){const j=p.indexOf(Math.min(...p));return p.slice(j).concat(p.slice(0,j)).join(",");}
function family(n){return base.flatMap(v=>v>n?[]:v<32?[v]:Array.from({length:1+Math.floor((n-v)/13)},(_,i)=>v+13*i));}
function clear(q,b){
 const n=q.length;
 return canonical(q.filter(v=>v<=n-2&&v!==b))===canonical(q.filter(v=>v>2&&v!==b+2).map(v=>v-2));
}
function breadth(q){let z=Infinity;for(let j=0;j<q.length;j++)for(let i=0;i<j;i++)z=Math.min(z,Math.abs(q[i]-q[j])+Math.min(j-i,q.length-j+i));return z;}
if(canonical(family(28))!==canonical(row28))throw Error("wrong verified prefix");
const tails=base.filter(v=>v>=32);
if(tails.some((v,j)=>(13+tails[(j+1)%13]-v)%13!==5))throw Error("wrong block adjacency");
for(let n=28;n<=83;n++)if(family(n).length!==n||breadth(family(n))<6||!clear(family(n),3)||!clear(family(n),16))throw Error("failed finite certificate "+n);

for(const b of [3,16]){
 const p=family(16).filter(v=>v!==b),lo=Math.min(...p),hi=Math.max(...p);
 const canonicalRank=w=>{const a=w.slice().sort((x,y)=>x-y);
   return canonical(w.map(x=>a.indexOf(x)+1));};
 if(canonicalRank(p.filter(v=>v!==lo))===canonicalRank(p.filter(v=>v!==hi)))
  throw Error("reduced prefix unexpectedly Sós");
}
console.log("verified prefix, 13 residue blocks, two shift collisions and breadth through 83");

