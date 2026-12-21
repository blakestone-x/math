'use strict';
const assert=(b)=>{if(!b)throw Error('assert');};
let state=87123;const rand=n=>((state=(Math.imul(state,1664525)+1013904223)>>>0)>>>8)%n;
let cases=0,coreTests=0,gaps=0,residualHits=0,gapBounds=0;
for(let run=0;run<1800;run++){
 const n0=3, adj=Array.from({length:n0},()=>[]), threads=[];
 function edge(a,b){adj[a].push(b);adj[b].push(a);}
 for(const [a,b] of [[0,1],[0,1],[1,2],[2,0],[1,1]]){
  const L=3+rand(12), seq=[a];
  for(let x=1;x<L;x++){seq.push(adj.length);adj.push([]);}
  seq.push(b);for(let x=1;x<=L;x++)edge(seq[x-1],seq[x]);threads.push(seq);
 }
 const dist=adj.map((_,v)=>{const a=adj.map(()=>Infinity),q=[v];a[v]=0;
  for(let j=0;j<q.length;j++)for(const u of adj[q[j]])if(a[u]===Infinity){a[u]=a[q[j]]+1;q.push(u);}
  return a;});
 const k=4+rand(16),src=[];
 for(let r=0;r<k;r++)if(rand(5)>0)src.push({v:rand(adj.length),r});
 const marked=new Set();
 for(let v=0;v<n0;v++){const q=src.filter(e=>e.v===v).sort((a,b)=>b.r-a.r)[0];if(q)marked.add(q);}
 for(const P of threads){
  let L=P.length-1,iMax=-Infinity,jMax=-Infinity,a,b;
  for(const s of src){const x=P.indexOf(s.v);if(x<=0||x>=L)continue;
   if(s.r-x>iMax){iMax=s.r-x;a=s;}
   if(s.r+x>jMax){jMax=s.r+x;b=s;}
  }
  if(iMax>=0)marked.add(a);if(jMax>=L)marked.add(b);
 }
 const best=(v,S)=>[...S].some(s=>dist[s.v][v]<=s.r);
 const uncovered=new Map();
 for(let v=0;v<n0;v++){if(best(v,src))assert(best(v,marked)); coreTests++;}
 for(let w=0;w<threads.length;w++){
  const P=threads[w],L=P.length-1;const U=[];
  for(let j=1;j<L;j++)if(!best(P[j],marked)){U.push(j);uncovered.set(P[j],w);}
  assert(U.length===0||U.at(-1)-U[0]+1===U.length);
  assert(U.length>=Math.max(0,L-1-4*(k-1)));
  if(U.length)gaps++;gapBounds++;
 }
 for(const s of src)if(!marked.has(s)){
  const hit=[];for(const v of uncovered.keys())if(dist[s.v][v]<=s.r)hit.push(v);
  const w=new Set(hit.map(x=>uncovered.get(x)));
  assert(w.size<=1&&hit.length<=2*s.r+1);
  if(hit.length){const P=threads[[...w][0]];assert(P.slice(1,-1).includes(s.v));assert(hit.every(v=>Math.abs(P.indexOf(v)-P.indexOf(s.v))<=s.r));}
  residualHits+=hit.length;
 }
 cases++;
}
console.log({cases,coreTests,gaps,gapBounds,residualHits});