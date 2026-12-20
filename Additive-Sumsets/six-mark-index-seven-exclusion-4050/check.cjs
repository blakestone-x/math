'use strict';
const assert=require('node:assert/strict');
const zs=[[1,1,2,-4],[2,2,-3,-1],[1,-1,0,0]];
const dual=[[3,2,4],[1,4,7]];
const mod=(x,n)=>(x%n+n)%n;
const g=[1,1,2,3];
const vectors=[[-4,3,-1,2],[3,-4,-1,2]];
const member=v=>[0,1,2,3,4,5,6].some(k=>v.every((x,i)=>mod(x-k*g[i],7)===0));
assert([zs[0],zs[1],zs[2].map(x=>7*x),...vectors].every(member));
assert.equal(g.reduce((x,y)=>x+y),7);
assert.deepEqual(zs.map((z,i)=>z.reduce((s,x)=>s+Math.abs(x),0)-(i===2?1:7)),[1,1,1]);
// Cost of a unit of column i in a row of category t for dual w.
const C=dual.map(w=>Array.from({length:8},(_,t)=>Array.from({length:4},(_,i)=>
  w.reduce((s,v,k)=>s+v*Math.max(0,zs[k][i]*((t>>k&1)?1:-1)),0))));
const bound=dual.map(w=>w.reduce((s,x)=>s+x,0));
const X=Array.from({length:256},(_,u)=>Array.from({length:8},(_,t)=>t).filter(t=>u>>t&1));
const sides=arg=>C.map(M=>Array.from({length:4},(_,i)=>Math.min(...arg.map(t=>M[t][i]))));
const L=X.map(sides);
let pairs=0,killed=0,pure=0;
for(let a=1;a<256;a++)for(let b=a;b<256;b++){
 const A=X[a],B=X[b];
 if(A.length+B.length>6)continue;
 pairs++;
 const minCost=bound.map((_,k)=>L[a][k].concat(L[b][k]).reduce((s,x)=>s+x,0));
 if(minCost.some((x,k)=>x>bound[k])){killed++;continue;}
 assert.equal(A.length,3);assert.equal(B.length,3);
 const tight=bound.map((x,k)=>k).filter(k=>bound[k]===minCost[k]);
 const support=[a,b].map(S=>Array.from({length:4},(_,i)=>{
  const cats=X[S].filter(t=>tight.every(k=>C[k][t][i]===L[S][k][i]));
  assert.equal(cats.length,1);
  return cats[0];
 }));
 const twiceGauge=z=>support.reduce((acc,sp)=>acc+[...new Set(sp)].reduce((s,t)=>
   s+Math.abs(sp.reduce((u,r,i)=>u+(r===t?z[i]:0),0)),0),0);
 assert.equal(Math.min(...vectors.map(twiceGauge)),10);
 pure++;
}
assert.deepEqual([pairs,killed,pure],[7246,7214,32]);
console.log('PASS: two integral duals, all 7246 row profiles, 32 pure-root short witnesses');
