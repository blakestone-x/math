"use strict";
const assert=require("node:assert/strict");
function robustCounts(a,b,spokes,chords=[]){
 const n=a+b,adj=Array(n).fill(0), edge=(i,j)=>{adj[i]|=1<<j;adj[j]|=1<<i};
 for(let i=0;i<a;i++)edge(i,(i+1)%a);
 for(let i=0;i<b;i++)edge(a+i,a+(i+1)%b);
 for(const [i,j] of spokes)edge(i,a+j);
 for(const [i,j] of chords)edge(i,j);
 const counts=Array.from({length:n},()=>Array(n+1).fill(0));
 for(let m=0;m<(1<<n);m++){
  let q=m, k=0, good=true;
  while(q){const bit=q&-q, i=31-Math.clz32(bit),w=adj[i]&~m;
   if((w&(w-1))===0){good=false;break;}q^=bit;k++;}
  if(good)for(let v=0;v<n;v++)if(!(m>>v&1))counts[v][k]++;
 }
 return counts;
}
const p=[[1],[1,1]];
for(let j=2;j<=18;j++){
 const a=p[j-1],b=p[j-2];p[j]=Array.from({length:Math.max(a.length,b.length+1)},(_,i)=>(a[i]??0)+(b[i-1]??0));
}
let tuples=0,markedRanks=0;
for(const [a,b] of [[5,5],[5,7],[5,9],[7,7],[7,9]]){
 for(let x=0;x<b;x++)for(let x2=0;x2<b;x2++){
  const r=robustCounts(a,b,[[a-1,0],[0,x],[1,1],[2,x2]]);
  for(const h of r)for(let k=0;k<p[a+b-1].length;k++){
   assert(h[k]>=p[a+b-1][k]);markedRanks++;
  }
  tuples++;
 }
}
for(const a of [5,7,9]){
 const r=robustCounts(a,a,[[a-1,0],[0,3],[1,1]]);
 assert(r[0][a]===0);
}
let chordVariants=0;
for(const [a,b] of [[7,7],[7,9],[9,9]])for(let x=0;x<b;x++){
 const r=robustCounts(a,b,[[a-1,0],[0,x],[1,1]],[[2,5]]);
 for(const h of r)for(let k=0;k<p[a+b-1].length;k++)assert(h[k]>=p[a+b-1][k]);
 chordVariants++;
}
console.log({tuples,markedRanks,threeSpokeObstructions:3,chordVariants});
