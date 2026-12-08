'use strict';
const assert=require('node:assert/strict');
const N=17,P=Array.from({length:N},(_,i)=>i);
const literal=process.argv.includes('--literal');
function pop(x){let z=0;while(x){x&=x-1;z++;}return z;}
function gen(cross){
 const M=[7,25,...cross],want=Array(5).fill(4);
 for(const m of M)for(let j=0;j<5;j++)if(m>>j&1)want[j]--;
 for(let j=0;j<5;j++)for(let i=0;i<want[j];i++)M.push(1<<j);
 while(M.length<17)M.push(0);
 assert.equal(M.length,N);
 assert.deepEqual(want.map((_,j)=>M.filter(x=>x>>j&1).length),[4,4,4,4,4]);
 return M;
}
function solve(cross){
 const M=gen(cross),W=M.map(pop),A=M.map((m,i)=>P.filter(j=>j!==i&&!(M[j]&m)));
 const n0=W.filter(w=>!w).length;
 let rejectEmpty=0,rejectDegree=0,rejectInc=0,last=[];
 const D=M.map((m,i)=>{
  let opts=[];
  function dfs(k,x,d,t){if(d>6)return;if(k===A[i].length){if(t===(31^m))opts.push({x,d});return;}
   const j=A[i][k];
   dfs(k+1,x,d,t);
   dfs(k+1,x|1<<j,d+1,t^M[j]);
  }
  dfs(0,0,0,0);
  return opts;
 });
 const seenHigh=new Set;
 function canonical(h0,h1){
  const cnt={};
  for(let j=2;j<N;j++){
   const k=M[j]+','+((h0.x>>j)&1)+','+((h1.x>>j)&1);
   cnt[k]=(cnt[k]||0)+1;
  }
  return Object.entries(cnt).sort().join();
 }
 for(const h0 of D[0])for(const h1 of D[1]){
  const d=h0.d+h1.d;
  if(d<5+2*n0||pop(h0.x&h1.x)>1)continue;
  const k=literal ? h0.x+','+h1.x : canonical(h0,h1);if(seenHigh.has(k))continue;seenHigh.add(k);
  const consistent=Array.from({length:N-2},(_,t)=>{const i=t+2;return D[i].filter(({x})=>(x&3)===((h0.x>>i&1)|((h1.x>>i&1)<<1))&&pop(x&h0.x)<=1&&pop(x&h1.x)<=1);});
  const C=consistent;
  if(C.some(x=>x.length===0)){rejectEmpty++;continue;}
  const minimum=d+C.reduce((a,ls)=>a+Math.min(...ls.map(x=>x.d)),0);
  if(minimum>46){rejectDegree++;continue;}
  const upper=3*d+C.reduce((a,ls,i)=>a+Math.max(...ls.map(x=>x.d))*W[i+2],0);
  if(upper<65){rejectInc++;continue;}
  last.push({h0,h1,minimum,upper});
 }
 return {cross,n0,seen:seenHigh.size,rejectEmpty,rejectDegree,rejectInc,last};
}
const summary=[[],[10],[10,12],[10,20]].map(solve);
assert.deepEqual(summary.map(x=>[x.n0,x.seen,x.rejectEmpty,x.rejectDegree,x.rejectInc,x.last.length]), literal ? [
 [1,529,61,468,0,0],[2,152,0,152,0,0],[3,0,0,0,0,0],[3,0,0,0,0,0],
] : [
 [1,41,13,28,0,0],[2,12,0,12,0,0],[3,0,0,0,0,0],[3,0,0,0,0,0],
]);
console.log(JSON.stringify(summary,null,2));