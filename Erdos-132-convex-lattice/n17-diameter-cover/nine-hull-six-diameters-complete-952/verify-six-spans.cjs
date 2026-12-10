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
  if(deg[a]>=3||deg[b]>=3||comp[a]===comp[b])continue;
  const v=deg.slice();v[a]++;v[b]++;
  dfs(pool.slice(k+1).filter(f=>!disjoint(e,f)||cross(e,f)),U.concat([e]),v,comp.map(c=>c===comp[b]?comp[a]:c));
 }
}
dfs(E,[],V.map(()=>0),V);

const L=[...noCover].filter(x=>x.split(',').length===6).sort();assert.deepEqual(L,['03,04,05,16,27,38','03,04,15,16,27,38','04,05,15,16,27,38','04,05,15,26,27,38']);
for(let name of L){let U=name.split(',').map(s=>s.split('').map(Number));let has=e=>U.some(f=>e[0]===f[0]&&e[1]===f[1]);let Q=E.filter(e=>!has(e)&&U.every(f=>{if(!disjoint(e,f)||cross(e,f))return true;const [a,b,c,d]=[...e,...f].sort((u,v)=>u-v);return has([a,c])&&has([b,d]);}));let span=Math.min(...U.concat(Q).map(([a,b])=>Math.min(b-a,9-b+a)));assert(span>=3);console.log(JSON.stringify({U:name,admittedHullD:Q.map(e=>e.join('')),minimumSpan:span}));}
