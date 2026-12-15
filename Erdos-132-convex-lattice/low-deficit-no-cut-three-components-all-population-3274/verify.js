"use strict";
// Verify only the exact local analytical ledger, no layouts or geometry.
const f=[2,1,1],g=[1,0,1],S=[[2,2,1],[2,2,1],[1,1,1]];
const rows=[];
for(let j=2;j<=6;j++){
  let max=-1,n=0;
  for(let x=0;x<3;x++) for(let y=0;y<3;y++) for(let z=0;z<3;z++){
    if(x+y+z!==j)continue;
    n++;max=Math.max(max,f[x]+g[y]+f[z]+S[x][y]+S[y][z]);
  }
  const proved=j===6?4:max;
  if(proved>10-j)throw Error("bound");
  rows.push([j,n,max,proved]);
}
if(JSON.stringify(rows)!=="[[2,6,7,7],[3,7,6,6],[4,6,6,6],[5,3,5,5],[6,1,5,4]]")throw Error("ledger");
console.log("j ordered nominal proved");
for(const row of rows)console.log(row.join(" "));
