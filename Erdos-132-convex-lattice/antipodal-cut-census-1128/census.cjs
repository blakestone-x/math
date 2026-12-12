'use strict';
const assert=require('node:assert/strict');
function* choose(n,k,off=0,p=[]){if(!k){yield p;return;}for(let i=off;i<=n-k;i++)yield*choose(n,k-1,i+1,[...p,i]);}
function* comp(n,k,p=[]){if(!k){if(!n)yield p;return;}for(let i=0;i<=n;i++)yield*comp(n-i,k-1,[...p,i]);}
const e=(a,b)=>a<b?a+','+b:b+','+a;
const key=E=>E.map(([a,b])=>e(a,b)).sort().join(';');
const canon=(E,h)=>{
 let ans=null;
 for(let a=0;a<h;a++)for(const s of [-1,1]){
  const mod=x=>(x%h+h)%h;
  const z=key(E.map(([u,v])=>[mod(a+s*u),mod(a+s*v)]));
  if(ans===null||z<ans)ans=z;
 }
 return ans;
};
const compat=([a,b],[c,d])=>a===c||a===d||b===c||b===d||(a<c&&c<b)!==(a<d&&d<b);
function* dfs(K,m,E=[]){if(!m){yield E;return;}for(let i=0;i<=K.length-m;i++)yield*dfs(K.slice(i+1).filter(x=>compat(K[i],x)),m-1,[...E,K[i]]);}
function cap(E,h){const s=h-10, S=new Set(E.map(([a,b])=>e(a,b)));
 for(let [u,v] of E){const g=v-u;if(Math.min(g,h-g)<s)return false;
  if(g!==s && h-g!==s)continue;if(g!==s)[u,v]=[v,u];
  if(!S.has(e(u,(v+1)%h))||!S.has(e((u+h-1)%h,v)))return false;
 }return true;}
function* chooseOpposite(p,m,j=0,a=[]){
 if(j===p.length){yield a;return;}
 yield* chooseOpposite(p,m,j+1,a.concat(p[j]));
 yield* chooseOpposite(p,m,j+1,a.concat(p[j]+m));
}
function* active(m,k){
 for(const K of choose(m,k-m)){const x=new Set(K), p=Array.from({length:m},(_,j)=>j).filter(j=>!x.has(j));
  for(const picked of chooseOpposite(p,m)){
   const B=K.flatMap(j=>[j,j+m]).concat(picked).sort((a,b)=>a-b);
   if(B[0]!==0||B.some((v,i)=>(B[i+1]??2*m)-v>m))continue;
   const id=[];for(let i=0;i<B.length;i++)for(let t=B[i];t<(B[i+1]??2*m);t++)id[t]=i;
   yield Array.from({length:m},(_,i)=>[id[i],id[i+m]]);
  }
 }
}
const bin=(n,k)=>{let z=1;for(let i=1;i<=k;i++)z=z*(n-i+1)/i;return Math.round(z);};
if(require.main!==module){module.exports={active,cap,canon,comp};}else {
let total=0;
for(let h=3;h<=8;h++)for(let m=1;m<=h;m++){
 const a=new Set(),b=new Set();
 for(const E of dfs([...choose(h,2)],m))a.add(key(E));
 for(let v=m;v<=Math.min(h,2*m);v++){
  const A=[...active(m,v)];
  assert.equal(A.length,v*(bin(m,v-m)*2**(2*m-v)-(v===m?2*m:0))/(2*m));
  for(const P of choose(h,v))for(const U of A){const k=key(U.map(([i,j])=>[P[i],P[j]]));assert(!b.has(k));b.add(k);}
 }
 assert.equal(a.size,b.size);for(const k of a)assert(b.has(k));total+=b.size;
}
console.log(JSON.stringify({smallLabeledGraphs:total}));
for(const [h,m] of [[13,4],[14,5],[15,6],[15,7]]){
 const cand=[...choose(h,2)].filter(([a,b])=>Math.min(b-a,h-b+a)>=h-10);
 const counts={},cert=new Set(),old=new Set();
 for(let v=m;v<=Math.min(h,2*m);v++)for(const U of active(m,v))for(const G of comp(h-v,v)){
  const A=[0];for(let i=0;i<v-1;i++)A.push(A.at(-1)+1+G[i]);
  const E=U.map(([u,v])=>[A[u],A[v]]);
  if(cap(E,h)){const k=canon(E,h);if(!cert.has(k)){cert.add(k);counts[v]=(counts[v]||0)+1;}}
 }
 for(const E of dfs(cand,m))if(cap(E,h))old.add(canon(E,h));
 assert.equal(cert.size,old.size);for(const k of old)assert(cert.has(k));
 console.log(JSON.stringify({h,m,counts,total:cert.size}));
}


}
