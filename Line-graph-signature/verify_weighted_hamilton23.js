
"use strict";
const assert=require("node:assert/strict");
const n=23;
const bit=v=>1<<v;
const all=bit(n)-1;
const cw=(v,k)=>(v+k+n)%n;
const dist=(u,v)=>Math.min(Math.abs(u-v),n-Math.abs(u-v));
function cycleEdge(u,v){assert(cw(u,1)===v||cw(v,1)===u);return bit(cw(u,1)===v?u:v);}
function cyclicMatchings(extraGap){
  const P=[];
  for(let start=0;start<n;start++){
    let x=start, mask=0;
    for(let j=0;j<7;j++){mask|=bit(x%n);x+=3+Number(j===0)+Number(j===extraGap);}
    assert.equal(x,start+n);
    P.push(mask);
  }
  assert.equal(new Set(P).size,n);
  return P;
}
const first=cyclicMatchings(1),second=cyclicMatchings(2);
assert.equal(new Set([...first,...second]).size,2*n);
const F=[...first,...first,...second];
const selected=F.map(m=>m|((m<<1)&all)|(m>>(n-1)));
const containEdges=m=>F.filter(f=>(f&m)===m).length;
function girthAtLeastFive(adj){
  // Search for a cycle of length three or four from its smallest vertex.
  for(let s=0;s<n;s++){
    function dfs(u,prev,seen,steps){
      if(steps===4)return true; // Any new closure would have length at least five.
      for(const v of [cw(u,-1),cw(u,1),adj[u]]){
        if(v<s||v===prev)continue;
        if(v===s&&steps>=2)return false;
        if(seen&bit(v))continue;
        if(!dfs(v,u,seen|bit(v),steps+1))return false;
      }
      return true;
    }
    if(!dfs(s,-1,bit(s),0))return false;
  }
  return true;
}
function run(d){
 const groups=[];
 for(const a of [n-1,1]) for(const b of [d-1,d+1]){
   // a,b are the chosen cycle neighbors of the two fixed chord endpoints.
   const G=[];
   for(let x=0;x<n;x++)for(const y of [cw(x,1),cw(x,-1)]){
     if(new Set([0,d,a,b,x,y]).size!==6||dist(a,x)<4||dist(b,y)<4)continue;
     const w=containEdges(cycleEdge(0,a)|cycleEdge(d,b)|cycleEdge(x,y));
     if(w)G.push({chords:[[a,x],[b,y]],w});
   }
   groups.push(G);
 }
 const adj=Array(n).fill(-1);adj[0]=d;adj[d]=0;
 let best=0;
 function dfs(k,t){
   if(k===groups.length){best=Math.max(best,t);return;}
   dfs(k+1,t);
   for(const {chords,w} of groups[k]){
     if(chords.some(([u,v])=>adj[u]>=0&&adj[u]!==v||adj[v]>=0&&adj[v]!==u))continue;
     const added=[];
     for(const [u,v] of chords)if(adj[u]<0){adj[u]=v;adj[v]=u;added.push([u,v]);}
     if(girthAtLeastFive(adj))dfs(k+1,t+w);
     for(const [u,v] of added)adj[u]=adj[v]=-1;
   }
 }
 dfs(0,0);
 const q=selected.filter(m=>(m&bit(0))&&(m&bit(d))).length;
 return {d,q,W:best,cap:3*q+best,candidateCounts:groups.map(G=>G.length)};
}
const out=Array.from({length:8},(_,i)=>run(i+4));
assert.deepEqual(out.map(x=>x.cap),[94,65,103,99,73,91,100,80]);
assert(8*Math.max(...out.map(x=>x.cap))<3*4*F.length);
for(const r of out)console.log(JSON.stringify(r));
