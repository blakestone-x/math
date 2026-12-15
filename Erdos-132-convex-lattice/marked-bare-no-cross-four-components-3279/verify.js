"use strict";
const P=[2,1,1],G=[1,0,1],S=[[2,2,1],[2,2,1],[1,1,0]];
if(!(48<49&&29*29<2*36*36/3))throw Error("strict scalar guard");
const n=Array(9).fill(0),m=Array(9).fill(-1);
for(let x=0;x<3;x++)for(let y=0;y<3;y++)for(let z=0;z<3;z++)for(let w=0;w<3;w++){
  const j=x+y+z+w;
  n[j]++;
  m[j]=Math.max(m[j],P[x]+G[y]+G[z]+P[w]+S[x][y]+S[y][z]+S[z][w]);
}
if(n.reduce((a,b)=>a+b)!==81||m.some((v,j)=>v!==12-j))throw Error("ledger");
console.log("j ordered budget");
for(let j=0;j<=8;j++)console.log(j,n[j],m[j]);
