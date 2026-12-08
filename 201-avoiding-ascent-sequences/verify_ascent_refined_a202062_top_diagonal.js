'use strict';
const assert = require('node:assert/strict');

function choose(n,k) {
  if (k<0 || k>n) return 0n;
  k=Math.min(k,n-k);
  let u=1n;
  for(let j=1;j<=k;j++)u=u*BigInt(n-k+j)/BigInt(j);
  return u;
}
const cat=n=>choose(2*n,n)-choose(2*n,n+1);
function reflected(n,a,b){
  return choose(2*n,n+(b-a)/2)-choose(2*n,n+(b+a+2)/2);
}
function dyckDet(n){
  const h=reflected(n,0,0)*reflected(n,2,2)-reflected(n,0,2)*reflected(n,2,0);
  assert.equal(h,cat(n)*cat(n+2)-cat(n+1)**2n);
  return h;
}
function cumulativeDP(n){
  const table=()=>Array.from({length:n+1},()=>Array(n+1).fill(0n));
  let A=table(); A[0][0]=1n;
  for(let i=1;i<=n;i++){
    const B=table();
    for(let d=0;d<=i;d++)for(let j=d;j<=i;j++)
      for(let e=0;e<=Math.min(d,i-1);e++)for(let u=e;u<=Math.min(j,i-1);u++)
        B[d][j]+=A[e][u];
    A=B;
  }
  return A[n][n];
}
function literal(kMax,nMax,primitive) {
  const W=[0], tally=Array.from({length:kMax+1},()=>Array(nMax+1).fill(0n));
  tally[0][0]=1n;
  function go(k){
    const n=W.length, a=W[n-1];
    tally[k][n]++;
    if(n===nMax)return;
    for(let x=0;x<=k+1;x++){
      if(primitive && x===a)continue;
      const b=k+(a<x?1:0);
      if(b>kMax)continue;
      let ok=true;
      for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(W[j]<x&&x<W[i])ok=false;
      if(!ok)continue;
      W.push(x);go(b);W.pop();
    }
  }
  go(0);return tally;
}
function topFromLiteral(row) {
  const n=row.findLastIndex(x=>x!==0n);
  return [n,row[n]];
}
function topTree(kMax) {
  const M=Array.from({length:kMax+1},()=>new Map());
  function add(k,a,s,h,l,f){
    if(k>kMax)return;
    assert(a<=k && 1<=s && s<=k+1);
    const q=[a,s,h].join(), old=M[k].get(q);
    if(!old || l>old[0])M[k].set(q,[l,f]);
    else if(l===old[0])M[k].set(q,[l,old[1]+f]);
  }
  add(0,0,1,1,1,1n);
  const result=[];
  for(let k=0;k<=kMax;k++){
    let lMax=0,ct=0n;
    // The only ascent-free moves from a primitive state are high-to-low,
    // which may preserve a, or low-to-low, which strictly decrease it.
    for(let a=k;a>=0;a--)for(const h of [1,0])for(let s=1;s<=k+1;s++){
      const p=M[k].get([a,s,h].join());
      if(!p)continue;
      const [l,f]=p;
      if(l>lMax){lMax=l;ct=f;}else if(l===lMax)ct+=f;
      for(let i=1;i<=a-(1-h);i++)add(k,i,s,0,l+1,f);
      if(!h)add(k+1,a,s+1,1,l+1,f);
      for(let j=1;j<=s;j++)add(k+1,a+j,s+1-j,1,l+1,f);
    }
    result.push([lMax,ct]);
  }
  return result;
}

const K=28, literalK=5, small=literal(literalK,3*literalK,true);
const large=topTree(K);
assert.deepEqual(large[0],[1,1n]);
for(let k=1;k<=K;k++){
  const n=k-1, det=dyckDet(n);
  assert.deepEqual(large[k],[3*k,det]);
  if(k<=literalK)assert.deepEqual(topFromLiteral(small[k]),[3*k,det]);
  if(n<=16)assert.equal(cumulativeDP(n),det);
}
const raw=literal(4,8,false);
for(let k=0;k<=4;k++)for(let n=1;n<=8;n++){
  let s=0n;
  for(let l=1;l<=n;l++)s+=small[k][l]*choose(n-1,l-1);
  assert.equal(raw[k][n],s);
}
assert.deepEqual(large.slice(1,11).map(t=>t[1]),[1n,1n,3n,14n,84n,594n,4719n,40898n,379236n,3711916n]);
console.log('Literal primitive maxima: k=1..5; tree maxima and determinant: k=1..28; cumulative Dyck audit: n=0..16.');
console.log('Direct run blowups: n=1..8, k=0..4; top counts:',large.slice(1,11).map(t=>String(t[1])).join(', '));
