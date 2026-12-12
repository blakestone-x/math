'use strict';
const start=Date.now(),A=[5n,1n],alpha=[129n,32n],beta=[31n,32n],p=5n,dH=129n,dS=31n,dU=80n;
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
 let lo=7n,hi=7n;while(yes(hi))hi*=2n;
 while(lo<hi){const mid=(lo+hi)/2n;if(yes(mid))lo=mid+1n;else hi=mid;}
 return lo-1n;
}
const limit=4095999;let primes=[],comp=new Uint8Array(limit+1);
if(!Number.isSafeInteger(limit*limit))throw Error('sieve arithmetic');
for(let q=7;q<=limit;q+=2)if(q%3&&q%5&&!comp[q]){
 primes.push(q);for(let j=q*q;j<=limit;j+=2*q)comp[j]=1;
}
function lb(q){let a=0,b=primes.length;while(a<b){const m=(a+b)>>1;if(primes[m]<q)a=m+1;else b=m;}return a;}

const [H32,,U32]=loc(p,32n);
if(cmp(mul(alpha,Q(H32,U32)),A)<=0n)throw Error('b cutoff');
const stats={rows:0,qs:0,unboundedCofactors:0,boundedCofactors:0,exceptionalSupports:0,
 pairs:0,frozen:0,modq:0,modr:0,exact:0,final:0,maxF:0,maxD:0,maxR:0};
