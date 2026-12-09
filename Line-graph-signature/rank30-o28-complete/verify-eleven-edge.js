"use strict";
const assert=require("node:assert/strict");
const runAll=()=>{
const pop=x=>{let n=0;for(;x;x&=x-1)n++;return n},low=x=>31-Math.clz32(x&-x);
function run(n,wanted){
 const A=Array(n).fill(0),D=Array(n).fill(0),es=[],stats={n,states:0,graphs:0,matches:0};
 const ends=Array.from({length:1<<n},(_,i)=>i).filter(i=>pop(i)===8);
 function witness(){
  for(const W of ends){
   let q=W;
   while(q){
    let c=0,e=0,reach=q&-q;
    while(reach){const i=low(reach);reach&=reach-1;if(c>>i&1)continue;c|=1<<i;const J=A[i]&W;e+=pop(J);reach|=J&~c;}
    if(e!==2*(pop(c)-1))break;q&=~c;
   }
   if(q)continue;
   let x=W;
   while(x){let u=-1;for(let w=x;w;w&=w-1){const j=low(w),J=A[j]&x;if(!J)break;if((J&(J-1))===0){u=j;break}}
    if(u<0)break;
    x&=~((1<<u)|(A[u]&x));
   }
   if(!x)return W;
  }
  return 0;
 }
 function ok(i,j){
  let seen=1<<i,front=seen;
  for(let d=1;d<=4&&front;d++){
   let y=0;for(let x=front;x;x&=x-1)y|=A[low(x)];
   if(y&(1<<j))return false;
   front=y&~seen;seen|=front;
  }
  return true;
 }
 function dfs(i,start,active){
  stats.states++;
  if(es.length+(n-active)>wanted)return;
  if(i===n){
   if(active===n&&es.length===wanted){stats.graphs++;if(!witness())throw Error(JSON.stringify({n,es}));stats.matches++};return;
  }
  if(i>=active)return;
  dfs(i+1,i+2,active);
  if(D[i]===3||es.length===wanted)return;
  for(let j=start;j<Math.min(active+1,n);j++)if(D[j]<3&&!(A[i]>>j&1)&&ok(i,j)){
   A[i]|=1<<j;A[j]|=1<<i;D[i]++;D[j]++;es.push([i,j]);
   dfs(i,j+1,active+Number(j===active));es.pop();D[i]--;D[j]--;A[i]^=1<<j;A[j]^=1<<i;
  }
 }
 dfs(0,1,1);return stats;
}
return [run(10,11),run(11,11)];
};
const rows=runAll();
assert.deepEqual(rows,[{n:10,states:19676,graphs:601,matches:601},{n:11,states:57036,graphs:6367,matches:6367}]);
for(const r of rows)console.log(JSON.stringify(r));
