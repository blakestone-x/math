"use strict";
const assert=require("node:assert/strict");
function replay(n,es,K){
 const adj=Array.from({length:n},()=>[]);
 for(const [u,v] of es){adj[u].push(v);adj[v].push(u);}
 const core=new Set(adj.map((e,v)=>e.length===2?-1:v).filter(v=>v>=0));
 const reach=new Set();
 for(let v=0;v<n;v++)if(!reach.has(v)){
  const q=[v];reach.add(v);
  for(const u of q)for(const w of adj[u])if(!reach.has(w)){reach.add(w);q.push(w);}
  if(!q.some(w=>core.has(w)))core.add(v);
 }
 const where=[],edges=new Set(),threads=[];
 const ek=(a,b)=>Math.min(a,b)*n+Math.max(a,b);
 for(const v of core)for(const u of adj[v])if(!edges.has(ek(u,v))){
  let x=v,y=u;
  const row=[x,y];edges.add(ek(x,y));
  while(!core.has(y)){
   const z=adj[y].find(v=>v!==x);
   edges.add(ek(y,z));row.push(z);x=y;y=z;
  }
  const j=threads.length;
  row.slice(1,-1).forEach((x,i)=>{assert(!where[x]);where[x]=[j,i+1];});
  threads.push(row);
 }
 assert.equal(edges.size,es.length);
 const D=adj.map((_,v)=>{
  const a=Array(n).fill(Infinity),q=[v];a[v]=0;
  for(const x of q)for(const z of adj[x])if(!Number.isFinite(a[z])){a[z]=a[x]+1;q.push(z);}
  return a;
 });
 const ball=(v,r)=>D[v].reduce((s,d,w)=>d<=r?s|(1<<w):s,0);
 const balls=D.map((_,u)=>Array.from({length:K},(_,r)=>ball(u,r)));
 const endpoints=(u,w)=>{
  if(core.has(u))return [D[u][w]];
  const [j,x]=where[u],s=threads[j],L=s.length-1;
  return [x+D[s[0]][w],L-x+D[s[L]][w]];
 };
 const checkAffine=(u,r)=>{
  let S=0;
  for(const w of core)if(Math.min(...endpoints(u,w))<=r)S|=1<<w;
  threads.forEach((row,e)=>{
   const L=row.length-1, a=endpoints(u,row[0]), b=endpoints(u,row[L]);
   for(let y=1;y<L;y++)if(a.some(d=>d+y<=r)||b.some(d=>d+L-y<=r)||
      (where[u]?.[0]===e&&Math.abs(y-where[u][1])<=r))S|=1<<row[y];
  });
  assert.equal(S,balls[u][r]);affine++;
 };
 for(let u=0;u<n;u++)for(let r=0;r<K;r++)checkAffine(u,r);
 const mask=(1<<n)-1,coreMask=[...core].reduce((x,u)=>x|(1<<u),0);
 for(let k=1;k<=K;k++){
  let brute=false, reduced=false;
  const seen=new Set(),a=[];
  function coverGaps(g,t){
   if(g.every(x=>x===0))return true;
   if(t===k)return false;
   if((chosen>>t)&1)return coverGaps(g,t+1);
   if(coverGaps(g,t+1))return true;
   for(let i=0;i<g.length;i++)if(g[i]){
    const w=[...g];w[i]=Math.max(0,w[i]-2*t-1);
    if(coverGaps(w,t+1))return true;
   }
   return false;
  }
  let chosen=0;
  function test(full){
   if(full===mask){brute=true;coverCount++;}
   let picked=0;
   const bestCore=new Map(),L=[],R=[];
   for(let r=0;r<k;r++)if(a[r]>=0){
    const u=a[r];
    if(core.has(u)){bestCore.set(u,r);continue;}
    const [j,x]=where[u];
    if(!L[j]||r-x>L[j][0])L[j]=[r-x,r];
    if(!R[j]||r+x>R[j][0])R[j]=[r+x,r];
   }
   for(const r of bestCore.values())picked|=1<<r;
   for(const f of [L,R])for(const q of f)if(q)picked|=1<<q[1];
   let active=0;const ids=[];
   for(let r=0;r<k;r++)if(picked>>r&1){
    active|=balls[a[r]][r];ids.push(r+":"+a[r]);
   }
   if((active&coreMask)!==coreMask){assert(full!==mask);return;}
   const g=[];
   const gapMasks=[];
   for(const row of threads){
    let size=0, sm=0;
    for(const w of row.slice(1,-1)){
     if(!(active>>w&1)){size++;sm|=1<<w;}
     else if(size){g.push(size);gapMasks.push(sm);size=0;sm=0;}
    }
    if(size){g.push(size);gapMasks.push(sm);}
   }
   for(let r=0;r<k;r++)if(!(picked>>r&1)&&a[r]>=0){
    assert(gapMasks.filter(g=>g&balls[a[r]][r]).length<=1);unmarked++;
   }
   const key=ids.join(",");
   if(!seen.has(key)||full===mask){
    chosen=picked;
    const ok=coverGaps(g,0);
    if(full===mask)assert(ok);
    if(ok)reduced=true;
    seen.add(key);
   }
  }
  function recur(r,S){
   if(r===k){test(S);return;}
   for(let u=-1;u<n;u++){a[r]=u;recur(r+1,u<0?S:S|balls[u][r]);}
  }
  recur(0,0);assert.equal(reduced,brute);decisions++;
 }
}
let affine=0,decisions=0,unmarked=0,coverCount=0;
for(let n=1;n<=5;n++){
 const e=[];
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)e.push([i,j]);
 for(let z=0;z<(1<<e.length);z++)replay(n,e.filter((_,i)=>z>>i&1),Math.min(n,3));
}
replay(7,[[0,1],[1,2],[2,0],[0,3],[3,4],[4,5],[5,6],[6,4]],4);
replay(8,[[0,2],[2,1],[0,3],[3,4],[4,1],[0,5],[5,6],[6,7],[7,1]],4);
replay(9,[[0,1],[1,2],[2,3],[3,0],[4,5],[5,6],[6,7],[7,8],[8,4]],4);
console.log({decisions,affine,unmarked,coverCount});
