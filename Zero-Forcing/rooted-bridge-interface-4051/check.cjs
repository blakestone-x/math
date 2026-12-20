"use strict";
const a=require("node:assert/strict");
function pc(x){let n=0;for(;x;x&=x-1)n++;return n;}
function fills(A,B,forbid=-1){
  let before;
  do{
    before=B;
    for(let i=0;i<A.length;i++)if(i!==forbid && (B>>i&1)){
      const W=A[i]&~B;
      if(W && !(W&(W-1)))B|=W;
    }
  }while(B!==before);
  return B===(1<<A.length)-1;
}
function profile(A){
  const n=A.length, P=Array(n+1).fill(0),R=P.slice(),T=P.slice();
  for(let b=0;b<(1<<n);b++){
    const k=pc(b),ok=fills(A,b);
    if(ok)P[k]++;
    if(fills(A,b,0))R[k]++;
    if(!(b&1)&&!ok&&fills(A,b|1))T[k]++;
  }
  return {A,P,R,T};
}
function check(X,Y){
  const m=X.A.length,n=Y.A.length,A=X.A.concat(Y.A.map(v=>v<<m));
  A[0]|=1<<m;A[m]|=1;
  const pred=Array(m+n+1).fill(0),actual=pred.slice();
  for(let i=0;i<=m;i++)for(let j=0;j<=n;j++)
    pred[i+j]+=X.P[i]*Y.P[j]+X.R[i]*Y.T[j]+X.T[i]*Y.R[j];
  for(let b=0;b<(1<<(m+n));b++)if(fills(A,b))actual[pc(b)]++;
  a.deepEqual(pred,actual);
}
const graphs=[];
for(let n=1;n<=4;n++){
  const E=[];
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);
  for(let h=0;h<1<<E.length;h++){
    const A=Array(n).fill(0);
    for(let e=0;e<E.length;e++)if(h>>e&1){
      const [i,j]=E[e];A[i]|=1<<j;A[j]|=1<<i;
    }
    graphs.push(profile(A));
  }
}
let cases=0;
for(const X of graphs)for(const Y of graphs){check(X,Y);cases++;}
const W=[288,1096,56,134,1284,69,546,1544,529,448,146];
a.equal(pc(W[0]),2);
for(const s of W.slice(1))a.equal(pc(s),3);
let c=1;
while(true){let old=c;for(let i=0;i<W.length;i++)if(c>>i&1)c|=W[i];if(c===old)break;}
a.equal(c,(1<<W.length)-1);
const q=profile(W);
a.equal(q.R[4],21);a.equal(q.T[3],28);
console.log("PASS",cases,"small labeled bridge pairs and the cubic sign obstruction");
