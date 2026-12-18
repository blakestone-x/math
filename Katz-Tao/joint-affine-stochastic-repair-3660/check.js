// Node.js; exact small-integer replay for K8 joint-affine rank cases.
const assert = require('node:assert/strict');
const n=8, edges=[]; for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);
const m=edges.length, d=n+1+m, unit=7, rows=[];
function row(F,e,w){const a=Array(d).fill(0);a[0]=1;for(const i of F)a[i+1]=1;if(e!==null)a[n+1+e]=1;return{a,w};}
for(let i=0;i<n;i++)rows.push(row([i],null,7));
for(const e of edges)rows.push(row(e,null,6));
for(let e=0;e<m;e++){const [i,j]=edges[e];for(const F of [[],[i],[j],[i,j]])rows.push(row(F,e,7));}
const axis=i=>Array.from({length:d},(_,j)=>Number(i===j));
const dot=(x,y)=>x.reduce((s,t,i)=>s+t*y[i],0);
let tested=0, exceptional=0;
function check(U) {
  const zeros=rows.filter(R=>!U.some(u=>dot(R.a,u)!==0));
  const cap=rows.reduce((s,R)=>s+R.w,0)-zeros.reduce((s,R)=>s+R.w,0);
  const debit=U.length===d-1&&zeros.length===1?zeros[0].w:0;
  assert(cap+debit>=4*unit*U.length);
  if(debit) {assert(U.some(u=>u[0]!==0));assert.equal(cap+debit,4*unit*U.length);exceptional++;}
  tested++;
}
for(const R of rows){const v=R.a.findIndex(Boolean);const U=Array.from({length:d},(_,i)=>i).filter(i=>i!==v).map(i=>{const u=axis(i);u[v]=-R.a[i];return u;});check(U);}
let seed=123987654;function rand(N){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%N;}
for(let t=0;t<4000;t++){
  const r=rand(n+2), k0=rand(m+1), k=(r===n+1&&k0===m)?m-1:k0, U=[];
  const I=Array.from({length:n+1},(_,i)=>i), J=Array.from({length:m},(_,i)=>i);
  for(let i=I.length-1;i>0;i--){const j=rand(i+1);[I[i],I[j]]=[I[j],I[i]];}
  for(let i=J.length-1;i>0;i--){const j=rand(i+1);[J[i],J[j]]=[J[j],J[i]];}
  for(const i of I.slice(0,r)){const u=axis(i);for(const j of I.slice(r))u[j]=rand(3)-1;for(const j of J.slice(k))u[n+1+j]=rand(3)-1;U.push(u);}
  for(const i of J.slice(0,k)){const u=axis(n+1+i);for(const j of J.slice(k))u[n+1+j]=rand(5)===0?rand(3)-1:0;U.push(u);}
  check(U);
}
const N=32,Q=128,M=2**20;
const S_bound_numer=112*2*2*N;
assert(S_bound_numer<M); // log2(1+t)<2t by ln2>1/2.
const residues=new Map();
for(let a=1;a<=N;a++)for(const b of [0,1]){let x=-(2+b)*(Q+1)*a;let r=((x%Q)+Q)%Q;assert(!residues.has(r)||residues.get(r)===x);residues.set(r,x);}
console.log({tested,exceptional,residueClasses:residues.size});
