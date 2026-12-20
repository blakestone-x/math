"use strict";
// Node.js 18+. Exact replay of balanced-spine padding and mixture.
const assert=require("node:assert/strict");
const abs=x=>x<0n?-x:x;
const gcd=(a,b)=>{a=abs(a); b=abs(b);while(b){const t=a%b;a=b;b=t;}return a;};
function F(a,b=1n){if(b===0n)throw Error("zero");if(b<0n){a=-a;b=-b;}let g=gcd(a,b);return[a/g,b/g];}
const add=(x,y)=>F(x[0]*y[1]+x[1]*y[0],x[1]*y[1]);
const neg=x=>[-x[0],x[1]];
const mul=(x,y)=>F(x[0]*y[0],x[1]*y[1]);
const div=(x,y)=>F(x[0]*y[1],x[1]*y[0]);
const eq=(x,y)=>x[0]===y[0]&&x[1]===y[1];
const int=x=>F(BigInt(x));

function walk(m,L,j,rf=false){
 const even=!(L&1),extra=L-m*(even?2:1),v=[0];
 for(let i=0;i<m;i++){if(i===j)for(let k=0;k<extra;k+=2)v.push(i+1,i);v.push(i+1);}
 if(even)for(let i=m-1;i>=0;i--)v.push(i);
 if(rf)for(let i=0;i<v.length;i++)v[i]=m-v[i];
 assert.equal(v.length,L+1);
 assert.ok(v.slice(1).every((x,i)=>Math.abs(x-v[i])===1));
 return v;
}
function columns(w,m){
 const L=w.length;
 return Array.from({length:m},(_,j)=>{
  const u=Array(m).fill(0n);
  for(const v of [walk(m,L,j),walk(m,L,m-1-j,true)])
   for(let k=0;k<L;k++)u[Math.min(v[k],v[k+1])]+=w[k];
  return u;
 });
}
function exactMixture(u,E,m){
 // u is twice the actual expected load; use the first m-1 constraints and sum-one.
 let M=Array.from({length:m},(_,i)=>i===m-1?
   Array(m+1).fill(F(1n)):
   [...u.map(col=>F(col[i])),F(2n*E,BigInt(m))]);
 for(let i=0;i<m;i++){
  let j=i;while(j<m&&!M[j][i][0])j++;assert.ok(j<m);
  [M[i],M[j]]=[M[j],M[i]];
  const p=M[i][i];M[i]=M[i].map(x=>div(x,p));
  for(let j=0;j<m;j++)if(i!==j){const q=M[j][i];M[j]=M[j].map((x,k)=>add(x,neg(mul(q,M[i][k]))));}
 }
 const p=M.map(row=>row[m]);
 assert.ok(p.every(x=>x[0]>0n));
 assert.ok(eq(p.reduce(add,F(0n)),F(1n)));
 for(let i=0;i<m;i++)
  assert.ok(eq(u.reduce((a,col,j)=>add(a,mul(F(col[i]),p[j])),F(0n)),F(2n*E,BigInt(m))));
}
let seed=42052;
const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;};
let profiles=0,offpad=0,mixtures=0,charges=0,examples=0,windowChecks=0;
for(let m=3;m<=35;m+=2)for(let rep=0;rep<32;rep++){
 const even=rep%2===1,L=even?2*m+2*rand(13):m+2*rand(14);
 const w=Array.from({length:L},()=>BigInt(1+rand(15)));
 const E=w.reduce((a,b)=>a+b,0n),u=columns(w,m);
 let C2=0n;if(even){for(const k of w)if(4n*k>C2)C2=4n*k;}
 else for(let i=0;i<m-1;i++)if(w[i]+w[L-1-i]>C2)C2=w[i]+w[L-1-i];
 for(let j=0;j<m;j++){
  assert.equal(u[j].reduce((a,b)=>a+b,0n),2n*E);
  for(let i=0;i<m;i++)if(i!==j){assert.ok(u[j][i]<=C2);if(!even){let r=i<j?i:m-i-1;assert.equal(u[j][i],w[r]+w[L-1-r]);}offpad++;}
  // Check current aggregation algebra with nonconstant signed currents:
  let c=rand(9)-7;const J=w.map(()=>c+=rand(3));
  const q=Array(m+1).fill(0),t=Array(m+1).fill(0);
  const va=walk(m,L,j),vb=walk(m,L,m-1-j,true),extra=L-(even?2*m:m);
  for(let r=m-1;r<=extra+1;r++){
   assert.ok((va[r]===j&&vb[r]===j+1)||(va[r]===j+1&&vb[r]===j));windowChecks++;
  }
  for(const v of [walk(m,L,j),walk(m,L,m-1-j,true)]){
   for(let k=0;k<L;k++){q[v[k]]+=J[k];q[v[k+1]]-=J[k];}
   q[v[0]]--;q[v[L]]--;
   for(let k=1;k<L;k++)t[v[k]]+=J[k]-J[k-1];
  }
  const d=-2+J[0]-J[L-1];t[0]+=d;t[m]+=d;
  assert.deepEqual(q,t);charges++;
 }
 profiles++;
 if (m<=17&&2n*E>BigInt(m)*C2){exactMixture(u,E,m);mixtures++;}
}
for(let m=3;m<=21;m+=2)for(let bit=0;bit<=1;bit++){
 const L=bit?4*m:3*m, w=Array.from({length:L},(_,i)=>BigInt(2+(i%4===1)));
 const E=w.reduce((a,b)=>a+b,0n);exactMixture(columns(w,m),E,m);mixtures++;
}
// The separating caterpillar family, tested at exact finite sizes.
for(let m=81;m<=321;m+=2){
 const L=2*m+1,Q=Math.ceil(Math.pow(m,.25));if(Q<4)continue;
 const sel=new Set();
 for(let r=2;r<=m-1;r++){
  if(r%Q===0)sel.add(r);
  if(r%Q===2)sel.add(L+1-r);
 }
 for(const i of sel){assert.ok(!sel.has(i-1)&&!sel.has(i+1)&&!sel.has(L+1-i));}
 const w=Array.from({length:L},(_,i)=>sel.has(i+1)?3n:1n);
 let cap=0n;for(let i=0;i<m-1;i++)if(w[i]+w[L-1-i]>cap)cap=w[i]+w[L-1-i];
 assert.equal(cap,4n);assert.ok(w.reduce((a,b)=>a+b,0n)>=2n*BigInt(m));examples++;
}
console.log({profiles,offpad,mixtures,charges,examples,windowChecks});