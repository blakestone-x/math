'use strict';
const assert = require('node:assert/strict');
const limit = 16000;
const composite = new Uint8Array(limit + 1);
const primes = [];
for (let j = 2; j <= limit; ++j) if (!composite[j]) {
  primes.push(j);
  for (let k = 2*j; k <= limit; k += j) composite[k] = 1;
}
function pow(a,e,p) {
  let x = 1;
  while (e) {
    if (e%2) x = x*a%p;
    a = a*a%p; e >>= 1;
  }
  return x;
}
let count=0, central=0, checkedEven=0, checkedOdd=0, legendre=0;
for (const p of primes) {
  if (p > 71) break;
  if (p === 2) continue;
  for (let a=2;a<p;++a) for (const P of [p,p*p]) {
    const W=a*P;
    if (W>limit) continue;
    const inside=primes.filter(ell=>2*ell>W && ell<W);
    assert(inside.length);
    const t=[1];
    for(let i=1;i<a;++i)t[i]=t[i-1]*(a-i)*pow(i,p-2,p)%p;
    for(const ell of [inside[0],inside[inside.length>>1],inside.at(-1)]) {
      ++count;
      const lo=W-ell, hi=ell, endpoint=Math.floor(lo/P);
      if(endpoint===Math.floor((hi-1)/P))++central;
      assert(ell>p && ell*ell>W-1);
      for(let j=0;j<W;++j) {
        const v=Math.floor((W-1)/ell)-Math.floor(j/ell)-Math.floor((W-1-j)/ell);
        assert.equal(v,Number(lo<=j && j<hi));
        ++legendre;
      }
      for(let e=0;e<p-1;++e) {
        const even=(e%2===0);
        if (!even && ((a%2===0)||e!==(p-1)/2)) continue;
        const phase=t.map(b=>pow(b,e,p));
        let sum=0;
        for(let j=lo;j<hi;++j)
          sum += (even || (j%P)%2===0 ? 1 : -1)*phase[Math.floor(j/P)];
        const residue=(sum%p+p)%p;
        assert.notEqual(residue,0);
        if(even) {
          assert.equal(residue,2*ell*phase[endpoint]%p);
          ++checkedEven;
        } else ++checkedOdd;
      }
    }
  }
}
assert.deepEqual([count,central,checkedEven,checkedOdd],[2277,362,48663,642]);
console.log(JSON.stringify({count,central,checkedEven,checkedOdd,legendre}));

// Ratio-character sieve: maintain prime exponents of B_center/B_j.
const spf=new Uint16Array(limit+1);
for(const r of primes)for(let k=r;k<=limit;k+=r)if(!spf[k])spf[k]=r;
function gcd(a,b){while(b)[a,b]=[b,a%b];return Math.abs(a);}
let profiles=0, passingProfiles=0, passingPrimes=0, oddProfiles=0, ratios=0;
const uncleared=[];
for(const p of primes) {
  if(p>71)break;
  if(p===2)continue;
  for(let a=2;a<p;++a)for(const P of [p,p*p]){
    const W=a*P,N=W-1;
    if(W>limit)continue;
    ++profiles;
    const options=primes.filter(ell=>2*ell>W&&ell<W);
    let one=false;
    for(const ell of [options[0],options[options.length>>1],options.at(-1)]){
      const low=W-ell;
      const v=new Map();
      function update(x,sgn){
        while(x>1){
          const r=spf[x],n=(v.get(r)||0)+sgn;
          if(n)v.set(r,n);else v.delete(r);
          x/=r;
        }
      }
      let possible=false;
      for(let j=Math.floor(N/2);j>low;--j){
        update(N-j+1,1);update(j,-1);
        let g=0, h=1, inadmissible=false;
        for(const [r,n] of v){
          g=gcd(g,n);
          if(n%2){if ((2*(p-1))%r===0) h*=r; else inadmissible=true;}
          if(g===1 && inadmissible)break;
        }
        assert.equal(g,1);
        ++ratios;
        const discr=h%4===1?h:4*h;
        if(!inadmissible && (2*(p-1))%discr===0)possible=true;
      }
      if(!possible){++passingPrimes;one=true;}
    }
    if(one){++passingProfiles;if(a%2)++oddProfiles;}
    else{assert.equal(a%2,0);uncleared.push([a,p,P]);}
  }
}
assert.deepEqual([profiles,passingProfiles,passingPrimes],[759,753,2259]);
console.log(JSON.stringify({profiles,passingProfiles,passingPrimes,oddProfiles,ratios,uncleared}));
