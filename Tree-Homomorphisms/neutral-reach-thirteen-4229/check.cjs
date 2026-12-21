'use strict';
const assert=require('node:assert/strict');
let profiles=0, edges=0, jumps=0;
for(let m=3;m<=199;m+=2)for(let d=2;d<m;d+=2){
 profiles++;
 const gain=Array(m).fill(0),loss=Array(m).fill(0),flow=Array(m+1).fill(0);
 for(let i=1;i<m;i++){
  const j=i%2?Math.min(i+d,m):Math.max(i-d,0), k=1+Math.floor((i%2?i-1:m-1-i)/d), launch=i%2?i:i-1;
  flow[i]+=k;flow[j]-=k;
  loss[launch]+=(Math.abs(i-j)-1)*k;
  for(let e=Math.min(i,j);e<Math.max(i,j);e++)if(e!==launch)gain[e]+=k;
  jumps++;
 }
 for(let e=0;e<m;e++){assert(gain[e]<=(m-1)/2&&loss[e]<2*m);edges++;}
 assert(flow[0]===-(m-1)/2&&flow[m]===-(m-1)/2&&flow.slice(1,m).every(x=>x===1));
 assert(loss.reduce((a,b)=>a+b,0)===gain.reduce((a,b)=>a+b,0));
}
console.log({profiles,edges,jumps});