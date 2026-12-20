"use strict";
const assert=require("node:assert/strict");
function check(p){
 const L=8*p,N=18*p,right=L;
 const es=[],adj=Array.from({length:N},()=>[]);
 const add=(a,b)=>{const i=es.length;es.push([a,b]);adj[a].push([b,i]);adj[b].push([a,i]);};
 for(let a=0;a<8;a++)for(let u=0;u<p;u++)for(let b=0;b<10;b++)add(a*p+u,right+b*p+(u+a*b)%p);
 assert(adj.every((a,i)=>a.length===(i<L?10:8)));
 const noC4=new Set();
 for(let i=0;i<L;i++)for(let j=0;j<10;j++)for(let k=j+1;k<10;k++){
  const s=adj[i][j][0],t=adj[i][k][0],key=s*N+t;
  assert(!noC4.has(key));noC4.add(key);
 }
 // Euler circuit, starting at one right vertex.
 const stack=[right],word=[],used=new Uint8Array(es.length),cnt=new Uint16Array(N);
 while(stack.length){
  const a=stack.at(-1); const edge=adj[a][cnt[a]++];
  if(!edge){word.push(stack.pop());continue;}
  if(!used[edge[1]]){used[edge[1]]=1;stack.push(edge[0]);}
 }
 word.reverse();
 assert.equal(word.length,es.length+1);assert.equal(word[0],right);assert.equal(word.at(-1),right);
 const pathLabels=Array(N).fill(0);
 word.forEach(x=>pathLabels[x]++);
 assert(pathLabels.every((x,i)=>x===(i<=right?5:4)));
 const g=[];
 for(let z=1;z<word.length-1;z++)if(word[z]<L)g.push([word[z],word[z-1]-L,word[z+1]-L]);
 assert.equal(g.length,5*L);
 const pair=new Set();
 for(const [_,u,v] of g){assert(u!==v);const s=Math.min(u,v)*N+Math.max(u,v);assert(!pair.has(s));pair.add(s);}
 const chosen=new Set();
 const graph=()=>{const a=Array.from({length:N-L},()=>[]);
  for(const j of chosen){const [_,s,t]=g[j];a[s].push([t,j]);a[t].push([s,j]);}
  return a;
 };
 while(chosen.size<L){
  const owner=new Map([...chosen].map(j=>[g[j][0],j]));assert.equal(owner.size,chosen.size);
  const adj=graph(),trace=new Map(),qq=[];
  function push(i,j){if(!trace.has(i)){trace.set(i,j);qq.push(i);}}
  for(let i=0;i<g.length;i++)if(!owner.has(g[i][0]))push(i,-1);
  let end=-1;
  for(const j of qq){
   const [a,s,t]=g[j];
   if(chosen.has(j)){for(let k=0;k<g.length;k++)if(!chosen.has(k)&&(!owner.has(g[k][0])||g[k][0]===a))push(k,j);continue;}
   const q=[s],reach=new Map([[s,[-1,-1]]]);
   for(const x of q)for(const [y,i] of adj[x])if(!reach.has(y)){reach.set(y,[x,i]);q.push(y);}
   if(!reach.has(t)){end=j;break;}
   for(let x=t;x!==s;){const [v,i]=reach.get(x);push(i,j);x=v;}
  }
  assert(end>=0);
  for(let i=end;i>=0;i=trace.get(i)){if(chosen.has(i))chosen.delete(i);else chosen.add(i);}
 }
 const pa=Array.from({length:N-L},(_,i)=>i);
 function find(x){while(pa[x]!==x)x=pa[x];return x;}
 const classes=new Set();
 for(const e of chosen){const [a,u,v]=g[e];assert(!classes.has(a));classes.add(a);
  const i=find(u),j=find(v);assert(i!==j);pa[i]=j;
 }
 console.log({p, quotientVertices:N, quotientEdges:es.length, leftLabels:L, chosenMarks:chosen.size, deficit:L+1});
}
for(const p of [11,13,17])check(p);
