'use strict';
const start=Date.now(),A=[7n,1n],alpha=[769n,128n],beta=[127n,128n],p=7n,dH=769n,dS=127n,dU=448n;
function abs(x){return x<0n?-x:x;}function gcd(a,b){a=abs(a);b=abs(b);while(b){let r=a%b;a=b;b=r;}return a;}
function Q(a,b=1n){if(b<=0n)throw Error('den');const g=gcd(a,b);return [a/g,b/g];}
const add=([a,b],[c,d])=>Q(a*d+b*c,b*d),sub=([a,b],[c,d])=>Q(a*d-b*c,b*d),mul=([a,b],[c,d])=>Q(a*c,b*d),dv=([a,b],[c,d])=>Q(a*d,b*c);
const L=p=>Q(p,p-1n),cmp=([a,b],[c,d])=>a*d-b*c,fl=([a,b])=>a/b,cl=([a,b])=>(a+b-1n)/b;
function loc(p,e){const X=p**e,U=(e+1n)*X,S=(p*X-1n)/(p-1n);return [(p*U-S)/(p-1n),S,U];}
function mp(p,e,m){let x=1n;p%=m;while(e){if(e&1n)x=x*p%m;p=p*p%m;e>>=1n;}return x;}
function modq(r,d,q,H,S){
 const z=r%q;if(z===0n)return false;
 if(z===1n)return(H*(d+1n)*(d+2n)/2n+S*(d+1n))%q===0n;
 const w=z-1n,y=mp(z,d+1n,q);
 return(H*(((d+1n)*w-1n)*y+1n)+S*(y-1n)*w)%q===0n;
}
function modr(r,c,q,H,S){
 const X=mp(q,c,r),w=q-1n;
 return(H*(q*(w*(c+1n)-1n)*X+1n)+S*w*(q*X-1n))%r===0n;
}
function lastQ(T){
 const yes=q=>cmp(mul(T,mul(L(q),L(q))),A)>0n;
 let lo=11n,hi=11n;while(yes(hi))hi*=2n;
 while(lo<hi){const mid=(lo+hi)/2n;if(yes(mid))lo=mid+1n;else hi=mid;}
 return lo-1n;
}
const limit=900071423,baseLim=30010,base=[];
if(baseLim**2<limit||!Number.isSafeInteger(limit+baseLim))throw Error('sieve arithmetic');
const small=new Uint8Array(baseLim+1);
for(let p=2;p<=baseLim;p++)if(!small[p]){
 base.push(p);for(let j=p*p;j<=baseLim;j+=p)small[j]=1;
}
function segmented(lo,hi){
 if(!Number.isSafeInteger(lo)||!Number.isSafeInteger(hi)||hi<lo||hi-lo>1024||hi>limit)throw Error('segment bounds');
 const sieve=new Uint8Array(hi-lo+1);
 for(const p of base){
  if(p*p>hi)break;
  let k=Math.floor(lo/p);
  while(k*p<lo)k++;
  while((k-1)*p>=lo)k--;
  for(let j=Math.max(p*p,k*p);j<=hi;j+=p)sieve[j-lo]=1;
 }
 const arr=[];for(let j=lo;j<=hi;j++)if(!sieve[j-lo])arr.push(j);return arr;
}
const tab=Array.from({length:7},(_,z)=>{let x=1,h=1,s=1;const H=[1],S=[1];for(let e=1;e<=1000;e++){x=x*z%7;h=(h+(e+1)*x)%7;s=(s+x)%7;H.push(h);S.push(s);}return[H,S];});
const stats={rows:0,expPatterns:0,nonemptyIntervals:0,segmentIntegers:0,tuples:0,frozen:0,modq:0,modr:0,exact:0,final:0},rows=[];
for(let b=126n;b<=127n;b++){
 const [H5,S5,U5]=loc(p,b),lambda=mul(alpha,Q(H5,U5)),nu=mul(beta,Q(S5,U5)),delta=sub(A,lambda);
 if(delta[0]<=0n)throw Error('b cap');
 const m0=fl(dv(nu,delta))+1n,D0=m0<4n?4n:m0,M=lastQ(add(lambda,dv(nu,Q(D0))));
 if(M>BigInt(limit))throw Error('sieve cap');
 const yes=q=>cmp(mul(lambda,mul(L(q),L(q))),sub(A,Q(delta[0],2n*delta[1])))<=0n;
 if(M<11n||!yes(M))throw Error('top row missing');
 let lo=11n,hi=M;while(lo<hi){const m=(lo+hi)/2n;if(yes(m))hi=m;else lo=m+1n;}
 const Qstart=lo,Cq=mul(L(Qstart),L(Qstart));
 const D1=fl(dv(nu,sub(dv(A,Cq),lambda)));
 if(D0<109n||D1>1524n||Qstart<65536n)throw Error('analytic envelope');
 const H0=dH*H5,S0=dS*S5,U0=dU*U5;
 stats.rows++;rows.push([b,Qstart,D0,D1,M].map(Number));
 for(let c=1n;2n*(c+1n)<=D1;c++)for(let d=1n;(c+1n)*(d+1n)<=D1;d++){
   const D=(c+1n)*(d+1n);if(D<D0)continue;
   if(c>1000n||d>1000n)throw Error('local residue table');
   const cn=Number(c),dn=Number(d);
   function smallPrime(r,qnum){const z=Number(r%7n),u=qnum%7;if(!z)return false;return (6*tab[u][0][cn]*tab[z][0][dn]+tab[u][1][cn]*tab[z][1][dn])%7===0;}
   const tail=add(lambda,dv(nu,Q(D))),g=sub(A,tail);
   if(g[0]<=0n)throw Error('gap');
   const n0=add(mul(lambda,Q(c,c+1n)),dv(nu,Q(D))),qMin=cl(dv(n0,g)),q0=qMin>Qstart?qMin:Qstart,q1=lastQ(tail);
   stats.expPatterns++;
   if(q0>q1)continue;stats.nonemptyIntervals++;
   const cutoff=cl(add(dv(n0,g),Q(1025n)))-1n,qhi=q1<cutoff?q1:cutoff;
   if(qhi<q0)continue;
   stats.segmentIntegers+=Number(qhi-q0+1n);
   for(const qNum of segmented(Number(q0),Number(qhi))){
    const q=BigInt(qNum),w=q-1n;
    stats.tuples++;
    const U=H0*q*(w*(c+1n)-1n),V=S0*q*w,M0=2n*U0*(c+1n)*w*w;
    const G0=(d+1n)*(M0-U)-V,N0=d*U+V,err=(d+1n)*H0+S0*w;
    const threshold=4n*(1n+N0)*err;
    const freeze=BigInt(31-Math.clz32(qNum))*c>=BigInt(threshold.toString(2).length);
    if(freeze&&G0<0n)continue;
    if(freeze&&G0>0n){
     stats.frozen++;
     const k=N0/G0,rem=N0%G0;
     function ok(r){
      if(r<=q||!(r&1n)||!smallPrime(r,qNum)||!modq(r,d,q,H0,S0))return false;
      stats.modq++;
      if(!modr(r,c,q,H0,S0))return false;
      stats.modr++;return true;
     }
     if(!ok(k+1n)&&(rem||!ok(k)))continue;
    }
    stats.exact++;
    const [Hq,Sq,Uq]=loc(q,c),H=H0*Hq,S=S0*Sq,U1=U0*Uq;
    const G=(d+1n)*(2n*U1-H)-S;
    if(G<=0n)continue;
    const r=(d*H+S+G-1n)/G;
    if(r<=q||!(r&1n)||!smallPrime(r,qNum)||!modq(r,d,q,H0,S0)||(H+S)%r)continue;
    stats.final++;
    const [Hr,Sr,Ur]=loc(r,d);
    if(H*Hr+S*Sr===2n*U1*Ur)throw Error('equality');
   }
 }
}

if(JSON.stringify(Object.values(stats))!==JSON.stringify([2,5168,5168,1456525,95332,46788,0,0,48508,0]))
 throw Error('coverage counters');
if(JSON.stringify(rows)!=='[[126,334407,109,217,127577087],[127,2359294,763,1524,900071423]]')
 throw Error('scope rows');
console.log(JSON.stringify({stats,rows,elapsedMs:Date.now()-start,solutions:0}));
