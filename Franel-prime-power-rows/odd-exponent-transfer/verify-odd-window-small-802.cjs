'use strict';
const assert=require('node:assert/strict');
const X=89693, limit=3*X+20, composite=new Uint8Array(limit+1), primes=[];
for(let p=2;p<=limit;p++)if(!composite[p]){
 primes.push(p);for(let q=p*p;q<=limit;q+=p)composite[q]=1;
}
function pow(n,e,p){let r=1;for(;e;e>>=1,n=n*n%p)if(e&1)r=r*n%p;return r;}
function nextprime(x){let a=0,b=primes.length;while(a<b){const m=(a+b)>>1;if(primes[m]<=x)a=m+1;else b=m;}return primes[a];}
let profiles=0, windows=0;
const misses=[];
for(let a=3;a<=599;++a){
 for(const p of primes){
  if(p<=a)continue;
  if((a-1)*p/2>=X)break;
  for(let P=p;(a-1)*P/2<X;P*=p){
   const W=a*P,b=a>>1;
   const L=(a%2)?[[W/2,(a+1)*P/2]]
    :(b%2)?[[(a-1)*P,W],[(b-1/2)*P,b*P]]
    :[[b*P,(b+1)*P]];
   if(!L.some(([x])=>x<X))continue;
   ++profiles;
   for(const [x,y] of L)if(x<X){
    ++windows;assert(y<=limit);
    if(nextprime(x)>=y)misses.push([a,p,P,x,y]);
   }
  }
 }
}
assert.deepEqual(misses,[[3,5,5,7.5,10],[45,59,59,1327.5,1357],[46,59,59,1327.5,1357]]);
assert.equal(profiles,108683);assert.equal(windows,121354);
let oddChecks=0;
for(const [a,p,P,ell] of [[45,59,59,919],[46,59,59,907]]){
 const N=a*P-1, cnt=Array(a).fill(0), T=[1];
 assert(!composite[ell]&&ell*ell>N&&ell>a-1&&(p-1)%ell&&ell!==2&&ell!==p);
 for(let j=0;j<=N;++j){
  const v=Math.floor(N/ell)-Math.floor(j/ell)-Math.floor((N-j)/ell);
  assert(v===0||v===1);
  if(v)cnt[Math.floor(j/P)]+=j%P%2?-1:1;
 }
 for(let j=1;j<a;++j)T.push(T.at(-1)*(a-j)*pow(j,p-2,p)%p);
 for(let e=1;e<p-1;e+=2){
  assert.notEqual(cnt.reduce((s,c,j)=>s+c*pow(T[j],e,p),0)%p||0,0);
  ++oddChecks;
 }
}
console.log(JSON.stringify({profiles,windows,misses,oddChecks}));