function il(x){return BigInt(x.toString(2).length);}
function logq(q,x){let z=1n,j=0n;while(z<x){z*=q;j++;}return j;}
function cmpPair(b,q,H0,S0,U0,c,d,rlo,rhi){
 stats.pairs++;const w=q-1n;
 const U=H0*q*(w*(c+1n)-1n),V=S0*q*w,M0=2n*U0*(c+1n)*w*w;
 const G0=(d+1n)*(M0-U)-V,N0=d*U+V,err=(d+1n)*H0+S0*w;
 const freeze=(il(q)-1n)*c>=il(4n*(1n+N0)*err);
 if(freeze&&G0<0n)return;
 function range(r){return r>=rlo&&(!rhi||r<=rhi)&&r>q&&(r&1n);}
 if(freeze&&G0>0n){
  stats.frozen++;
  const k=N0/G0,rem=N0%G0;
  function ok(r){
   if(!range(r)||!modq(r,d,q,H0,S0))return false;
   stats.modq++;
   if(!modr(r,c,q,H0,S0))return false;stats.modr++;return true;
  }
  if(!ok(k+1n)&&(rem||!ok(k)))return;
 }
 stats.exact++;
 const [Hq,Sq,Uq]=loc(q,c),H=H0*Hq,S=S0*Sq,U1=U0*Uq,G=(d+1n)*(2n*U1-H)-S;
 if(G<=0n)return;
 const r=(d*H+S+G-1n)/G;
 if(!range(r)||!modq(r,d,q,H0,S0)||(H+S)%r)return;
 stats.final++;
 const [Hr,Sr,Ur]=loc(r,d);
 if(H*Hr+S*Sr===2n*U1*Ur)throw Error('equality '+[b,q,c,r,d]);
}
for(let b=1n;b<=31n;b++){
 const [H5,S5,U5]=loc(p,b),lambda=mul(alpha,Q(H5,U5)),nu=mul(beta,Q(S5,U5)),delta=sub(A,lambda);
 if(delta[0]<=0n)throw Error('b cap');
 const low=fl(dv(nu,delta))+1n,D0=low<4n?4n:low;
 const qMax=lastQ(add(lambda,dv(nu,Q(D0))));
 const yes=q=>cmp(mul(lambda,mul(L(q),L(q))),sub(A,Q(delta[0],2n*delta[1])))<=0n;
 let Qstart=qMax+1n;
 if(yes(qMax)){let lo=7n,hi=qMax;while(lo<hi){const m=(lo+hi)/2n;if(yes(m))hi=m;else lo=m+1n;}Qstart=lo;}
 if(Qstart>65534n)throw Error('low q envelope');
 const H0=dH*H5,S0=dS*S5,U0=dU*U5,M=H0+S0;
 stats.rows++;
 const end=lb(Number(Qstart));
 for(let i=0;i<end;i++){
  const q=BigInt(primes[i]),gamma=mul(lambda,L(q)),s=cmp(gamma,A);
  stats.qs++;
  if(!s)throw Error('mixed');
  if(s>0n){
   stats.unboundedCofactors++;
   const fmax=fl(dv(mul(L(q),gamma),mul(Q(q),sub(gamma,A))))-1n;
   if(fmax<1n)continue;
   if(fmax>10000n)throw Error('fmax');
   const dmax=fmax+1n+logq(q,2n*M*(fmax+1n));
   const w=q-1n,Nmax=dmax*H0*q*w*(fmax+1n)+S0*q*w,
       R=1n+2n*Nmax;
   const threshold1=4n*(1n+Nmax)*((dmax+1n)*H0+S0*w),
    threshold2=2n*M*R*R*(dmax+R+2n);
   const F0=1n+logq(q,threshold1>threshold2?threshold1:threshold2);
   const d0=1n+S0*w/H0,d1=2n+logq(q,2n*q*q*M*(fmax+2n));
   const D0=d0>d1?d0:d1;
   for(let f=1n;f<=fmax;f++){
    const cap=f+1n+logq(q,2n*M*(f+1n));
    const hi=f>=F0&&cap>=D0?D0-1n:cap;
    for(let d=1n;d<=hi;d++)cmpPair(b,q,H0,S0,U0,f,d,q+1n,0n);
   }
   // Primes r|2U0 are all ≤ b+1. Those that exceed q are handled separately below.
  }else{
   stats.boundedCofactors++;
   const g=sub(A,gamma),slopeLow=cmp(mul(nu,Q(q)),mul(Q(2n),gamma))<=0n;
   const R=1n+fl(dv(slopeLow?gamma:mul(Q(2n),gamma),g));
   if(R>20000000n)throw Error('R machine envelope');
   stats.maxR=Math.max(stats.maxR,Number(R));
   if(R>q){
    const L0=3n+il(2n*M*(q+R+1n))+il(R);
    let k=1n;while(q**k<=M*R*R*((L0+1n)*(k+1n)+2n*R+1n))k++;
    const fmax=logq(q,2n*M*(q+k+1n)*R**(k-1n)),dmax=logq(q,2n*M*(R+k+1n)*q**(k-1n));
    stats.maxF=Math.max(stats.maxF,Number(fmax));stats.maxD=Math.max(stats.maxD,Number(dmax));
    for(let f=1n;f<=fmax;f++)for(let d=1n;d<=dmax;d++)
      if(f<k||d<k)cmpPair(b,q,H0,S0,U0,f,d,q+1n,R);
   }
   if(!slopeLow){
    const D=fl(dv(mul(nu,Q(q)),gamma)),F=mul(Q(2n),mul(nu,mul(L(q),Q(R+1n,R))));
    for(let d=1n;d<D;d++){
     const fmax=fl(dv(F,mul(g,Q(d+1n))));
     if(fmax>100000n)throw Error('late fmax');
     for(let f=1n;f<fmax;f++)cmpPair(b,q,H0,S0,U0,f,d,R+1n,0n);
    }
   }
  }

 }
 if(process.argv.includes('--progress'))console.log(JSON.stringify({row:Number(b),qstop:Number(Qstart),stats}));
}

for(let b=1n;b<=31n;b++){
 const [H5,,U5]=loc(p,b),U0=dU*U5;
 for(const rNum of primes.slice(0,8))for(const qNum of primes.slice(0,8)){
  const r=BigInt(rNum),q=BigInt(qNum);
  if(r>q&&(2n*U0)%r===0n){
   stats.exceptionalSupports++;
   const [Hq,,Uq]=loc(q,1n);
   if(cmp(mul(alpha,mul(Q(H5,U5),Q(Hq,Uq))),A)<=0n)throw Error('exceptional support');
  }
 }
}
if(JSON.stringify(Object.values(stats))!==JSON.stringify(
 [31,12790,3804,8986,31,23001432,9488403,298,1,6986131,2,48,26,19915661]))
 throw Error('coverage counters');
console.log(JSON.stringify({stats,elapsedMs:Date.now()-start,solutions:0}));
