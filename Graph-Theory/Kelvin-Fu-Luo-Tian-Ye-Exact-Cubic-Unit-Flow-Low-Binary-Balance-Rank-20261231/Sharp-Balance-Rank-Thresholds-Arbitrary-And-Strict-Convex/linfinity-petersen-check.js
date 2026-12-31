"use strict";
const V=[[-1,0,1],[0,-1,0],[-1,1,0],[0,0,1],[1,-1,-1],[1,0,0],[0,1,-1],[1,1,-1]];
const E=[[0,1],[0,5],[5,7],[1,2],[1,6],[6,8],[2,3],[2,7],[7,9],[3,4],[3,8],[8,5],[4,0],[4,9],[9,6]];
const F=[1,-2,6,2,-5,4,-1,-8,-7,-2,5,-3,-5,-1,-3];
const assert=(x,m)=>{if(!x)throw Error(m)};
assert(V.every(v=>Math.max(...v.map(Math.abs))===1),"unit norm");
for(let i=0;i<8;i++)for(let j=0;j<i;j++)for(let s of [-1,1])assert(!V[i].every((x,k)=>x===s*V[j][k]),"distinct antipodal labels");
const B=Array.from({length:10},()=>Array(8).fill(0)),adj=Array.from({length:10},()=>[]);
E.forEach(([a,b],e)=>{let f=F[e],i=Math.abs(f)-1,s=Math.sign(f);B[a][i]+=s;B[b][i]-=s;adj[a].push(e);adj[b].push(e)});
assert(adj.every(a=>a.length===3),"cubic");
for(let r of B)for(let j=0;j<3;j++)assert(r.reduce((s,x,i)=>s+x*V[i][j],0)===0,"Kirchhoff");
let rows=B.map(r=>r.reduce((a,x,i)=>a|((x&1)<<i),0)),span=new Set([0]);for(let r of rows)for(let x of [...span])span.add(x^r);
assert(span.size===32,"binary rank5");
assert(V[1].join(",")==="0,-1,0"&&V[3].join(",")==="0,0,1"&&V[5].join(",")==="1,0,0","three independent vectors");
// Thus real balance rank<=8-3=5, binary rank5 gives equality.
const used=Array(10).fill(0),C=Array(15).fill(0);let nodes=0;
function color(d){nodes++;if(d===15)return true;let e=C.indexOf(0);let[a,b]=E[e];for(let c=1;c<8;c*=2)if(!(used[a]&c)&&!(used[b]&c)){C[e]=c;used[a]|=c;used[b]|=c;if(color(d+1))return true;C[e]=0;used[a]^=c;used[b]^=c}return false}
assert(!color(0),"Petersen not colorable");
console.log(JSON.stringify({labels:V.length,edges:E.length,rows,binaryRank:5,realRank:5,colorSearchNodes:nodes}));
