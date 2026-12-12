'use strict';
const assert=require('node:assert/strict');
const N=9, V=Array.from({length:N},(_,i)=>i);
const E=V.flatMap((a,i)=>V.slice(i+1).map(b=>[a,b]));
const disjoint=(e,f)=>e.every(a=>!f.includes(a));
const cross=([a,b],[c,d])=>(a<c&&c<b)!=(a<d&&d<b);
const canon=U=>Array.from({length:2*N},(_,j)=>U.map(e=>e.map(i=>((j%N)+(j<N?i:-i)+N)%N).sort((a,b)=>a-b).join('')).sort().join(',')).sort()[0];
const cover=U=>V.some(a=>V.slice(a+1).some(b=>V.slice(b+1).some(c=>U.every(e=>e.some(i=>i===a||i===b||i===c)))));
const noCover=new Set(), excluded=new Set();
let labelled=0;
function dfs(pool,U,deg,comp){
 if(deg.every(Boolean)){labelled++;(cover(U)?excluded:noCover).add(canon(U));}
 if(U.length===8)return;
 for(let k=0;k<pool.length;k++){
  const e=pool[k],[a,b]=e;
  if(deg[a]>=2||deg[b]>=2||comp[a]===comp[b])continue;
  const v=deg.slice();v[a]++;v[b]++;
  dfs(pool.slice(k+1).filter(f=>!disjoint(e,f)||cross(e,f)),U.concat([e]),v,comp.map(c=>c===comp[b]?comp[a]:c));
 }
}
dfs(E,[],V.map(()=>0),V);
assert.equal(labelled,120);
assert.deepEqual([...excluded].sort(),['03,04,15,16,27,28','04,05,16,26,37,38']);
const rows=[...noCover].sort();
assert.deepEqual(rows,["03,04,14,15,26,27,38","03,04,15,16,26,27,38","03,04,15,16,27,38","04,05,15,16,26,27,37,38","04,05,15,16,26,27,38","04,05,15,16,26,37,38","04,05,15,16,27,37,38","04,05,15,16,27,38","04,05,15,26,27,38","04,05,16,27,38"]);
console.log(JSON.stringify({labelled,excluded:[...excluded].sort(),remaining:rows}));
