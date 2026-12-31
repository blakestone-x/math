"use strict";
const V=[[0,0,0,1],[0,1,0,1],[1,1,0,0],[1,1,0,1],[1,1,1,0],[0,0,1,0],[0,0,1,-1],[0,1,1,0],[1,0,0,0],[0,1,0,0]];
const E=[[0,1],[0,5],[5,7],[1,2],[1,6],[6,8],[2,3],[2,7],[7,9],[3,4],[3,8],[8,5],[4,0],[4,9],[9,6]];
const F=[-1,2,1,3,-4,-3,5,-6,-7,8,9,-10,10,6,1];
const A=[[2,-1,0,0],[-1,2,-1,-1],[0,-1,2,1],[0,-1,1,2]];
const assert=(b,m)=>{if(!b)throw Error(m)};
function det(M){if(!M.length)return 1;return M[0].reduce((s,x,j)=>s+(j%2?-1:1)*x*det(M.slice(1).map(r=>r.filter((_,i)=>i!==j))),0)}
const minors=[1,2,3,4].map(k=>det(A.slice(0,k).map(r=>r.slice(0,k))));
assert(minors.every(x=>x>0),"positive definite");
const norms2=V.map(v=>v.reduce((s,x,i)=>s+x*A[i].reduce((a,y,j)=>a+y*v[j],0),0));
assert(norms2.every(x=>x===2),"Euclidean unit in half Gram");
for(let i=0;i<V.length;i++)for(let j=0;j<i;j++)for(let s of [-1,1])assert(!V[i].every((x,k)=>x===s*V[j][k]),"distinct antipodal");
const B=Array.from({length:10},()=>Array(10).fill(0));
for(let e=0;e<E.length;e++){let [a,b]=E[e],f=F[e],l=Math.abs(f)-1,s=Math.sign(f);B[a][l]+=s;B[b][l]-=s}
for(let r of B)for(let j=0;j<4;j++)assert(r.reduce((a,x,i)=>a+x*V[i][j],0)===0,"Kirchhoff");
const rows=B.map(r=>r.reduce((a,x,i)=>a|((x&1)<<i),0));let span=new Set([0]);for(let r of rows)for(let s of [...span])span.add(r^s);assert(span.size===64,"binary rank6");
assert(JSON.stringify([V[8],V[9],V[5],V[0]])==="[[1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]]","four independent axes");
console.log(JSON.stringify({minors,norms2,rows,binaryRank:6,realRank:6}));
