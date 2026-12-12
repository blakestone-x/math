'use strict';
const assert=require('node:assert/strict');
const N=17;
const mul=(a,b)=>{let z=0;while(b){if(b&1)z^=a;a<<=1;if(a&16)a^=19;b>>=1;}return z;};
const tr=a=>{let b=mul(a,a),c=mul(b,b),d=mul(c,c);return a^b^c^d;};
assert.deepEqual(Array.from({length:16},(_,a)=>tr(a)).sort((a,b)=>a-b),[...Array(8).fill(0),...Array(8).fill(1)]);
for(let a=1;a<16;a++)assert(Array.from({length:15},(_,i)=>i+1).some(b=>mul(a,b)===1));
assert(6^7);
assert.equal(6^7,1);assert.equal(mul(6,6),7);assert.equal(mul(7,7),6);
function parts(n,b=1,L=[]){if(!n)return [L];return Array.from({length:n-b+1},(_,i)=>i+b).flatMap(k=>parts(n-k,k,[...L,k]));}
function profile(L){
 let D=Array.from({length:N},()=>Array(N).fill(0)),k=0;
 for(const l of L){for(let i=0;i+1<l;i++)D[k+i][k+i+1]=D[k+i+1][k+i]=1;k+=l;}
 const B=D.map((row,i)=>row.map((v,j)=>+(i!==j)^v));
 const G=B.slice(1).map((row,i)=>row.slice(1).map((v,j)=>v^B[i+1][0]^B[0][j+1]));
 let A=G.map(row=>row.reduce((s,v,j)=>s^(v<<j),0)),rank=0;
 const original=[0,...A];
 for(let j=0;j<A.length;j++){
  let i=A.findIndex((a,i)=>i>=rank&&(a>>j&1));if(i<0)continue;
  [A[rank],A[i]]=[A[i],A[rank]];for(let k=rank+1;k<A.length;k++)if(A[k]>>j&1)A[k]^=A[rank];rank++;
 }
 const groups=[];for(let i=0;i<N;i++){const g=groups.find(g=>original[g[0]]===original[i]);if(g)g.push(i);else groups.push([i]);}
 return {L,rank,groups};
}
const partitions=parts(N).filter(L=>4<=N-L.length&&N-L.length<=10);
const survivors=partitions.map(profile).filter(p=>p.rank<=8);
const want=[[1,...Array(8).fill(2)],[1,1,1,...Array(7).fill(2)],[...Array(7).fill(2),3],[...Array(6).fill(2),5]];
assert.deepEqual(survivors.map(p=>p.L).sort(),want.sort());
for(const {L,rank,groups} of survivors){
 assert.equal(rank,8);
 let start=0,expected=[];
 for(const k of L){if(k===2)expected.push([start,start+1]);else for(let i=0;i<k;i++)expected.push([start+i]);start+=k;}
 assert.deepEqual(groups,expected);
}
const root=([a,b],[c,d])=>mul(a^c,b^d),hist={},large=[];
for(let a=2;a<16;a++)for(let b=a+1;b<16;b++){
 const R=[1,a,b],V=[[0,0],[1,1]],S=[];
 for(let x=2;x<16;x++)for(let y=2;y<16;y++)if(V.every(Q=>R.includes(root([x,y],Q))))S.push([x,y]);
 let best=2;
 function visit(V,S){
  best=Math.max(best,V.length);
  if(V.length+S.length<=best)return;
  for(let i=0;i<S.length;i++)visit([...V,S[i]],S.slice(i+1).filter(Q=>R.includes(root(S[i],Q))));
 }
 visit(V,S);
 hist[best]=(hist[best]||0)+1;
 if(best>=6)large.push(R);
}
assert.deepEqual(large,[[1,6,7]]);
console.log(JSON.stringify({pathPartitions:partitions.length,survivors,paletteCliqueMaxima:hist,large}));
