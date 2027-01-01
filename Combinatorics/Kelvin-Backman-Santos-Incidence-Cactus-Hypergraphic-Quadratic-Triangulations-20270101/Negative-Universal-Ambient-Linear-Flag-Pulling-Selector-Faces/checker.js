"use strict";
const assert=b=>{if(!b)throw Error("mismatch")},I=[1,2,3,4,5],A=[[1,2,4],[1,3],[2,3,5]];
function permutations(a){return a.length===0?[[]]:a.flatMap((x,i)=>permutations(a.filter((_,j)=>j!==i)).map(p=>[x,...p]))}
const gadgets=[];
for(const j of I){
 const R=I.filter(i=>i!==j);
 for(let k=1;k<4;k++){
  const U=[R[0],R[k]],W=R.filter(i=>!U.includes(i));
  const phi=[null,U[0],j,W[0],W[1],U[1]],marker=6+gadgets.length;
  gadgets.push({j,U,W,phi,marker,edges:A.map(E=>[...E.map(i=>phi[i]),marker])});
 }
}
const P=[[1,0],[3,1],[2,2]],N=[[2,0],[1,1],[3,2]];
const tuples=[[[1,1,5],[2,1,2],[4,3,3]],[[1,1,5],[2,3,2],[4,3,3]]];
const witnesses=[P,N];
let orders=0,checks=0,pairs=0;const coverage=Array(gadgets.length).fill(0);
for(const order of permutations(I)){
 let rank=Object.fromEntries(order.map((x,i)=>[x,i]));
 const matches=gadgets.map((g,k)=>[g,k]).filter(([g])=>g.j===order[2]&&(g.U.every(i=>rank[i]<2)||g.U.every(i=>rank[i]>2)));
 assert(matches.length===1);const [g,k]=matches[0];coverage[k]++;orders++;
 for(let s=0;s<2;s++){
  const T=tuples[s],R=witnesses[s];
  const mapped=T.map(v=>v.map(i=>rank[g.phi[i]]));
  const le=(u,v)=>u.every((x,j)=>x<=v[j]);
  assert((le(mapped[0],mapped[1])&&le(mapped[1],mapped[2]))||(le(mapped[2],mapped[1])&&le(mapped[1],mapped[0])));
  const contains=(V,edge)=>V.some(v=>v[edge[1]]===edge[0]);
  assert(R.every(e=>contains(T,e)));
  for(let a=0;a<3;a++)for(let b=a+1;b<3;b++){assert(!R.every(e=>contains([T[a],T[b]],e)));pairs++;}
  for(const v of T)assert(v.every((x,j)=>A[j].includes(x)));
  const coords=T.map(v=>I.map(i=>v.filter(x=>x===i).length).join(","));
  assert(new Set(coords).size===3);checks++;
 }
}
const edges=gadgets.flatMap(g=>g.edges.map(e=>e.slice().sort((a,b)=>a-b).join(",")));
assert(edges.length===45&&new Set(edges).size===45&&coverage.every(n=>n===8));
console.log(JSON.stringify({gadgets:gadgets.length,coordinates:5+gadgets.length,summands:edges.length,orders,witnessChains:checks,pairChecks:pairs,perGadgetCoverage:coverage[0]}));
console.log("PASS");
