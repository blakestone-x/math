"use strict";
const assert=require("node:assert/strict");
assert(58n**63n*25n**2000n>5n**63n*27n**2000n);
assert(266n**266n*16n**16n*25n**500n<32n**32n*250n**250n*27n**500n);
assert(1459n*5n>58n*125n && 1053n*2000n>63n*33350n);
assert(276272n*5n>58n*23125n && 160173n*2000n>63n*5062940n);

function family(s){
  const n=4*s+14, L=i=>i%s, H=i=>s+i%s, B=(i,j)=>2*s+2*(i%s)+j;
  const adj=Array.from({length:n},()=>new Set()), A=new Set();
  const add=(u,v)=>{assert(u!==v&&!adj[u].has(v));adj[u].add(v);adj[v].add(u);};
  const del=(u,v)=>{assert(adj[u].delete(v)&&adj[v].delete(u));};
  const matching=[];
  for(let i=0;i<s;i++){
    A.add(L(i));A.add(H(i));add(L(i),L(i+1));add(B(i,0),B(i,1));
    for(const v of [B(i,0),B(i,1),B(i+1,0)])add(L(i),v);
    for(const v of [B(i,0),B(i+1,0),B(i,1),B(i+1,1),B(i+2,1)])add(H(i),v);
    matching.push([L(i),B(i,0)],[H(i),B(i,1)]);
  }
  del(L(0),L(1));del(L(0),L(s-1));add(L(1),L(s-1));
  const lobeMasks=[];
  for(let j=0;j<2;j++){
    const off=4*s+7*j;
    lobeMasks.push(new Set(Array.from({length:7},(_,i)=>off+i)));
    const skip=new Set(["0:1","0:2","3:4","5:6"]);
    for(let u=0;u<7;u++){
      if(j===0?u>=3:u<=2)A.add(off+u);
      for(let v=u+1;v<7;v++)if(!skip.has(u+":"+v))add(off+u,off+v);
    }
    add(L(0),off);
    if(j===0)matching.push([off+3,off+1],[off+4,off+2]);
    else matching.push([off,off+3],[off+1,off+4],[off+2,off+5]);
  }
  assert(adj.every(v=>v.size===5));assert.equal(A.size,n/2);
  const seen=new Set([0]), q=[0];
  for(const u of q) for(const v of adj[u])if(!seen.has(v)){seen.add(v);q.push(v);}
  assert.equal(seen.size,n);
  for(const S of lobeMasks){
    const boundary=[];
    for(const v of S)for(const w of adj[v])if(!S.has(w))boundary.push(w);
    assert.equal(boundary.length,1);assert.equal(boundary[0],L(0));
  }
  const nodes=matching.flat();
  assert.equal(new Set(nodes).size,nodes.length);
  assert.equal(matching.length,2*s+5);assert(100*matching.length>=36*n);
  const ind=new Map(matching.map(([u,v],i)=>{assert(A.has(u)&&!A.has(v)&&adj[u].has(v));return [v,i];}));
  const blockers=Array(matching.length).fill(0);
  function block(u,v){
    if(ind.has(u)&&ind.has(v)){const i=ind.get(u),j=ind.get(v);blockers[i]|=1<<j;blockers[j]|=1<<i;}
  }
  for(const u of A){
    const vs=[...adj[u]].filter(v=>!A.has(v)).slice(0,3);assert.equal(vs.length,3);
    for(let i=0;i<3;i++)for(let j=i+1;j<3;j++)block(vs[i],vs[j]);
  }
  for(const [,v] of matching){
    const w=[...adj[v]].find(x=>!A.has(x));
    assert(w!==undefined);block(v,w);
  }
  const degreeSum=blockers.reduce((acc,v)=>{let d=0;for(;v;v&=v-1)d++;return acc+d;},0);
  assert(degreeSum<=2*(3*A.size+matching.length));
  let count=0;
  for(let I=0;I<(1<<matching.length);I++){
    if(blockers.some((D,i)=>(I>>i&1)&&(D&I)))continue;
    const blue=new Set(A);
    for(let i=0;i<matching.length;i++)if(I>>i&1){const [u,v]=matching[i];blue.delete(u);blue.add(v);}
    for(const u of blue)assert([...adj[u]].filter(v=>!blue.has(v)).length>=2);
    count++;
  }
  return [n,matching.length,count];
}
console.log({families:[4,5,6,7].map(family)});
