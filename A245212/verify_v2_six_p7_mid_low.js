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
const limit=180000;let primes=[],comp=new Uint8Array(limit+1);
for(let q=11;q<=limit;q+=2)if(q%3&&q%5&&q%7&&!comp[q]){
 primes.push(q);for(let j=q*q;j<=limit;j+=2*q)comp[j]=1;
}
function lb(q){let a=0,b=primes.length;while(a<b){const m=(a+b)>>1;if(primes[m]<q)a=m+1;else b=m;}return a;}


const filtersGlobal=[];
for(const m of [3,5,7,11]){
 const period=m*(m-1),arr=[];
 for(let z=1;z<m;z++){
  let inv=1;while(z*inv%m!==1)inv++;
  let h=1,s=1;const H=[],S=[];
  for(let e=0;e<period;e++){H.push(h);S.push(s);h=(e+2+inv*h)%m;s=(1+inv*s)%m;}
  if(h!==1||s!==1)throw Error('period');
  arr.push([H,S]);
 }
 filtersGlobal.push([m,period,arr]);
}
let activeFilters=[];
function prepare(H0,S0,U0){
 activeFilters=[];
 for(const [m,period,arr] of filtersGlobal){
  const H=Number(H0%BigInt(m)),S=Number(S0%BigInt(m)),T=Number(2n*U0%BigInt(m)),
   data=new Uint8Array(m*period*period);
  for(let z=1;z<m;z++){
   const [X,Y]=arr[z-1];
   for(let c=0;c<period;c++)for(let d=0;d<period;d++){
    const target=T*(c+1)*(d+1)%m;
    for(let r=1;r<m;r++){
     const [P,Q]=arr[r-1];
     if((H*X[c]*P[d]+S*Y[c]*Q[d])%m===target){
      data[(z*period+c)*period+d]=1;break;
     }
    }
   }
  }
  activeFilters.push([m,period,data]);
 }
}
let DminCurrent=4n;
const stats={rows:0,qs:0,screened:0,passUnits:0,passGaps:0,unboundedCofactors:0,boundedCofactors:0,exceptionalSupports:0,
 pairs:0,frozen:0,modq:0,modr:0,exact:0,final:0,maxF:0,maxD:0,maxR:0};
function il(x){return BigInt(x.toString(2).length);}
function logq(q,x){let z=1n,j=0n;while(z<x){z*=q;j++;}return j;}
function cmpPair(b,q,H0,S0,U0,c,d,rlo,rhi){

 const D=(c+1n)*(d+1n);
 if(D<DminCurrent)return;
 stats.screened++;
 const C=Number(c),E=Number(d),QN=Number(q);
 for(const [m,P,data] of activeFilters)
  if(q>BigInt(m)&&!data[((QN%m)*P+C%P)*P+E%P])return;
 stats.passUnits++;
 const exactGap=(2n*U0-H0)*D-S0;
 if(exactGap<=0n||q*exactGap<H0*c*(d+1n)+S0||
    (H0*D+S0)*q*q<=2n*U0*D*(q-1n)**2n)return;
 stats.passGaps++;stats.pairs++;const w=q-1n;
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
for(let b=65n;b<=85n;b++){
 const [H5,S5,U5]=loc(p,b),lambda=mul(alpha,Q(H5,U5)),nu=mul(beta,Q(S5,U5)),delta=sub(A,lambda);
 if(delta[0]<=0n)throw Error('b cap');
 const low=fl(dv(nu,delta))+1n,D0=low<4n?4n:low;
 DminCurrent=D0;
 const qMax=lastQ(add(lambda,dv(nu,Q(D0))));
 const yes=q=>cmp(mul(lambda,mul(L(q),L(q))),sub(A,Q(delta[0],2n*delta[1])))<=0n;
 let Qstart=qMax+1n;
 if(yes(qMax)){let lo=11n,hi=qMax;while(lo<hi){const m=(lo+hi)/2n;if(yes(m))hi=m;else lo=m+1n;}Qstart=lo;}
 if(Qstart>180000n)throw Error('low q envelope');
 const H0=dH*H5,S0=dS*S5,U0=dU*U5,M=H0+S0;
 prepare(H0,S0,U0);stats.rows++;
 const end=lb(Number(Qstart));
 for(let i=0;i<end;i++){
  const q=BigInt(primes[i]),gamma=mul(lambda,L(q)),s=cmp(gamma,A);
  stats.qs++;
  if(!s)throw Error('mixed');
  if(s>0n){
   stats.unboundedCofactors++;
   const fmax=fl(dv(mul(L(q),gamma),mul(Q(q),sub(gamma,A))))-1n;
   if(fmax<1n)continue;
   if(fmax>100000n)throw Error('fmax');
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

let exceptions=0;
for(let b=65n;b<=85n;b++){
 const [H7,,U7]=loc(p,b),U0=dU*U7;
 for(const rNum of primes.slice(0,30)){
   if(rNum>86)break;const r=BigInt(rNum);if((2n*U0)%r)continue;
   for(const qNum of primes.slice(0,30)){
    if(qNum>=rNum)break;
    const q=BigInt(qNum),[Hq,,Uq]=loc(q,1n);
    if(cmp(mul(alpha,mul(Q(H7,U7),Q(Hq,Uq))),A)<=0n)throw Error('exceptional support');
    exceptions++;
   }
 }
}
const expected=[21,12891,11794437,2661605,1649297,3872,9019,0,1649297,228624,60,0,1397761,0,97,57,33926955];
if(JSON.stringify(Object.values(stats))!==JSON.stringify(expected))throw Error('counters');
console.log(JSON.stringify({stats,exceptions,elapsedMs:Date.now()-start,solutions:0}));
