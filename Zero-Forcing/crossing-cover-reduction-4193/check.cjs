'use strict';
const assert=require('node:assert/strict');
const Qn=91n,Qd=100n;
for(const [m,c,guardNum,guardDen,alpha] of [[400n,20n,129n,10n,3058n],[410n,25n,1363n,100n,2952n]]){
  // m/1000, c/10, e/n = (1596*10+c*m)/10000.
  const dn=2n*Qn*(15960n+c*m),dd=10n*Qd*m;
  assert((dn+2n*dd)*guardDen>guardNum*dd);
  assert(m*Qn*dd*100000n>alpha*1000n*Qd*(dn+dd));
  assert(guardNum**alpha*50000n**100000n>guardDen**alpha*53981n**100000n);
}
assert(266n**266n*16n**16n*50000n**500n<32n**32n*250n**250n*53981n**500n);
assert(936n*47n>910n*48n);
for(let n=7;n<=45;n+=2)assert(250*(Math.floor(n/2)-1)<=117*n);
for(let i=0;i<=80;i++)for(let l=0;l<=80;l++)assert(2*(l+4*Math.min(i,l))<=5*(i+l));
console.log('Cut-cover reduction: all exact entropy and finite-scope guards passed.');
