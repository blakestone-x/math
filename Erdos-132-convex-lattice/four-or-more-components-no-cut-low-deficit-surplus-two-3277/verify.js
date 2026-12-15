"use strict";
const f=[2,1,1],g=[1,0,1],S=[[2,2,1],[2,2,1],[1,1,1]];
const n=Array(9).fill(0),max=Array(9).fill(-1);
for(let x=0;x<3;x++)for(let y=0;y<3;y++)for(let z=0;z<3;z++)for(let w=0;w<3;w++){
  const j=x+y+z+w;
  n[j]++;
  max[j]=Math.max(max[j],f[x]+g[y]+g[z]+f[w]+S[x][y]+S[y][z]+S[z][w]);
}
if(n.reduce((a,b)=>a+b)!==81||max.slice(3).join()!=="9,9,8,8,7,7")throw Error("ledger");
console.log("j ordered nominal proved target");
for(let j=3;j<=8;j++){
  const proved=j===8?5:max[j];
  if(proved>14-j)throw Error("bound");
  console.log(j,n[j],max[j],proved,14-j);
}
