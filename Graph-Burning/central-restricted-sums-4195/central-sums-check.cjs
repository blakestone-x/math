'use strict';
const assert=require('node:assert/strict');
let state=220325;
function rnd(n){state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n;}
const sum=A=>A.reduce((x,y)=>x+y,0);
const range=n=>Array.from({length:n},(_,j)=>j+1);
function support(A,q){
  const dp=Array(q+1).fill(0n);dp[0]=1n;
  for(const a of A)for(let j=q;j>=1;j--)dp[j]|=dp[j-1]<<BigInt(a);
  return dp[q];
}
function covered(bits,L,U) {
  if(L>U)return 0;
  const mask=(1n<<BigInt(U-L+1))-1n;
  assert.equal((bits>>BigInt(L))&mask,mask);
  return U-L+1;
}
let gapChecks=0,centralChecks=0,denseCases=0,anchorIntervals=0,sharp=0;
for(let n=3;n<=15;n++)for(let mask=0;mask<(1<<n);mask+=7){
  const A=range(n).filter(i=>!((mask>>(i-1))&1));
  for(let q=1;q<=Math.floor(A.length/2);q++){
    const L=sum(A.slice(0,q)),U=sum(A.slice(-q)),s=support(A,q);let prev=L;
    for(let z=L+1;z<=U;z++)if((s>>BigInt(z))&1n){assert(z-prev<=n-A.length+1);gapChecks++;prev=z;}
  }
}
function anch(n,B,q,H,r) {
  const A=range(n).filter(x=>!B.has(x)), cut=A[q-1], W=16*(H+r);
  const used=new Set(), low=[], high=[];
  for(let j=0;j<r;j++){
    const d=2**j;let found=false;
    for(let x=cut+1;x+d<=cut+W;x++){
      const y=x+d;
      if([x-1,x,x+1,y-1,y,y+1].some(z=>B.has(z)||used.has(z)))continue;
      low.push(x);high.push(y);used.add(x);used.add(y);found=true;break;
    }
    assert(found);
  }
  const T=A.filter(a=>!used.has(a)),k=q-r;
  for(let i=1;i<T.length;i++)assert(T[i]-T[i-1]<=H+1);
  const L=sum(T.slice(0,k))+sum(low), U=sum(T.slice(-k))+sum(high);
  assert(L<=sum(A.slice(0,q))+34*H*r);
  assert(U>=sum(A.slice(-q))-r*n);
  return [L,U];
}
for(const h of [0,1,3,6,10,16])for(let trial=0;trial<3;trial++){
  const H=Math.max(h,2),r=Math.ceil(Math.log2(H+1)),n=68*(H+r)+trial;
  const B=new Set();
  while(B.size<h)B.add(trial===0?25+B.size:1+rnd(n));
  const A=range(n).filter(x=>!B.has(x));
  for(const q of [2,5*r-1,5*r,5*r+3]){
    const L=sum(A.slice(0,q)),U=sum(A.slice(-q)),s=support(A,q),C=34*H*r;
    centralChecks+=covered(s,L+C,U-C);denseCases++;
    if(q>=5*r){
      const P=anch(n,B,q,H,r), Q0=anch(n,new Set([...B].map(x=>n+1-x)),q,H,r);
      const Q=[q*(n+1)-Q0[1],q*(n+1)-Q0[0]];
      assert(P[1]>=Q[0]&&Q[1]>=P[0]);
      centralChecks+=covered(s,...P)+covered(s,...Q);anchorIntervals+=2;
    }
  }
}
for(let k=2;k<=64;k++){
  const A=range(4*k).filter(x=>x%2===0),L=sum(A.slice(0,k)),U=sum(A.slice(-k));
  const mid=Math.floor((L+U)/2),odd=mid%2===0?mid+1:mid;
  assert(Math.min(odd-L,U-odd)>=k*k-1);
  assert(A.every(x=>(x&1)===0));sharp++;
}
console.log({gapChecks,centralChecks,denseCases,anchorIntervals,sharp});
