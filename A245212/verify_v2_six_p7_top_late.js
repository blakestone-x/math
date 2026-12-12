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
const limit=2400000;let primes=[],comp=new Uint8Array(limit+1);
for(let q=11;q<=limit;q+=2)if(q%3&&q%5&&q%7&&!comp[q]){
 primes.push(q);for(let j=q*q;j<=limit;j+=2*q)comp[j]=1;
}
function lb(q){let a=0,b=primes.length;while(a<b){const m=(a+b)>>1;if(primes[m]<q)a=m+1;else b=m;}return a;}



const S0Stats={rows:0,lateRows:0,smallC:0,smallD:0,largeD:0,largeFringe:0,largeModQChoice:0,modQ:0,modR:0,exact:0,final:0,maxC:0,maxD:0,minR:Number.MAX_SAFE_INTEGER};
function exact(rCap,q,c,d,H0,S0,U0,from){
 const [Hq,Sq,Uq]=loc(q,c),H=H0*Hq,S=S0*Sq,U=U0*Uq;
 const g=(d+1n)*(2n*U-H)-S;
 S0Stats.exact++;
 if(g<=0n)return;
 const r=(d*H+S+g-1n)/g;
 if(r<=rCap||r<=q||!(r&1n)||!modq(r,d,q,H0,S0)||(H+S)%r)return;
 S0Stats.final++;
 const [Hr,Sr,Ur]=loc(r,d);
 if(H*Hr+S*Sr===2n*U*Ur)throw Error('late equality '+[q,c,r,d,from]);
}
function ceilSigned(x,d){return x>=0n?(x+d-1n)/d:x/d;}
function floorSigned(x,d){return x>=0n?x/d:(x-d+1n)/d;}
const qPrime=primes;
for(let b=126n;b<=127n;b++){
 const [Hp,Sp,Up]=loc(p,b),H0=dH*Hp,S0=dS*Sp,U0=dU*Up,
  lambda=mul(alpha,Q(Hp,Up)),nu=mul(beta,Q(Sp,Up)),delta=sub(A,lambda);
 const D0=fl(dv(nu,delta))+1n,qMax=lastQ(add(lambda,dv(nu,Q(D0))));
 const yes=q=>cmp(mul(lambda,mul(L(q),L(q))),sub(A,Q(delta[0],2n*delta[1])))<=0n;
 if(!yes(qMax))throw Error('top split');
 let lo=11n,hi=qMax;
 while(lo<hi){const m=(lo+hi)/2n;if(yes(m))hi=m;else lo=m+1n;}
 const Qstart=lo,stop=lb(Number(Qstart));
 if(Qstart>2400000n)throw Error('q bounds');
 const B=b+1n,wP=p-1n,Pp=p*(wP*B-1n),Hf=dH*Pp,Sf=dS*p*wP,Uf=dU*B*wP*wP;
 for(let i=0;i<stop;i++){
  const q=BigInt(primes[i]),gamma=mul(lambda,L(q));S0Stats.rows++;
  if(cmp(gamma,A)>=0n)continue;
  const g=sub(A,gamma),R=1n+fl(dv(mul(Q(2n),gamma),g));
  if(cmp(mul(nu,Q(q)),mul(Q(2n),gamma))<=0n)continue;
  if(R<131072n||q<65536n||R>150000000000n)throw Error('late envelope');
  S0Stats.lateRows++;S0Stats.minR=Math.min(S0Stats.minR,Number(R));
  const Dcap=fl(dv(mul(nu,Q(q)),gamma)),Ccap=fl(dv(mul(nu,mul(L(q),Q(R+1n,R))),g));
  if(Dcap>=4096n||Ccap>=1n<<28n)throw Error('top exponent envelope '+[b,q,Dcap,Ccap]);
  S0Stats.maxC=Math.max(S0Stats.maxC,Number(Ccap));S0Stats.maxD=Math.max(S0Stats.maxD,Number(Dcap));
  const R0=R>q?R:q;
  // Small lower exponent: recover the admissible d interval directly from r>R0.
  for(let c=1n;c<50n;c++){
   S0Stats.smallC++;
   const E=2n*U0-H0,C=c+1n,
    a0=q*E*C-H0*c,a1=(q-1025n)*E*C-H0*c;
   if(a0<=0n)continue;
   const friLo=ceilSigned((q+1n)*S0,a0)-1n,
    friHi=a1>0n?ceilSigned((q-1024n)*S0,a1)-2n:Dcap-1n;
   if(friLo>Dcap-1n||friHi<1n||friLo>friHi)continue;
   const [Hq,Sq,Uq]=loc(q,c),H=H0*Hq,S=S0*Sq,U=U0*Uq,G=2n*U-H;
   const bottom=R0*G-H,top=(R0+1n)*S-R0*G;
   if(bottom<=0n)throw Error('late small exponent interval');
   let dmin=(S/G)>0n?S/G:1n,dhi0=ceilSigned(top,bottom)-1n,dhi=dhi0<Dcap?dhi0:Dcap-1n;
   if(friLo>dmin)dmin=friLo;
   if(friHi<dhi)dhi=friHi;
   for(let d=dmin;d<=dhi;d++){
    if((c+1n)*(d+1n)<D0)continue;
    S0Stats.smallD++;
    const gap=(d+1n)*G-S;if(gap<=0n)continue;
    const r=(d*H+S+gap-1n)/gap;
    if(r<=R0||!(r&1n)||!modq(r,d,q,H0,S0)||(H+S)%r)continue;
    S0Stats.final++;
    const [Hr,Sr,Ur]=loc(r,d);
    if(H*Hr+S*Sr===2n*U*Ur)throw Error('late small power equality');
   }
  }
  // Large lower exponent: full-tail oddness gives d<=5. Beyond a short
  // gap fringe, a partial freeze forces q|(c+1).
  const w=q-1n,Q0=Sf*q*w,Mlin=2n*Uf*w*w,Plin=Hf*q*w,Pct=Hf*q;
  for(let d=1n;d<=5n&&d<Dcap;d++){
   const den=d+1n,Cmax=fl(dv(mul(Q(2n),mul(nu,mul(L(q),Q(R+1n,R)))),mul(g,Q(den))));
   if(Cmax<51n)continue;
   const slope=den*(Mlin-Plin),off=den*Pct-Q0;
   if(slope<=0n)throw Error('late linear gap');
   S0Stats.largeD++;
   const maxN=d*Plin*Cmax+Q0,target=ceilSigned(2n*(maxN+1n),(1n<<50n)-1n);
   const C0=floorSigned(-off,slope)+1n,lo0=C0>51n?C0:51n;
   const Ch=floorSigned(target-1n-off,slope),hi=Ch<Cmax?Ch:Cmax;
   function check(C){
    if(C*den<D0)return;
    const G0=slope*C+off,N0=d*(Plin*C-Pct)+Q0;
    if(G0<=0n)return;
    const k=N0/G0,rem=N0%G0,c=C-1n;
    function candidate(r){
     if(r<=R0||!(r&1n)||!modq(r,d,q,H0,S0))return false;
     S0Stats.modQ++;
     if(!modr(r,c,q,H0,S0))return false;S0Stats.modR++;return true;
    }
    if(candidate(k+1n)||(!rem&&candidate(k)))exact(R0,q,c,d,H0,S0,U0,'large');
   }
   for(let C=lo0;C<=hi;C++){S0Stats.largeFringe++;check(C);}
   let lo=Ch+1n>lo0?Ch+1n:lo0;
   for(let C=(lo+q-1n)/q*q;C<=Cmax;C+=q){S0Stats.largeModQChoice++;check(C);}
  }
 }
 console.log(JSON.stringify({row:Number(b),Qstart:Number(Qstart),S0Stats}));
}

if(JSON.stringify(Object.values(S0Stats))!==JSON.stringify(
 [202255,145764,7142436,2911088,725277,23999,585,0,0,0,0,89889939,3047,222939]))
 throw Error('scope or coverage counters');
console.log(JSON.stringify({S0Stats,elapsedMs:Date.now()-start,solutions:0}));
