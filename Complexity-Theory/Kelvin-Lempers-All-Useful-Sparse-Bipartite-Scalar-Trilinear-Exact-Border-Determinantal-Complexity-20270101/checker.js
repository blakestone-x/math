"use strict";
function matching(L,R,edges){
 const adj=Array.from({length:L},()=>[]); for(const [a,b] of edges)adj[a].push(b);
 const paired=Array(R).fill(-1); function dfs(a,seen){for(const b of adj[a])if(!seen[b]){seen[b]=1;if(paired[b]<0||dfs(paired[b],seen)){paired[b]=a;return true}}return false}
 let m=0;for(let a=0;a<L;a++)if(dfs(a,Array(R).fill(0)))m++;return m;
}
function connected(n,edges){let S=new Set([0]);let prev=-1;while(prev!==S.size){prev=S.size;for(const [a,b] of edges){if(S.has(a)||S.has(b)){S.add(a);S.add(b)}}}return S.size===n}
let graphs=0,colorings=0,rankTwoCases=0,nuTwoGraphs=0,disconnectedTwo=0,maxSize=0;
function test(a,b,mask){
 const n=a+b,E=[];let used=0;for(let i=0;i<a;i++)for(let j=0;j<b;j++)if(mask&(1<<(i*b+j))){E.push([i,a+j]);used|=(1<<i)|(1<<(a+j))}
 if(used!==((1<<n)-1))return;graphs++; const nu=matching(a,b,E.map(([i,j])=>[i,j-a])),conn=connected(n,E); maxSize=Math.max(maxSize,n+E.length);
 let centers=null;
 if(a>=3&&b>=3&&nu===2){
  if(conn){nuTwoGraphs++;let covers=[];for(let i=0;i<a;i++)for(let j=a;j<n;j++)if(E.every(([u,v])=>u===i||v===j))covers.push([i,j]);if(covers.length!==1)throw Error("center uniqueness");centers=covers[0];}
  else {disconnectedTwo++;let leftCenters=0,rightCenters=0;for(let i=0;i<a;i++)if(E.filter(([u,v])=>u===i).length>=2)leftCenters++;for(let j=a;j<n;j++)if(E.filter(([u,v])=>v===j).length>=2)rightCenters++;if(leftCenters!==1||rightCenters!==1||E.length!==n-2)throw Error("two stars");}
 }
 const C=Array(n).fill(0);
 function rec(i){
  if(i<n){for(let c=0;c<3;c++){C[i]=c;rec(i+1)}return}
  if(E.some(([u,v])=>C[u]===C[v]))return;colorings++;
  const colors=C.slice(), J=[];
  for(let k=0;k<E.length;k++){const [u,v]=E[k],w=n+k;colors.push(3-C[u]-C[v]);const ids=[u,v,w],r=ids.find(i=>colors[i]===1),s=ids.find(i=>colors[i]===2);if(r===undefined||s===undefined)throw Error("invalid color");J.push([r,s]);}
  const rank=matching(n+E.length,n+E.length,J);if(rank<nu)throw Error("matching monotonicity");
  const cnt=colors.reduce((a,c)=>(a[c]++,a),[0,0,0]);
  if(centers&&rank===2){
   rankTwoCases++;const [u,v]=centers;if(!C[u]||!C[v]||C[u]===C[v])throw Error("center-color failure");
   const r=C[u]===1?u:v,s=C[u]===2?u:v;
   if(!J.every(([x,y])=>x===r||y===s))throw Error("bilinear cover failure");
   if(cnt[1]+cnt[2]!==n||cnt[0]!==n-1||E.length!==n-1)throw Error("block dims failure");
  }
 }
 rec(0)
}
for(let a=1;a<=3;a++)for(let b=1;b<=4;b++)for(let m=1;m<(1<<(a*b));m++)test(a,b,m);
let rng=0x7a9d1cd;for(let k=0;k<100;k++){rng=(Math.imul(rng,1664525)+1013904223)|0;test(4,4,rng&0xffff)}
console.log(JSON.stringify({PASS:true,graphs,colorings,nuTwoGraphs,disconnectedTwo,rankTwoCases,maxSize}));
