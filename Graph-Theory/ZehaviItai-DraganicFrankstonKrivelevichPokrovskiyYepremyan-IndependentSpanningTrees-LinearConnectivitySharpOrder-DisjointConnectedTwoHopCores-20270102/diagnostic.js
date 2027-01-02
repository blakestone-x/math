// Exact finite checks of the deterministic connected-core IST construction.
// Run with Node.js. Graphs are simple, with explicitly known lower cuts k.
"use strict";
const assert=(z,m)=>{if(!z)throw Error(m)};
function instance(n,k,edge,r,wanted){
 const A=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i!==j&&edge(i,j)));
 const adj=A.map(row=>row.map((yes,j)=>yes?j:-1).filter(j=>j>=0));
 const delta=Math.min(...adj.map(x=>x.length));
 assert(delta>=k,"degree"); const D=Math.ceil(6*n/delta), B=1+D*Math.ceil(4*n*n/(delta*delta));
 const count=wanted??Math.max(1,Math.floor(k/(8*B)));
 let used=new Set(),cores=[],parents=[],iterations=0;
 function bfs(seed,allowed){
  let P=Array(n).fill(-2),Q=[seed];P[seed]=-1;
  for(let h=0;h<Q.length;h++) for(const v of adj[Q[h]]) if(P[v]===-2&&allowed(v)){P[v]=Q[h];Q.push(v)}
  return P
 }
 for(let i=0;i<count;i++){
  assert(8*used.size<=k,"previous budget")
  const allowed=v=>v!==r&&!used.has(v);
  let seed=adj[r].find(allowed),S=new Set([seed]),N=new Set(adj[seed]);let pathP=bfs(seed,allowed);
  assert(seed!==undefined,"seed");
  for(;;){
   let target=adj.findIndex(neigh=>2*neigh.filter(w=>N.has(w)).length<delta);
   if(target<0)break;
   const U=adj[target].filter(x=>!N.has(x));let x=-1,best=-1;
   for(let w=0;w<n;w++) if(allowed(w)){
     const c=U.reduce((a,u)=>a+Number(A[w][u]),0);
     if(c>best){best=c;x=w}
   }
   assert(x>=0&&!S.has(x)&&4*n*best>delta*delta,"greedy growth");
   const prior=N.size;let len=0;
   for(let w=x;!S.has(w);w=pathP[w]){
    assert(w>=0&&allowed(w),"path");S.add(w);for(const v of adj[w])N.add(v);len++;
   }
   assert(len<=D&&N.size>=prior+best,"length and growth");iterations++;
  }
  assert(S.size<=B,"size"); for(const v of S)used.add(v);cores.push({S,N,seed});
 }
 assert(8*used.size<=k,"final budget");
 for(let i=0;i<count;i++){
  const {S,N,seed}=cores[i];let P=bfs(seed,v=>S.has(v));P[seed]=r;P[r]=-1;
  for(let v=0;v<n;v++)if(v!==r&&!S.has(v)&&N.has(v))P[v]=adj[v].find(w=>S.has(w));
  parents.push(P)
 }
 let relays=0,maxDepth=0;
 for(let v=0;v<n;v++)if(v!==r){
  const matched=new Set();
  for(let i=0;i<count;i++){
   const {S,N}=cores[i];if(S.has(v)||N.has(v))continue;
   const y=adj[v].find(w=>w!==r&&!used.has(w)&&N.has(w)&&!matched.has(w));
   assert(y!==undefined,"relay");matched.add(y);parents[i][v]=y;relays++;
  }
  const internal=new Set();let direct=0;
  for(let i=0;i<count;i++){
   let w=v,local=new Set([v]),depth=0;
   while(w!==r){const p=parents[i][w];assert(p>=0&&A[w][p]&&!local.has(p),"tree path");local.add(p);w=p;depth++}
   assert(depth<=B+2,"depth");maxDepth=Math.max(depth,maxDepth);
   if(depth===1)direct++;for(let u of local)if(u!==r&&u!==v){assert(!internal.has(u),"independence");internal.add(u)}
  }
  assert(direct<=1,"distinct paths")
 }
 console.log(JSON.stringify({n,k,delta,r,count,coreSizes:cores.map(c=>c.S.size),iterations,relays,maxDepth}))
}
// Complete graph uses the exact conservative theorem count.
instance(1024,1023,()=>true,0);
// Smaller graphs stress actual core construction with more than the conservative guaranteed count.
instance(256,128,(u,v)=>(u<128)!==(v<128),0,4);
const separator=(u,v)=>u<64||v<64||(u<160)===(v<160);
instance(256,64,separator,110,3);instance(256,64,separator,0,3);
instance(256,64,(u,v)=>u<64||v<64||(((Math.min(u,v)*1833+Math.max(u,v)*739+u*v*7)%101)<46),170,3);
// Cycle power: minimum degree 180, so kappa >= 2*180-256+2 = 106.
instance(256,106,(u,v)=>Math.min(Math.abs(u-v),256-Math.abs(u-v))<=90,100,4);
console.log("PASS");
