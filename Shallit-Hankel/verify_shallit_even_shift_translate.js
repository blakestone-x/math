#!/usr/bin/env node
'use strict';

function paperfold(n) {
  if (n % 2 === 0) return 1 - 2 * ((n / 2) % 2);
  return paperfold((n - 1) / 2);
}
function c(n) {
  const j = Math.floor(n / 2);
  const sign = 1 - 2 * (j % 2);
  return n % 2 === 0 ? sign : sign * (paperfold(j + 1) + paperfold(j + 2)) / 2;
}

// Fraction-free Bareiss elimination with exact arbitrary-size arithmetic.
function det(a){
 a=a.map(r=>r.slice()); let s=1n,old=1n;
 for(let j=0;j+1<a.length;j++){
  let k=j;while(k<a.length&&!a[k][j])k++;if(k===a.length)return 0n;
  if(k!==j){[a[k],a[j]]=[a[j],a[k]];s=-s;}
  const p=a[j][j];
  for(let i=j+1;i<a.length;i++)for(let l=j+1;l<a.length;l++)a[i][l]=(p*a[i][l]-a[i][j]*a[j][l])/old;
  for(let i=j+1;i<a.length;i++)a[i][j]=0n;
  old=p;
 }
 return a.length?s*a.at(-1).at(-1):1n;
}


function check(ok,msg) { if(!ok) throw Error(msg); }
function matrix(w,s,r) {
  return Array.from({length:r},(_,i)=>Array.from({length:r},(_,j)=>w[s+i+j]));
}
function H(w,s,r) { return det(matrix(w,s,r)); }
function valuation(x,p) {
  if(!x) return Infinity;
  let r=0;
  while(x%p===0n) { x/=p;r++; }
  return r;
}
const w=Array.from({length:600},(_,i)=>BigInt(c(i)));
const pagoda=Array.from({length:320},(_,j)=>
  BigInt((paperfold(j)-paperfold(j+2))/2));
const diff2=w.slice(2).map((x,i)=>x-2n*w[i+1]+w[i]);
const primes=[3n,7n,11n], testOffsets=[3n,-3n,27n,7n,343n,11n];
const shifted=testOffsets.map(A=>w.map(z=>z+A));
let tested=0, oldZeros=0, lifted=0, slopeChecks=0,trials=0,evenOrder=0;
for(let s=0;s<=448;s+=2) for(let r=1;r<=23;r++) {
  tested++;
  const D=H(w,s,r), E=H(diff2,s,r-1), k=s/2, m=(r-1)/2;
  if(r%2===0) {
    evenOrder++;
    for(const p of primes) check(D%p!==0n,"Even order failure.");
  } else {
    const h=H(pagoda,k+1,m);
    check(D===((-1n)**BigInt(k+m))*h*h,"Signed square identity failed.");
    if(D && E) for(const p of primes) {
      if(valuation(E,p)<valuation(D,p))
        check((valuation(D,p)-valuation(E,p))%2===0,"Odd negative pole valuation.");
    }
    if(r%4===1) check(D%3n!==0n,"Unexpected Pagoda even-order zero.");
    if(!D) {
      oldZeros++;
      const B=matrix(pagoda,k+1,m);
      // The final cofactor row generates the kernel, because m is odd here
      // and the leading Pagoda minor of even size m-1 is nonzero modulo 3.
      const hold=B.slice(0,-1);
      const v=Array.from({length:m},(_,j)=>
        ((-1n)**BigInt(j))*det(hold.map(row=>row.filter((_,t)=>t!==j))));
      check(v.some(x=>x!==0n),"Kernel witness vanished.");
      check(B.every(row=>row.reduce((a,x,j)=>a+x*v[j],0n)===0n),"Bad kernel witness.");
      const value=v.reduce((a,x,j)=>a+((-1n)**BigInt(j))*x,0n);
      check((value===0n)===(E===0n),"Pagoda kernel test mismatch.");
      if(E) lifted++;
    }
  }
  for(let i=0;i<testOffsets.length;i++) {
    const A=testOffsets[i], result=D+A*E;
    trials++;
    check((result===0n)===(D===0n&&E===0n),"Translate criterion failed.");
    if(s%28===0 || r<=3) {
      slopeChecks++;
      check(result===H(shifted[i],s,r),"Affine slope mismatch.");
    }
  }
}
console.log(JSON.stringify({tested,evenOrder,oldZeros,lifted,trials,slopeChecks}));
