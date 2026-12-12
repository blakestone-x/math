'use strict';
const assert=require('node:assert/strict');
const max=12000, comp=new Uint8Array(max+1), primes=[];
for(let k=2;k<=max;k++)if(!comp[k]){
 primes.push(k);
 for(let j=k*k;j<=max;j+=k)comp[j]=1;
}
function pow(x,e,p){let t=1;for(;e;e>>=1,x=x*x%p)if(e&1)t=t*x%p;return t;}
let cases=0, entries=0, residues=0;
for(const p of primes){
 if(p>41)break;
 if(p===2)continue;
 for(let a=3;a<p;a++)for(let P=p;a*P<=max;P*=p){
  const W=a*P,b=a>>1,t=[1];
  for(let i=1;i<a;i++)t.push(t.at(-1)*(a-i)*pow(i,p-2,p)%p);
  const windows=a%2 ? [[W/2,(a+1)*P/2,'odd-a']]
    : b%2 ? [[(a-1)*P,W,'outer'],[(b-1/2)*P,b*P,'lower']]
    : [[b*P,(b+1)*P,'two-central']];
  for(const [lo,hi,mode] of windows)for(const ell of primes){
   if(ell>=hi)break;
   if(ell<=lo)continue;
   assert(ell%2 && ell!==p && (p-1)%ell && ell>a*P/p-1 && ell*ell>W-1);
   ++cases;
   const c=Array(a).fill(0);
   for(let j=0;j<W;j++){
    const v=Math.floor((W-1)/ell)-Math.floor(j/ell)-Math.floor((W-1-j)/ell);
    assert(v===0 || v===1);++entries;
    if(v)c[Math.floor(j/P)]+=j%P%2?-1:1;
   }
   for(let e=1;e<p-1;e+=2){
    const phase=t.map(x=>pow(x,e,p));
    const C=phase.reduce((l,r)=>l+r,0);
    const expectation=mode==='odd-a'?((W-ell)%P%2?-1:1)*phase[b]
      :mode==='outer'?C-2:mode==='lower'?C:2*phase[b];
    const found=c.reduce((s,n,i)=>s+n*phase[i],0);
    assert.equal((found-expectation)%p || 0,0);
    ++residues;
   }
  }
 }
}
console.log(JSON.stringify({cases,entries,residues}));
