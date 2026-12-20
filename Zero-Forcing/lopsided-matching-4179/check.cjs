"use strict";
const a=require("node:assert/strict");
const ds=[11,19,27,36];
ds.forEach((D,i)=>{let d=BigInt(D);
 a(2n**BigInt(i+6)*23n**d>25n**(d+1n));
 a(2n**BigInt(i+6)*23n**(d+1n)<25n**(d+2n));
});
a(7n*23n**5n>4n*25n**5n&&4*266>7*149);
const e="01 02 0a 0c 08 13 1d 19 1c 23 24 26 2b 35 37 38 45 46 4c 4a 57 59 5b 67 68 6a 79 7b 89 8d 9c ab ad bd cd".split(" ").map(s=>[...s].map(x=>parseInt(x,16)));
const adj=Array.from({length:14},()=>new Set());
for(const [u,v] of e){adj[u].add(v);adj[v].add(u);}
a(adj.every(xs=>xs.size===5));
const mate=i=>i^1;
const pats=[];
for(let i=0;i<14;i++){
 const x=[...adj[i]].filter(j=>j!==mate(i));
 if(!x.some(j=>x.includes(mate(j))))pats.push([i,...x]);
}
const dep=pats.map(x=>pats.filter(y=>x.some(i=>y.includes(mate(i)))).length);
a.equal(dep.join(","),"8,10,10,8,8,7,8,9,8,8,10");
let score=0, max=[];
for(let B=0;B<(1<<14);B++){
 const c=e.filter(([u,v])=>((B>>u)^(B>>v))&1).length;
 if(c>score){score=c;max=[];}if(c===score)max.push(B);
}
a.equal(score,31);a.equal(max.length,2);
for(const M of max){
 const B=Array.from({length:14},(_,i)=>i).filter(i=>M>>i&1),inside=new Set(B);
 const edge=e.filter(([u,v])=>inside.has(u)&&inside.has(v)&&[u,v].every(x=>[...adj[x]].filter(j=>inside.has(j)).length===1));
 let b3=0,b5=0;
 for(let i=0;i<14;i++)if(!inside.has(i)){
  const cross=[...adj[i]].filter(j=>inside.has(j)).length;
  const count=edge.filter(([u,v])=>adj[i].has(u)&&adj[i].has(v)).length;
  if(cross===3&&count)b3++;if(count===2)b5++;
 }
 a.equal(b3,0);a.equal(b5,1);
}
console.log({thresholds:ds,cuts:1<<14,badPatterns:pats.length,maxOppositeConflict:Math.max(...dep)});
