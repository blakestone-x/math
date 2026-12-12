'use strict';
const assert = require('node:assert/strict');
const P_MAX=997, ROW_MAX=1000000;
const spf=new Uint32Array(ROW_MAX+1), primes=[];
for(let p=2;p<=ROW_MAX;p++) if(!spf[p]){
 primes.push(p);
 if(p*p<=ROW_MAX)for(let j=p*p;j<=ROW_MAX;j+=p)if(!spf[j])spf[j]=p;
}
function find(x){let a=0,b=primes.length;while(a<b){const h=(a+b)>>1;if(primes[h]<=x)a=h+1;else b=h;}return a;}
function gcd(a,b){while(b)[a,b]=[b,a%b];return Math.abs(a);}
function modpow(a,n,p){let r=1;for(;n;n>>=1,a=a*a%p)if(n&1)r=r*a%p;return r;}
function sym(p,a,P,ell) {
 const W=a*P,N=W-1, H=N>>1,lower=W-ell, vals=new Map(),compatible=[];
 let ratios=0,extra=0;
 function update(n,s){
  while(n>1){const p=spf[n]||n, v=(vals.get(p)||0)+s;if(v)vals.set(p,v);else vals.delete(p);n/=p;}
 }
 for(let j=H;j>lower;j--){
  update(N-j+1,1);update(j,-1);
  let g=0, f=1, out=false;
  for(const [r,v] of vals) {
   g=gcd(g,v);
   if(v%2){if((2*(p-1))%r)out=true;else f*=r;}
   if(g===1&&out)break;
  }
  if(g!==1)++extra;
  const disc=f%4===1?f:4*f;
  if(!out && (2*(p-1))%disc===0) compatible.push(j-1);
  ++ratios;
 }
 return {ratios,extra,compatible,H,N,lower};
}
function residues(p,a,P,z,all){
 const r=[1];
 for(let i=1;i<a;i++)r.push(r.at(-1)*(a-i)*modpow(i,p-2,p)%p);
 function phase(j){return (j%P)%2?p-r[Math.floor(j/P)]:r[Math.floor(j/P)];}
 const multiplicity=z.N%2?2:1;
 const from=all?Array.from({length:z.H-z.lower},(_,k)=>z.H-1-k):z.compatible;
 const tally=new Map([[phase(z.H),multiplicity]]);
 for(const j of from){const v=phase(j);tally.set(v,(tally.get(v)||0)+2);}
 return Array.from({length:(p-1)/2},(_,k)=>2*k+1).filter(e=>{
  let s=0;for(const [v,c] of tally)s=(s+c*modpow(v,e,p))%p;
  return s===0;
 });
}
let fallback=0, fallbackPrimes=0;
let profiles=0, profilesMore2=0, ratios=0, unsafeRatios=0, direct2=0, byCenter=0, byAlternatePrime=0, clearedOdd=0;
const bGt2=[], open=[], coveredProfilesByPrimePower={};
for(const p of primes) {
 if(p>P_MAX)break;
 if(p===2)continue;
 for(let P=p,q=1;P*2<=ROW_MAX;P*=p,++q)for(let a=2;a<p&&a*P<=ROW_MAX;++a){
  ++profiles;
  coveredProfilesByPrimePower[q]=(coveredProfilesByPrimePower[q]||0)+1;
  const W=a*P, initial=find(W/2);
  const z=sym(p,a,P,primes[initial]);
  ratios+=z.ratios;unsafeRatios+=z.extra;
  if(z.extra){++profilesMore2;bGt2.push([a,p,q,z.extra]);}
  if(!z.compatible.length){++direct2;clearedOdd+=(p-1)/2;continue;}
  let res=residues(p,a,P,z,false);
  // The total valuation-one coefficient reduces to sums of Lucas phases,
  // whether or not the same-character projection vanished.
  if(res.length){
   let todo=new Set(residues(p,a,P,z,true));res=res.filter(e=>todo.has(e));
  }
  if(!res.length){++byCenter;clearedOdd+=(p-1)/2;continue;}
  // Try more short carries only where the first upper-half prime is inconclusive.
  for(let t=initial+1;t<initial+16 && primes[t]<W && res.length;++t){
   const zz=sym(p,a,P,primes[t]);
   const c=new Set(residues(p,a,P,zz,false));
   const u=new Set(residues(p,a,P,zz,true));
   res=res.filter(e=>c.has(e)&&u.has(e));
  }
  if(!res.length)++byAlternatePrime;
  else {
   const start= Math.max(a*(P/p)-1,Math.floor(Math.sqrt(W-1)));
   const T=[1];for(let i=1;i<a;i++)T.push(T.at(-1)*(a-i)*modpow(i,p-2,p)%p);
   for(let v=find(start);primes[v]<W&&res.length;v++){
    const ell=primes[v];
    if(ell===2 || ell===p || (p-1)%ell===0)continue;
    ++fallbackPrimes;
    const coeff=new Map(), top=Math.floor((W-1)/ell);
    for(let j=0;j<W;j++) if(top-Math.floor(j/ell)-Math.floor((W-1-j)/ell)===1){
     const x=T[Math.floor(j/P)], k=(j%P)%2?p-x:x;
     coeff.set(k,(coeff.get(k)||0)+1);
    }
    res=res.filter(e=>{
      let s=0;for(const [x,c] of coeff)s=(s+c*modpow(x,e,p))%p;
      return s===0;
    });
   }
   if(!res.length)++fallback;else open.push([a,p,q,res]);
  }
  clearedOdd+=(p-1)/2-res.length;
 }
}
assert.equal(profiles,78571);assert.equal(ratios,656201);assert.equal(clearedOdd,24736925);assert.deepEqual(open,[]);assert.deepEqual(bGt2,[]);
console.log(JSON.stringify({profiles,coveredProfilesByPrimePower,profilesMore2,ratios,unsafeRatios,direct2,byCenter,byAlternatePrime,fallback,fallbackPrimes,clearedOdd,bGt2,open}));
