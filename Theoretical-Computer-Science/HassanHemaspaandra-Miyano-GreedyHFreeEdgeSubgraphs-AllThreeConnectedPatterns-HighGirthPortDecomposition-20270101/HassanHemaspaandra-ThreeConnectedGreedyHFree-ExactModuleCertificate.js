// Exact finite diagnostics for high-girth H-module construction.
"use strict";
const assert=(b,m)=>{if(!b)throw Error(m)};
const key=(a,b)=>a<b?a+","+b:b+","+a;
let seed=0x16abf09;function rng(){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)/4294967296}
const patterns=[
 {name:"K4",h:4,ports:[[0,1],[2,3]],E:[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]]},
 {name:"K3,3",h:6,ports:[[0,3],[1,4]],E:Array.from({length:3},(_,a)=>Array.from({length:3},(_,b)=>[a,b+3])).flat(),color:[0,0,0,1,1,1]}
];
function construct(B,H){const signal=Array.from({length:B.n},(_,v)=>[2*v,2*v+1]),col=Array.from({length:2*B.n},(_,i)=>i%2),modules=[],F=[];let N=2*B.n;
 for(const[u,v]of B.E){const x=Array(H.h).fill(-1);[x[H.ports[0][0]],x[H.ports[0][1]]]=signal[u];[x[H.ports[1][0]],x[H.ports[1][1]]]=signal[v];for(let i=0;i<x.length;i++)if(x[i]<0){x[i]=N++;col[x[i]]=H.color?.[i]??0}
 const es=H.E.map(([a,b])=>key(x[a],x[b]));const omit=new Set([key(...signal[u]),key(...signal[v])]);F.push(...es.filter(e=>!omit.has(e)));modules.push(es.sort().join(";"))}
 const all=[...F,...signal.map(e=>key(...e))],neighbors=Array.from({length:N},()=>new Set());assert(new Set(all).size===all.length,"simple");
 for(const s of all){const[a,b]=s.split(",").map(Number);neighbors[a].add(b);neighbors[b].add(a);if(H.color)assert(col[a]!==col[b],"bipartite")}
 assert(neighbors.every(s=>s.size<=7),"degree bound");
 // Independent enumerate actual K4 or K3,3 copies of the full graph.
 const copies=[];
 if(H.name==="K4"){
  for(let a=0;a<N;a++)for(const b of neighbors[a])if(b>a)for(const c of neighbors[a])if(c>b&&neighbors[b].has(c))for(const d of neighbors[a])if(d>c&&neighbors[b].has(d)&&neighbors[c].has(d)){
    const v=[a,b,c,d];copies.push(H.E.map(([i,j])=>key(v[i],v[j])).sort().join(";"))}
 }else{
  const v=Array.from({length:N},(_,i)=>i).filter(i=>col[i]===0);
  for(let i=0;i<v.length;i++)for(let j=i+1;j<v.length;j++)for(let k=j+1;k<v.length;k++){
   const p=[v[i],v[j],v[k]],z=[...neighbors[p[0]]].filter(q=>neighbors[p[1]].has(q)&&neighbors[p[2]].has(q));
   for(let a=0;a<z.length;a++)for(let b=a+1;b<z.length;b++)for(let c=b+1;c<z.length;c++){
    const q=[...p,z[a],z[b],z[c]];copies.push(H.E.map(([i,j])=>key(q[i],q[j])).sort().join(";"))}
  }
 }
 assert(copies.sort().join("|")===modules.sort().join("|"),"rogue copy");
 const forbidden=copies.map(s=>s.split(";"));const hits=new Map();for(const E of forbidden)for(const e of E){if(!hits.has(e))hits.set(e,[]);hits.get(e).push(E)}
 const BAdj=Array.from({length:B.n},()=>new Set());for(const[a,b]of B.E){BAdj[a].add(b);BAdj[b].add(a)}
 for(let trial=0;trial<20;trial++){let ord=Array.from({length:B.n},(_,i)=>i);for(let i=ord.length-1;i>0;i--){const j=Math.floor(rng()*(i+1));[ord[i],ord[j]]=[ord[j],ord[i]]}
 const kept=new Set(),mis=new Set();for(const e of [...F,...ord.map(v=>key(...signal[v]))]){
  if(!(hits.get(e)||[]).some(A=>A.every(f=>f===e||kept.has(f))))kept.add(e)
 }
 assert(F.every(e=>kept.has(e)),"filler");
 for(const v of ord)if(![...BAdj[v]].some(w=>mis.has(w)))mis.add(v);
 assert(ord.every(v=>mis.has(v)===kept.has(key(...signal[v]))),"MIS sim");
 }return {N,m:all.length,copies:copies.length}
}
const out=[];for(const H of patterns){const n=H.E.length+2;for(const B of [{n:5,E:[[0,1],[0,2],[0,3],[3,4]]},{n:6,E:[[0,1],[1,2],[2,3],[4,5]]},{n,E:Array.from({length:n},(_,i)=>[i,(i+1)%n])}]){
 out.push([H.name,construct(B,H)])}}
console.log("PASS 6 independently enumerated module graphs and 120 greedy orders",JSON.stringify(out));
// PASS 6 independently enumerated module graphs and 120 greedy orders
// K4 copy counts 4,4,8; K3,3 copy counts 4,4,11; exactly the number of source adjacencies.
