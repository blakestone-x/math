'use strict';
// Exact finite parameter and analytic constant checks for the minimum-degree-six theorem.
// Reproduce: node check.cjs
const assert = require('node:assert/strict');
const D = 10n ** 24n;
const divUp = (a,b) => (a+b-1n)/b;
function logAtanh(n,d){
  // Here 1<=n/d<=2. log(n/d)=2*atanh((n-d)/(n+d)).
  const x = n-d, y = n+d;
  let a=x, b=y, lo=0n, hi=0n;
  for(let j=1;j<=79;j+=2){
    lo+=2n*D*a/(BigInt(j)*b);
    hi+=divUp(2n*D*a,BigInt(j)*b);
    a*=x*x; b*=y*y;
  }
  // Remaining odd denominators are >=81; bound the geometric tail.
  hi+=divUp(2n*D*a*y*y,81n*b*(y*y-x*x));
  return [lo,hi];
}
const log2=logAtanh(2n,1n);
function log(n,d){
  assert(n>0n&&d>0n);
  let z=0n;
  while(n<d){n*=2n;z--;}
  while(n>2n*d){d*=2n;z++;}
  const [l,h]=logAtanh(n,d);
  return z>=0n?[l+z*log2[0],h+z*log2[1]]:[l+z*log2[1],h+z*log2[0]];
}
function xlog(n){return n===0n?[0n,0n]:log(n,1000n).map(x=>x*n);}
for(const r of [457n,498n]){
  // 1000 times the integral; constants linear in xcancel.
  const lo=xlog(498n)[0]-xlog(498n-r)[1]-xlog(543n)[1]+xlog(543n-r)[0]-r*log(57n,100n)[1];
  assert(lo>120n*D);
}
// Matched/unmatched probabilities on the common integer scale 100^7.
const p=57n,Q=100n;
const matched=p*Q**6n-(Q-p)*p**5n*Q-(2n*p-Q)*p**4n*(5n*Q-4n*p)*Q;
const unmatched=p*Q**6n-p**6n*(6n*Q-5n*p);
assert(matched>unmatched);
assert(1000n*(86n*matched+14n*unmatched)>498n*100n*Q**7n);
assert(1000n*456883n<498n*918298n);
assert(4*797<7*457);
assert(4*233*1000<7*457*343);
let checked=0, exceptions=[];
for(let n=7;n<100;n++) for(let s=0;s<n;s++) for(let q=1;q<=n-s;q++){
  const d=q-s;
  if(100*d<=14*n || ((n-d)&1))continue;
  let l=Math.max(1,7-s);
  if(l%2===0)l++;
  if(q*l>n-s)continue;
  checked++;
  let best=n;
  for(let u=1;u<=d;u++){
    const B=BigInt(Math.floor((n-s)*(q-d+u)/q));
    const size=2n**BigInt(u);
    const bound=Number(B*size/(2n*(size-1n)));
    best=Math.min(best,bound);
  }
  if(best>Math.floor(457*n/1000)+1)exceptions.push([n,s,q,d]);
}
assert.equal(checked,21437);
assert.deepEqual(exceptions,[[7,0,1,1]]);
console.log('Passed survival and integral bounds, and 21,437 finite parameter tuples (K7 handled separately).');
