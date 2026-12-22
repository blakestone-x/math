// Exact q=12, e=3 catalecticant rank certificate for >=9 distinct rational roots.
// All calculations mod 8 or mod 2 use small integers, no floating-point arithmetic.
"use strict";
const assert = require('node:assert/strict');
const M=8, n=12, P=[];
for(let a=0;a<M;a++) P.push([1,a]);
for(let a=0;a<M;a+=2) P.push([a,1]);
const type=([a,b]) => a%2===0 ? 0 : b%2===0 ? 1 : 2;
const counts=[1,1,1], roots=[P[0],P[1],P[M]];
function poly(xs) {
  return xs.reduce((a,[u,v])=>{
    const b=new Array(a.length+1).fill(0);
    for(let j=0;j<a.length;j++){
      b[j]=(b[j]+u*a[j])%M;
      b[j+1]=(b[j+1]+v*a[j])%M;
    }
    return b;
  },[1]);
}
const seen=new Set();
function rec(start,rem,arr){
  if(!rem){seen.add(poly(roots.concat(arr)).join(','));return;}
  for(let j=start;j<P.length;j++){
    const t=type(P[j]);
    if(counts[t]>=4)continue;
    counts[t]++;
    rec(j,rem-1,arr.concat([P[j]]));
    counts[t]--;
  }
}
rec(0,6,[]);
assert.equal(seen.size,1560);
const residues=[];
for(let z=0;z<M**4;z++){
  const a=[];let zz=z;
  for(let i=0;i<4;i++){a.push(zz%M);zz=Math.floor(zz/M);}
  // Each primitive residual can be normalized by an odd unit modulo 8.
  if(a.find(x=>x%2)===1)residues.push(a);
}
assert.equal(residues.length,960);
const C=[1,12,66,220,495,792,924,792,495,220,66,12,1];
const V=C.map(x=>{let z=0;while(x%2===0){z++;x/=2;}return z;});
assert.deepEqual(V,[0,2,1,2,0,3,2,3,0,2,1,2,0]);
function inv(a,m){for(let i=1;i<m;i+=2)if(a*i%m===1)return i;throw Error('nonunit');}
// Rank lower bound by exact elimination over 2-adic integer residues.
// At each nonunit residual block, divide every entry and modulus by two.
function rank8(A){
  let m=M,cols=A[0].length;
  for(let i=0;i<4;i++){
    let found=false;
    while(!found&&m>1){
      outer:for(let a=i;a<4;a++)for(let b=i;b<cols;b++)if(A[a][b]%2){
        [A[a],A[i]]=[A[i],A[a]];
        for(const row of A)[row[b],row[i]]=[row[i],row[b]];
        found=true;break outer;
      }
      if(!found){m/=2;for(let a=i;a<4;a++)for(let b=i;b<cols;b++)A[a][b]/=2;}
    }
    if(!found)return i;
    for(let a=i+1;a<4;a++){
      const f=A[a][i]*inv(A[i][i],m)%m;
      for(let b=i;b<cols;b++)A[a][b]=(A[a][b]-f*A[i][b]+m*m)%m;
    }
  }
  return 4;
}
function rank2(h){
  const r=Array.from({length:4},(_,i)=>h.slice(i,i+10).reduce((s,x,j)=>s+(x<<j),0));
  let p=0;
  for(let j=0;j<10;j++){
    const i=r.findIndex((x,z)=>z>=p&&(x&(1<<j)));
    if(i<0)continue;
    [r[i],r[p]]=[r[p],r[i]];
    for(let k=p+1;k<4;k++)if(r[k]&(1<<j))r[k]^=r[p];
    p++;
  }
  return p;
}
const hist=[0,0,0,0,0], patterns=new Set();
for(const key of seen){
  const f=key.split(',').map(Number);
  for(const a of residues){
    const y=new Array(n+1).fill(0);
    for(let i=0;i<=9;i++)for(let j=0;j<4;j++)y[i+j]=(y[i+j]+f[i]*a[j])%M;
    const h=y.map((x,j)=>x*(2**(3-V[j]))*inv(C[j]/2**V[j]%M,M)%M);
    const A=Array.from({length:4},(_,i)=>h.slice(i,i+10));
    const k=rank8(A);hist[k]++;
    if(k!==4){
      assert.equal(k,0);
      assert(h.every(x=>x===0));
      assert(y.every((x,j)=>x%2**V[j]===0));
      patterns.add(y.join(','));
    }
  }
}
assert.deepEqual(hist,[1248,0,0,0,1496352]);
assert.equal(patterns.size,168);
let lifts=0;
for(const key of patterns){
  const y=key.split(',').map(Number);
  for(const a of [0,1])for(const b of [0,1]){
    // The normalized Hankel coefficients h_j=F_j/binom(12,j) are all
    // 2-adic integers. Modulo 2, only valuation-3 indices 5 and 7 need
    // unknown bits beyond mod 8. Enumerate both independently.
    const h=y.map((x,j)=>(x>>V[j])&1);
    h[5]=a;h[7]=b;
    assert.equal(rank2(h),4);
    lifts++;
  }
}
assert.equal(lifts,672);
console.log({polynomials:seen.size,residuals:residues.length,hist,exceptionPatterns:patterns.size,lifts});
console.log('PASS: every degree-12 form with nine distinct rational linear factors has catalecticant rank four at order three.');

