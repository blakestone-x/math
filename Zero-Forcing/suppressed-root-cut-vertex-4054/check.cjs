"use strict";
const assert=require("node:assert/strict");
function pc(x){let n=0;for(;x;x&=x-1)n++;return n;}
function succeeds(A,B,forbid=-1){
  let prev;
  do{prev=B;for(let i=0;i<A.length;i++)if(i!==forbid&&(B>>i&1)){
    const W=A[i]&~B;if(W&&!(W&(W-1)))B|=W;
  }}while(B!==prev);
  return B===(1<<A.length)-1;
}
function poly(A,forbid=-1){
  const a=Array(A.length+1).fill(0);
  for(let i=0;i<(1<<A.length);i++)if(succeeds(A,i,forbid))a[pc(i)]++;
  return a;
}
const rmRoot=A=>A.slice(1).map(x=>x>>1);
function check(A,B){
  const m=A.length,n=B.length;
  const G=A.concat(B.map(a=>a<<m));G[0]|=1<<m;G[m]|=1;
  const Ra=poly(A,0), Pb=poly(B),Rb=poly(B,0), Pa=poly(rmRoot(A));
  const ans=Array(m+n+1).fill(0);
  for(let i=0;i<=m;i++)for(let j=0;j<=n;j++){
    ans[i+j]+=Ra[i]*(Pb[j]-Rb[j])+((Pa[i]||0)+(Pa[i-1]||0))*Rb[j];
  }
  assert.deepEqual(ans,poly(G,0));
}
const all=[];
for(let n=1;n<=4;n++){
  const E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);
  for(let m=0;m<1<<E.length;m++){
    const A=Array(n).fill(0);
    for(let e=0;e<E.length;e++)if(m>>e&1){const[i,j]=E[e];A[i]|=1<<j;A[j]|=1<<i;}
    all.push(A);
  }
}
let pairs=0;
for(const A of all)for(const B of all){check(A,B);pairs++;}
function path(n){return Array.from({length:n},(_,i)=>(i>0?1<<(i-1):0)|(i+1<n?1<<(i+1):0));}
let positions=0;
for(let n=1;n<=12;n++){
  const P=path(n), best=poly(P,0);
  for(let a=0;a<n;a++){
    assert(poly(P,a).every((v,k)=>v<=best[k]));positions++;
  }
}
console.log("PASS",pairs,"labeled bridge pairs including disconnected stand-alone sides;",positions,"path-root positions");

function amalgam(A,B){
  const m=A.length,n=B.length;
  const lift=b=> ((b&~1)<<(m-1))|(b&1);
  const G=A.concat(B.slice(1).map(lift));
  G[0]|=lift(B[0]);
  const P=poly(rmRoot(A)),Q=poly(rmRoot(B)),R=poly(A,0),S=poly(B,0);
  const Ta=R.map((v,k)=>(P[k]||0)+(P[k-1]||0)-v);
  const Tb=S.map((v,k)=>(Q[k]||0)+(Q[k-1]||0)-v);
  const ans=Array(m+n).fill(0);
  for(let i=0;i<=m-1;i++)for(let j=0;j<=n-1;j++){
    ans[i+j]+=P[i]*Q[j];ans[i+j+1]+=P[i]*Q[j];
  }
  for(let i=0;i<=m;i++)for(let j=0;j<=n;j++)if(Ta[i]&&Tb[j])ans[i+j]-=Ta[i]*Tb[j];
  assert.deepEqual(ans,poly(G,0));
}
let am=0;
for(const A of all)for(const B of all){amalgam(A,B);am++;}
console.log("PASS",am,"root-suppressed one-vertex sums");
