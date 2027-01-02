// Exact diagnostic for BKS half-overlap two-occurrence extremum.
// Node.js, no dependencies. Independent balanced rank-word enumeration.
'use strict';
const assert = require('node:assert/strict');
function binom(n,k) {
  k=Math.min(k,n-k);
  let x=1n;
  for(let i=1;i<=k;i++) x=x*BigInt(n-i+1)/BigInt(i);
  return x;
}
const expected=[1n,2n,4n,9n,18n,54n,120n,324n,900n,2400n];
let visits=0, checks=0;
for(let m=1;m<=expected.length;m++){
  let best=0n, count=0;
  function visit(w,p,s){
    if(p<m) visit(w+'P',p+1,s);
    if(s<m) visit(w+'S',p,s+1);
    if(p!==m||s!==m)return;
    count++;visits++;
    // Derive each cumulative rank count directly from the finished word.
    const pp=[],ss=[];
    for(let k=0;k<w.length;k++) (w[k]==='P'?pp:ss).push(k);
    const A=ss.map(x=>pp.filter(y=>y<x).length).concat(m);
    const B=pp.map(x=>ss.filter(y=>y<x).length).concat(m);
    let ap=0,bp=0,dp=0,c=1n;
    for(let i=0;i<=m;i++){
      const a=A[i]-ap,b=B[i]-bp,d=A[i]-B[i];
      assert(a>=0&&b>=0);
      assert(a+b<=Math.abs(d)+Math.abs(dp), 'rank imbalance');
      c*=binom(a+b,a);
      ap=A[i];bp=B[i];dp=d;checks++;
    }
    assert.equal(dp,0);
    if(c>best)best=c;
  }
  visit('',0,0);
  assert.equal(BigInt(count),binom(2*m,m));
  assert.equal(best,expected[m-1]);
  console.log(m,count,String(best));
}
console.log('PASS',visits,'balanced words',checks,'rank inequalities');
