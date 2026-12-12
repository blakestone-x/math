
"use strict";
const assert=require("node:assert/strict");
const B=4;
function pc(x){let k=0;for(;x;x&=x-1)k++;return k;}
function profile(n,edges){
 const adj=Array(n).fill(0);
 for(const [u,v] of edges){adj[u]|=1<<v;adj[v]|=1<<u;}
 const maps=Array.from({length:1<<B},()=>new Map),seen=new Set;
 function enumerate(free,used){
  if(free){
   const pick=free&-free,u=31-Math.clz32(pick);free^=pick;
   enumerate(free,used);
   for(let t=free&adj[u];t;t&=t-1){const w=t&-t;enumerate(free^w,used|pick|w);}
   return;
  }
  if(seen.has(used))return;seen.add(used);
  for(let ext=0;ext<1<<B;ext++)if(!(ext&used)){
   const s=ext|used,p=Array.from({length:n},(_,i)=>i);
   function root(v){return p[v]===v?v:root(p[v]);}
   let forest=true;
   for(let [a,b]of edges)if((s>>a&1)&&(s>>b&1)){
    const x=root(a),y=root(b);if(x===y){forest=false;break;}p[x]=y;
   }
   if(!forest)continue;
   let key=(used&15)<<6,k=0;
   for(let i=0;i<B;i++)for(let j=i+1;j<B;j++){
    if((s>>i&1)&&(s>>j&1)&&root(i)===root(j))key|=1<<k;
    k++;
   }
   maps[ext].set(key,Math.max(maps[ext].get(key)??-1,pc(used)/2));
  }
 }
 enumerate((1<<n)-1,0);
 return maps.map(m=>[...m]);
}
function gains(old,newer){
 for(let ext=0;ext<1<<B;ext++)for(const [a,k]of old[ext])
  if(!newer[ext].some(([b,l])=>(b&~a)===0&&l>=k+1))return false;
 return true;
}
function decorate(edges,n,subdivisions){
 const next=[];
 for(let i=0;i<edges.length;i++){
  let [u,v]=edges[i];
  for(let j=0;j<subdivisions[i];j++){next.push([u,n]);u=n++;}
  next.push([u,v]);
 }
 return profile(n,next);
}
function parts(n,k,a,f){
 if(k===1){f([...a,n]);return;}
 for(let x=0;x<=n;x++)parts(n-x,k-1,[...a,x],f);
}
const tree=new Map;
function fixtures(q){
 if(tree.has(q))return tree.get(q);
 let out=[];
 for(let j=1;j<=3;j++){
  const left=[0,j],right=[1,2,3].filter(x=>x!==j);
  const es=[[4,5],...left.map(i=>[4,i]),...right.map(i=>[5,i])];
  parts(q,5,[],s=>out.push(decorate(es,6,s)));
 }
 tree.set(q,out);return out;
}
const E=[[4,5],[5,6],[6,7],[7,4],[0,4],[1,5],[2,6],[3,7]];
let pass14=0,pass15=0,fail=[];
for(let mask=0;mask<256;mask++){
 const s=pc(mask),N=decorate(E,8,Array.from({length:8},(_,i)=>mask>>i&1));
 if(s>=1&&fixtures(s-1).some(A=>gains(A,N)))pass14++;
 else if(fixtures(s).some(A=>gains(A,N)))pass15++;
 else fail.push(mask);
}
assert.deepEqual({pass14,pass15,fail},{pass14:247,pass15:0,fail:[0,16,32,48,64,96,128,144,192]});
console.log({tested:256,pass14,pass15,fail});
