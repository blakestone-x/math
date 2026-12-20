"use strict";
const assert=require("node:assert/strict");
let local=0,pairs=0;
for(let a=2;a<=100;a++)for(const m of [4*a,4*a+1]){
 const v=Array(m+1).fill(0),e=Array(m).fill(0),nil=Array(m+1).fill(0);
 for(let j=0;j<a;j++){v[2*j]=-8*(a-j)+4;v[2*j+1]=-2;}
 for(let i=0;i<2*a-1;i++)e[i]=4*(a-Math.ceil(i/2));e[2*a-1]=2;
 assert.equal(v.reduce((x,y)=>x+y,0),-4*a*a-2*a);
 assert.equal(e.reduce((x,y)=>x+y,0),4*a*a+2);
 const dp=prev=>nil.map((_,i)=>Math.min(...[i-1,i+1].filter(j=>j>=0&&j<=m).map(j=>e[Math.min(i,j)]+v[j]+prev[j])));
 const B1=dp(nil),B2=dp(B1);
 for(let i=0;i<=m;i++){
  assert.equal(B1[i],i>=2*a?0:i%2?-4*(a-(i>>1)-1):4*(a-(i>>1))-2);
  assert.equal(B2[i],i>=2*a?0:(!i||i%2)?2:-2);
  local+=2;
 }
 for(let i=0;i<m;i++){assert(B2[i]+B2[i+1]>=0);pairs++;}
}
console.log({local,pairs});
