"use strict";
const assert=require("node:assert/strict");
let probs=0,walks=0,flows=0;
for(let m=3;m<=101;m+=2){
 const a=(m-1)/2;
 for(let b=4*a;b<=4*a+20;b++)for(const E of [b,b+1,b+10,3*b,1000*b]){
  assert(4n*BigInt(E*a)<=BigInt(b*(E+m)));
  probs++;
 }
 const flow=Array(m+1).fill(0),edges=Array(m).fill(0);
 for(let i=1;i<m;i++){
  const d=i%2===0?-1:1,c=i%2===0?a-i/2+1:(i+1)/2;
  flow[i]+=c;flow[i+2*d]-=c;
  edges[Math.min(i,i+d)]+=c;edges[Math.min(i+d,i+2*d)]-=c;
 }
 assert(flow[0]===-a&&flow[m]===-a&&flow.slice(1,m).every(f=>f===1));
 assert(edges.every((v,j)=>v===(j%2?a+1:-a)));
 flows++;
 for(let L=1;L<2*m;L++)for(const x of [0,1])for(const y of [0,1]){
  if((L+x+y)%2!==0)continue;
  const t=(L+x+y)/2;assert(t>=Math.max(x,y)&&t<=m&&2*t-x-y===L);walks++;
 }
}
console.log({probs,walks,flows});
