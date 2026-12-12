'use strict';
// Exact a=13 complement of p=13,b=13.
// Node.js 18+. No floating-point decisions are used.
function abs(x){return x<0n?-x:x;}
function gcd(a,b){a=abs(a);b=abs(b);while(b){let r=a%b;a=b;b=r;}return a;}
function Q(a,b=1n){if(b<=0n)throw Error('denominator');const g=gcd(a,b);return [a/g,b/g];}
const two=Q(2n),started=Date.now(),progress=process.argv.includes('--progress');
function add([a,b],[c,d]){return Q(a*d+c*b,b*d);}
function mul([a,b],[c,d]){return Q(a*c,b*d);}
function sign([a,b],[c,d]){const x=a*d-c*b;return x<0n?-1:x>0n?1:0;}
function loc(p,e){
 const Y=p**e,U=(e+1n)*Y,S=(p*Y-1n)/(p-1n),H=(p*U-S)/(p-1n);
 return [H,S,U];
}
const locCache=new Map();
function box(H0,S0,U0,J,E){
 const top=J.map(p=>{
  const key=p+','+E;let t=locCache.get(key);
  if(!t){t=loc(p,E);locCache.set(key,t);}
  return t;
 });
 let plus=0,minus=0,valTop;
 for(let mask=0;mask<1<<J.length;mask++){
   let H=H0,S=S0,U=U0;
   for(let i=0;i<J.length;i++){
     if(mask&(1<<i)){H*=top[i][0];S*=top[i][1];U*=top[i][2];}
     else{H*=J[i];S=0n;U*=J[i]-1n;}
   }
   const z=H+S-2n*U;
   if(z>0n)plus++;if(z<0n)minus++;
   if(mask===(1<<J.length)-1)valTop=z;
 }
 return valTop>0n&&!minus||valTop<0n&&!plus;
}
function visit(H,S,U,J,s,floors=new Map()){
 if(J.length===2){pairVisit(H,S,U,J,s,floors);return;}
 s.nodes++;
 if(J.length===1){
  const p=J[0],R=p-1n,Z=R*S-H,T=2n*U*R-p*H;
  s.rays++;
  if(!Z||!T||(Z>0n)!==(T>0n))return;
  const B=p*Z/(R*T);
  if(B<1n+(floors.get(p)||1n))return;
  const d=B-1n,W=abs(Z);
  if(d>=BigInt(W.toString(2).length))return;
  const Y=p**d;
  if(W%Y)return;
  s.checked++;
  if((p*Y-1n)*Z===R*B*Y*T)throw Error('three-prime solution');
  return;
 }

 const beta0=Q(S,U);
 let C=Q(H,U);for(const v of J)C=mul(C,Q(v,v-1n));
 const gap=sub(C,two);
 function upperS(v,e){
  return e===1n?Q(v+1n,2n*v):Q(v,(v-1n)*(e+1n));
 }
 for(const v of J)floors.set(v,1n);
 for(let it=0;it<8;it++)for(const v of J){
  let penalty=beta0;
  for(const w of J)if(w!==v)penalty=mul(penalty,upperS(w,floors.get(w)));
  const slope=dv(C,Q(v));if(sign(slope,penalty)<=0)continue;
  const l=floor(dv(sub(slope,penalty),gap));
  if(l>floors.get(v))floors.set(v,l);
 }


 const min=[...floors.values()].reduce((x,y)=>x<y?x:y);
 const Ku=J.map(p=>dv(C,Q(p-1n))),gaps=Ku.map(x=>dv(x,gap));
 function lcm(x,y){return x/gcd(x,y)*y;}
 const L0=Ku.reduce((x,y)=>lcm(x,y[1]),gap[1]),p0=J[0],r0=J[2],il=x=>BigInt(x.toString(2).length);
 const K=64n*AA*L0,K2=il(8n*AA*t*r0)+2n+K+(1n+K)*il(r0);
 const coeff=16n*t*AA*r0**6n*K*K2;
 let ac=2n;
 while(ac<10000n){
  const x=p0**ac;
  if(gaps.every(y=>y[1]!==1n||y[0]<=ac)&&Ku.every(y=>x*p0*y[1]>=2n*L0*y[0])&&x>coeff*(ac+1n)**3n)break;
  ac++;
 }
 if(ac<10000n&&min>=ac){s.analyticFixed=(s.analyticFixed||0)+1;return;}
 function volume(caps){return caps.reduce((s,e,i)=>s+(e>floors.get(J[i])?e-floors.get(J[i]):0n),0n);}
 let Es=J.map(()=>ac);
 if(ac>=10000n||volume(Es)>60n){
  function caps(K){return J.map(p=>(K+p-1n)/p);}
  function above(K){
   const lim=caps(K);let HP=H,UP=U;
   for(let i=0;i<J.length;i++){const [h,,u]=loc(J[i],lim[i]);HP*=h;UP*=u;}
   return HP>2n*UP;
  }
  let top=1n,bot=1n;while(!above(top))top*=2n;
  while(bot<top){const mid=(bot+top)/2n;if(above(mid))top=mid;else bot=mid+1n;}
  const weighted=caps(top);
  if(ac>=10000n||volume(weighted)<volume(Es))Es=weighted;
 }
 if(Es.some(e=>e<1n||e>20000n))throw Error('top exponent machine envelope');
 s.largestTopCaps=Es.map(Number);
 s.maxE=Math.max(s.maxE,...Es.map(Number));
 for(let i=0;i<J.length;i++){
  let p=J[i],rest=J.filter((v,j)=>j!==i);
  for(let e=floors.get(p);e<Es[i];e++){
   const [Hp,Sp,Up]=loc(p,e);
   visit(H*Hp,S*Sp,U*Up,rest,s,floors);
  }
 }

}

function pairVisit(H,S,U,J,s,floors){
 s.nodes++;
 if(J[0]<3n||J[1]<=J[0]||J[1]>500000n)throw Error('pair prime machine envelope');
 const [q,r]=J, U0=H+S;

 if(box(H,S,U,J,1n))return;
 const il=x=>BigInt(x.toString(2).length);
 const K=3n+il(2n*U0*(q+r+1n))+il(r);
 const adequate=k=>q**k>U0*r*r*((K+1n)*(k+1n)+2n*r+1n);
 let k;
 if(floors.size){
  const L=il(U0*r*r*(K+2n*r+2n)),g=il(q)-1n;
  k=(2n*L+4n+g-1n)/g;
 }else{
  let top=1n,bot=1n;
  while(!adequate(top))top*=2n;
  while(bot<top){const mid=(bot+top)/2n;if(adequate(mid))top=mid;else bot=mid+1n;}
  k=top;
 }
 function val2(x){let z=0n;while(!(x&1n)){z++;x>>=1n;}return z;}
 const l=val2(q-1n)+val2(r-1n), h=val2(H);
 if((h>=val2(S)+l||h>=1n+val2(U)+2n*l)&&!(H>S*(q-1n)&&U%r!==0n)){
   const kk=1n+S*(r-1n)/H;if(kk>k)k=kk;
 }
 if(!floors.size)for(let E=2n;E<k;E*=2n)if(box(H,S,U,J,E)){k=E;break;}
 if(k>50000n)throw Error('unexpected pair cutoff '+[String(q),String(r),String(k),String(H),String(S)].join(','));
 s.maxE=Math.max(s.maxE,Number(k));

 for(const [p,v] of [[q,r],[r,q]]){
  const lowerB=floors.get(p)||1n,nu=floors.get(v)||1n;
  if(k<=lowerB)continue;
  const lim=Number(k),lower=Number(lowerB);
  let mod=v;
  for(let j=1n;j<nu&&mod*v<=1000000n;j++)mod*=v;
  if(mod<3n||mod>1000000n)throw Error('modular machine envelope');
  const V=Number(mod),P=Number(p%mod),L=Number(H%mod),M=Number((v-1n)*S%mod);
  if(!Number.isSafeInteger(V*V+lim*V)||!Number.isSafeInteger(lim)||!Number.isSafeInteger(lower))throw Error('modular machine envelope');
  if(!Number.isSafeInteger(V*V+lim*V)||!Number.isSafeInteger(lim)||!Number.isSafeInteger(lower))throw Error('recurrence machine envelope');
  const memo=new Map();
  function signs(e){
    let res=memo.get(e);if(res)return res;
    const [Hp,Sp,Up]=loc(p,BigInt(e));
    const z0=H*Hp*v-2n*U*Up*(v-1n);
    const z1=H*Hp*(2n*v+1n)+S*Sp*(v+1n)-4n*v*U*Up;
    const sgn=x=>x>0n?1:x<0n?-1:0;
    res=[sgn(z0),sgn(z1)];memo.set(e,res);return res;
  }
  const cuts=new Set([lower,lim]);
  if(!floors.size)for(let i=0;i<2;i++){
   const a=signs(lower)[i],b=signs(lim-1)[i];
   if(a===b)continue;
   const sig=a<b?1:-1;
   for(const strict of [false,true]){
    let lo=lower,hi=lim;
    while(lo<hi){
     const mid=(lo+hi)>>1,z=sig*signs(mid)[i];
     if(strict?z>0:z>=0)hi=mid;else lo=mid+1;
    }
    cuts.add(lo);
   }
  }
  const ordered=[...cuts].sort((a,b)=>a-b);
  for(let i=0;i+1<ordered.length;i++){
   const a=ordered[i],b=ordered[i+1];
   if(!floors.size){const s0=signs(a);if(s0[0]*s0[1]>0)continue;}
   let E0=BigInt(a-1),[H0,S0]=loc(p,E0),x=Number(p**E0%mod),h=Number(H0%mod),ss=Number(S0%mod);
   for(let e=a;e<b;e++){
    x=x*P%V;h=(h+(e+1)*x)%V;ss=(ss+x)%V;
    s.pairRayScreens=(s.pairRayScreens||0)+1;
    if((M*ss-L*h)%V)continue;
    const [Hp,Sp,Up]=loc(p,BigInt(e));
    visit(H*Hp,S*Sp,U*Up,[v],s,floors);
   }
  }
 }
}
function sub([a,b],[c,d]){if(a*d<c*b)throw Error('sub');return Q(a*d-b*c,b*d);}
function dv([a,b],[c,d]){return Q(a*d,b*c);}
function floor([a,b]){return a/b;}
function vp(p){if(p<2n)return false;for(let j=2n;j*j<=p;j++)if(p%j===0n)return false;return true;}
function localH(p,e){const [H,S,U]=loc(p,e);return Q(H,U);}
const aExp=13n,AA=aExp+1n,t=1n<<AA;
const dH=aExp*t+1n,dS=t-1n,dU=AA*(t/2n),alpha=Q(dH,t),beta=Q(dS,t),A=Q(AA);
const L=p=>Q(p,p-1n);
const st={nodes:0,rays:0,checked:0,maxE:0,fullSupports:0,partialSupports:0,
 smallPrimeCandidates:0,largeRecovered:0,terminalRays:0,terminalChecks:0};
function checkRay(H,S,U,r){
 const Z=abs((r-1n)*S-H);
 if(!Z)return; // Nondegenerate with H/S> exponent and m>1, same proof as note.
 for(let e=1n,Y=r;Y<=Z&&Z%Y===0n;e++,Y*=r){
  const uh=(e+1n)*Y;
  const sh=(r*Y-1n)/(r-1n);
  const hh=(r*uh-sh)/(r-1n);
  st.terminalChecks++;
  if(H*hh+S*sh===2n*U*uh)throw Error('equality '+[H,S,U,r,e]);
 }
}

const late={patterns:0,frozen:0,m0:0,modsV:0,modsR:0,exact:0,ceil:0};
function modpow(p,e,m){let z=1n;p%=m;while(e){if(e&1n)z=z*p%m;p=p*p%m;e>>=1n;}return z;}
function candidateV(r,d,v,H,S){
 const z=r%v;if(z===0n)return false;
 if(z===1n)return (H*((d+1n)*(d+2n)/2n)+S*(d+1n))%v===0n;
 const y=modpow(z,d+1n,v),w=z-1n;
 return (H*(((d+1n)*w-1n)*y+1n)+S*(y-1n)*w)%v===0n;
}
function candidateR(r,f,v,H,S){
 const X=modpow(v,f,r),w=v-1n;
 return (H*(v*(w*(f+1n)-1n)*X+1n)+S*w*(v*X-1n))%r===0n;
}
function compressedLate(v,H0,S0,U0,capR,gamma,delta,B){
 const dplus=floor(dv(mul(B,Q(v)),gamma)),w=v-1n;
 const F=mul(Q(2n),mul(B,mul(L(v),Q(capR+1n,capR))));
 const lim = floor(dv(F,mul(delta,Q(2n))));
 if(dplus>4000n||lim>20000000n)throw Error('late cap');
 for(let d=1n;d<dplus;d++){
  const fplus=floor(dv(F,mul(delta,Q(d+1n))));
  if(fplus<=1n)continue;
  const err=(d+1n)*H0+S0*w, maxN=d*H0*v*w*fplus+S0*v*w;
  let safe=1n,X0=v;
  while(X0<=4n*(1n+maxN)*err){safe++;X0*=v;}
  for(let f=1n;f<fplus;f++){
   late.patterns++;
   const C=f+1n,U=H0*v*(w*C-1n),V=S0*v*w,W=2n*U0*C*w*w;
   const g0=(d+1n)*(W-U)-V,n0=d*U+V;
   if(f>=safe&&g0<0n)continue;
   if(f>=safe&&g0>0n){
     late.frozen++;
     const k=n0/g0,rem=n0%g0;
     function screen(r){
       if(r<=capR||r<=v||!(r&1n)||!candidateV(r,d,v,H0,S0))return false;
       late.modsV++;
       if(!candidateR(r,f,v,H0,S0))return false;
       late.modsR++;
       return true;
     }
     if(!screen(k+1n)&&(rem||!screen(k)))continue;
   } else if(g0===0n)late.m0++;
   const [Hq,Sq,Uq]=loc(v,f),H=H0*Hq,S=S0*Sq,T=U0*Uq;
   late.exact++;
   const g=(d+1n)*(2n*T-H)-S;if(g<=0n)continue;
   const r=(d*H+S+g-1n)/g;
   if(r<=capR||r<=v||!(r&1n)||!candidateV(r,d,v,H0,S0)||(H+S)%r)continue;
   late.ceil++;
   const Z=abs((r-1n)*S-H);
   if(!Z||d*BigInt(r.toString(2).length-1)>=BigInt(Z.toString(2).length))continue;
   if(Z%(r**d))continue;
   const [Hr,Sr,Ur]=loc(r,d);
   if(H*Hr+S*Sr===2n*T*Ur)throw Error('large-prime equality '+[v,f,r,d]);
  }
 }
}

const uniformStats={pairs:0,frozen:0,modq:0,modr:0,exact:0,final:0,exceptions:0,maxR:0,maxF:0,maxD:0};
function il(x){return BigInt(x.toString(2).length);}
function logq(q,x){let z=1n,j=0n;while(z<x){z*=q;j++;}return j;}
function cmpPair(b,q,H0,S0,U0,c,d,rlo,rhi){
 uniformStats.pairs++;const w=q-1n;
 const U=H0*q*(w*(c+1n)-1n),V=S0*q*w,M0=2n*U0*(c+1n)*w*w;
 const G0=(d+1n)*(M0-U)-V,N0=d*U+V,err=(d+1n)*H0+S0*w;
 const freeze=(il(q)-1n)*c>=il(4n*(1n+N0)*err);
 if(freeze&&G0<0n)return;
 function range(r){return r>=rlo&&(!rhi||r<=rhi)&&r>q&&(r&1n);}
 if(freeze&&G0>0n){
  uniformStats.frozen++;
  const k=N0/G0,rem=N0%G0;
  function ok(r){
   if(!range(r)||!candidateV(r,d,q,H0,S0))return false;
   uniformStats.modq++;
   if(!candidateR(r,c,q,H0,S0))return false;uniformStats.modr++;return true;
  }
  if(!ok(k+1n)&&(rem||!ok(k)))return;
 }
 uniformStats.exact++;
 const [Hq,Sq,Uq]=loc(q,c),H=H0*Hq,S=S0*Sq,U1=U0*Uq,G=(d+1n)*(2n*U1-H)-S;
 if(G<=0n)return;
 const r=(d*H+S+G-1n)/G;
 if(!range(r)||!candidateV(r,d,q,H0,S0)||(H+S)%r)return;
 uniformStats.final++;
 const [Hr,Sr,Ur]=loc(r,d);
 if(H*Hr+S*Sr===2n*U1*Ur)throw Error('equality '+[aExp,b,q,c,r,d]);
}

let qrows=[],mixedCounts={partialRCap:0,maxf:0,p3Pairs:0,p5Fixed:0};
function mixed(u,e,v,q){
 const [H,S,U]=loc(u,e),H0=dH*H,S0=dS*S,U0=dU*U,M=H0+S0;
 const base=mul(alpha,Q(H,U)),gamma=mul(base,L(v)),B=mul(beta,Q(S,U));
 const sig=sign(gamma,A);
 if(!sig)throw Error('mixed gamma zero');
 if(sig>0){
  const F=floor(dv(mul(L(v),gamma),mul(Q(v),sub(gamma,A))))-1n;
  if(F<1n)return;
  if(F>1000000n)throw Error('F envelope '+[u,e,v,F]);
  uniformStats.maxF=Math.max(uniformStats.maxF,Number(F));
  const dmax=F+1n+logq(v,2n*M*(F+1n)),w=v-1n,
   Nmax=dmax*H0*v*w*(F+1n)+S0*v*w,R=1n+2n*Nmax;
  const thresh1=4n*(1n+Nmax)*((dmax+1n)*H0+S0*w),
   thresh2=2n*M*R*R*(dmax+R+2n);
  const f0=1n+logq(v,thresh1>thresh2?thresh1:thresh2),
   d0=1n+S0*w/H0,d1=2n+logq(v,2n*v*v*M*(F+2n));
  const D0=d0>d1?d0:d1;
  for(let f=1n;f<=F;f++){
   const D=f+1n+logq(v,2n*M*(f+1n)),hi=f>=f0&&D>=D0?D0-1n:D;
   for(let d=1n;d<=hi;d++)cmpPair(e,v,H0,S0,U0,f,d,q+1n,0n);
  }
 }else{
  const delta=sub(A,gamma),slopeLow=sign(mul(B,Q(v)),mul(two,gamma))<=0;
  const R=1n+floor(dv(slopeLow?gamma:mul(two,gamma),delta));
  if(R>1000000000000n)throw Error('R envelope');
  uniformStats.maxR=Math.max(uniformStats.maxR,Number(R));
  if(R>q){
   const K0=3n+il(2n*M*(v+R+1n))+il(R);
   let k=1n;while(v**k<=M*R*R*((K0+1n)*(k+1n)+2n*R+1n))k++;
   const fmax=logq(v,2n*M*(v+k+1n)*R**(k-1n)),dmax=logq(v,2n*M*(R+k+1n)*v**(k-1n));
   uniformStats.maxF=Math.max(uniformStats.maxF,Number(fmax));
   uniformStats.maxD=Math.max(uniformStats.maxD,Number(dmax));
   for(let f=1n;f<=fmax;f++)for(let d=1n;d<=dmax;d++)
    if(f<k||d<k)cmpPair(e,v,H0,S0,U0,f,d,q+1n,R);
  }
  if(!slopeLow){if(mode==='lower')lateAffine(v,H0,S0,U0,R,gamma,delta,B);else compressedLate(v,H0,S0,U0,R,gamma,delta,B);}
 }
 const max=e+1n>AA?e+1n:AA;
 for(let r=q+2n;r<=max;r+=2n)if(vp(r)&&U0%r===0n){
  uniformStats.exceptions++;
  visit(H0,S0,U0,[v,r],st);
 }
}
function nextPrime(p){let q=p+2n;while(!vp(q))q+=2n;return q;}




const lateA={dRows:0,small:0,interval:0,zeroG:0,modq:0,modr:0,exactAfter:0,terminal:0};
function sFloor(x,y){if(y<=0n)throw Error('signed floor denominator');return x>=0n?x/y:-((-x+y-1n)/y);}
function lateAffine(v,H0,S0,U0,R,gamma,delta,B){
 const w=v-1n,T0=H0*v,Q0=S0*v*w,P1=H0*v*w;
 const E1=2n*U0*w*w-P1;
 const R0=R>v?R:v;
 if(E1<=0n||R0*E1<=2n*P1)throw Error('late affine sign');
 const Dplus=floor(dv(mul(B,Q(v)),gamma));
 const F=mul(Q(2n),mul(B,mul(L(v),Q(R+1n,R))));
 if(Dplus>3000n)throw Error('late affine d bound');
 for(let D=2n;D<=Dplus;D++){
  const Cplus=floor(dv(F,mul(delta,Q(D))));
  if(Cplus<2n)continue;
  if(Cplus>10000000n)throw Error('late affine c bound');
  lateA.dRows++;
  const d=D-1n,err=D*H0+S0*w;
  const maxN=d*P1*Cplus+Q0;
  const needed1=4n*(1n+maxN),needed2=R0+1n;
  const needed=(needed1>needed2?needed1:needed2)*err;
  let fSafe=1n,X=v;
  while(X<=needed){fSafe++;X*=v;}
  const cSafe=fSafe+1n;
  for(let C=2n;C<cSafe&&C<=Cplus;C++){
   lateA.small++;
   cmpPair(13n,v,H0,S0,U0,C-1n,d,R0+1n,0n);
  }
  const a=D*E1,b=D*T0-Q0;
  const h=d*P1-R0*a,j=Q0-d*T0-R0*b;
  if(a<=0n||h>=0n)throw Error('late affine coefficient');
  // g0=a*C+b>=0, and N0-R0*g0=h*C+j>=0.
  let lo=-sFloor(b,a),hi=sFloor(j,-h);
  if(lo<cSafe)lo=cSafe;if(hi>Cplus)hi=Cplus;
  let g0=a*lo+b,n0=d*(P1*lo-T0)+Q0;
  for(let C=lo;C<=hi;C++,g0+=a,n0+=d*P1){
   lateA.interval++;
   if(lateA.interval>60000000)throw Error('late affine workload guard');
   const f=C-1n;
   if(g0===0n){
    lateA.zeroG++;
    if(f>10000n)throw Error('late zero gap machine envelope');
    cmpPair(13n,v,H0,S0,U0,f,d,R0+1n,0n);
    continue;
   }
   const k=n0/g0,rem=n0%g0;
   function viable(r){
    if(r<=R0||!(r&1n)||!candidateV(r,d,v,H0,S0))return false;
    lateA.modq++;if(!candidateR(r,f,v,H0,S0))return false;
    lateA.modr++;return true;
   }
   if(!viable(k+1n)&&(rem||!viable(k)))continue;
   lateA.exactAfter++;
   if(f>10000n)throw Error('late revived candidate machine envelope');
   const [Hv,Sv,Uv]=loc(v,f),H=H0*Hv,S=S0*Sv,U=U0*Uv,G=D*(2n*U-H)-S;
   if(G<=0n)continue;
   const r=(d*H+S+G-1n)/G;
   if(r<=R0||!(r&1n)||!candidateV(r,d,v,H0,S0)||(H+S)%r)continue;
   lateA.terminal++;
   const [Hr,Sr,Ur]=loc(r,d);
   if(H*Hr+S*Sr===2n*U*Ur)throw Error('a13 late affine equality '+[v,f,r,d]);
  }
 }
}
const argv=process.argv.slice(2).filter(x=>x!=='--progress');
const near=new Set([71n,73n]),mode=argv[0]||'core',byP=[],qrows13=[],nearRows=[];
if(!['core','near','lower'].includes(mode)||mode!=='lower'&&argv.length>1||argv.length>3)throw Error('usage: core | near | lower lo hi [--progress]');
const same=(x,y)=>{if(JSON.stringify(x)!==JSON.stringify(y))throw Error('counter mismatch '+JSON.stringify(x));};
const table=[
 [71n,17n,88n,21139n,335544320n,1275193n,26130513920n],
 [71n,71n,20n,3079151n,25690112000n,9621019n,26974617600n],
 [73n,17n,198n,79115n,5435817984n,153437n,20031995904n],
 [73n,73n,44n,79115n,5435817984n,5117327n,61152952320n]
];
for(const [q,u,B,a,b,c,d] of table){
 const P=mul(alpha,mul(L(17n),L(q))),z=q-1n,w=u-1n,g=x=>mul(P,sub(Q(1n),Q(1n,w*x)));
 if(sign(mul(P,sub(sub(Q(1n),Q(1n,8000n)),Q(1n,150n*z))),A)<=0||
    sign(sub(A,g(B)),Q(a,b))!==0||sign(sub(g(B+1n),A),Q(c,d))!==0||
    sign(Q(a,b),add(Q(1n,1n<<18n),Q(1n,1n<<40n)))<=0||sign(Q(c,d),Q(1n,1n<<18n))<=0)throw Error('heavy envelope');
}
for(let r=1n;r<8n;r+=2n)for(let e=1n;e<=13n;e++){
 let h=0n;for(let j=0n;j<=e;j++)h+=(j+1n)*r**j;
 if(h%8n===0n)throw Error('residue table');
}
function row(p,b,lo,hi){
 const [H,S,U]=loc(p,b),la=mul(alpha,Q(H,U)),nu=mul(beta,Q(S,U)),delta=sub(A,la);
 const f0=floor(dv(nu,delta))+1n,D=f0<4n?4n:f0,mt=add(la,dv(nu,Q(D)));
 let q=lo,m=0;if(!(q&1n))q++;
 for(;q<=hi&&sign(mul(mt,mul(L(q),L(q))),A)>0;q+=2n)if(vp(q)){
   m++;mixed(p,b,q,q);
   if(progress&&m%1000===1)console.log('q',String(p),String(b),String(q),uniformStats.pairs,late.patterns,Date.now()-started);
 }
 if(mode==='core'&&q>hi&&sign(mul(mt,mul(L(q),L(q))),A)>0)throw Error('q cap machine envelope');
 qrows13.push([Number(p),Number(b),Number(D),Number(q-2n),m]);
}
const expectedLower={"17,32535":[32535,3485,[5606985,0,0,0,76801,0,0,0,15166,0],[0,0,0,0,0,0,0,0]],"32536,36000":[35999,333,[821139,212,0,0,805055,0,0,1141313310,26,17],[62499,754415,18475593,0,317,0,0,0]],"36001,65000":[64999,2669,[5647545,0,0,0,5598519,0,0,674831,16,14],[738364,5245017,4124603,0,48,0,0,0]],"65001,100000":[99999,3099,[4275617,0,0,0,4235458,0,0,130272,13,13],[932481,3890848,1926046,0,9,0,0,0]],"100001,130138":[130137,2580,[2687193,0,0,0,2687193,0,0,96447,0,0],[645036,2687193,851004,0,6,0,0,0]]};
let selection='';
if(mode==='core'){
 for(let p=3n;;p=nextPrime(p)){
  const qp=nextPrime(p),rp=nextPrime(qp),top=mul(alpha,L(p));
  if(sign(mul(top,mul(L(qp),L(rp))),A)<=0)break;
  byP.push(Number(p));
  if(sign(top,A)>0){
   for(let b=1n;b<100n;b++){
    const [H,,U]=loc(p,b);
    if(sign(mul(alpha,Q(H,U)),A)>=0||p===13n&&b===13n)break;
    if(b===99n)throw Error('first exponent envelope');
    row(p,b,qp,100000n);
   }
  }else for(let q=qp;sign(mul(top,mul(L(q),L(q))),A)>0;q=nextPrime(q)){
   if(p===17n&&near.has(q))continue;
   if(progress)console.log('support',String(p),String(q),Date.now()-started);
   const gg=mul(top,L(q));
   if(sign(gg,A)<0){
    for(let r=nextPrime(q);sign(mul(gg,L(r)),A)>0;r=nextPrime(r)){
     st.fullSupports++;visit(dH,dS,dU,[p,q,r],st);
    }
   }else{
    let E=1n;while(sign(mul(alpha,mul(localH(p,E),localH(q,E))),A)<=0)E*=2n;
    if(E>5000n)throw Error('mixed doubled envelope');
    for(const [u,v] of [[p,q],[q,p]])for(let e=1n;e<E;e++)mixed(u,e,v,q);
   }
  }
 }
}else if(mode==='near'){
  for(const q of near){
    for(let b=1n;b<80n;b++)mixed(17n,b,q,q);
    for(let c=1n;c<60n;c++)mixed(q,c,17n,q);
    nearRows.push([17,Number(q),79,59]);
  }
}else if(mode==='lower'){
  const lo=BigInt(argv[1]||17),hi=BigInt(argv[2]||32535);
  selection=[lo,hi].join(',');
  if(!Object.hasOwn(expectedLower,selection))throw Error('valid slices: 17 32535; 32536 36000; 36001 65000; 65001 100000; 100001 130138');
  row(13n,13n,lo,hi);
}else throw Error('mode');
console.log(JSON.stringify({mode,byP,qrows13,nearRows,uniformStats,late,lateA,st,elapsedMs:Date.now()-started,solutions:0}));

if(mode==='core'){
 same(byP,[3,5,7,11,13,17,19,23,29,31,37]);
 same(qrows13,[[7,1,9,3555,493],[11,1,4,101,21],[11,2,4,329,61],[11,3,5,11581,1388],[13,1,4,75,15],[13,2,4,127,25],[13,3,4,195,38],[13,4,4,287,55],[13,5,4,415,74],[13,6,4,613,106],[13,7,4,949,155],[13,8,4,1655,253],[13,9,4,4067,554],[13,10,5,7783,979],[13,11,7,18593,2122],[13,12,13,59715,6030]]);
 same(Object.values(uniformStats),[2526244,859320,45384,52,1512992,452,6,2214796,15088,74]);
 same(Object.values(late),[438458,83456,0,7,0,333885,0]);
 same([st.nodes,st.rays,st.checked,st.maxE,st.fullSupports,st.pairRayScreens,st.analyticFixed],[69229,7448,419,320,1121,8676090,28]);
}else if(mode==='near'){
 same(nearRows,[[17,71,79,59],[17,73,79,59]]);
 same(Object.values(uniformStats),[6807151,4587714,375474,112,2214264,448,3,961909,10455,161]);
 same(Object.values(late),[0,0,0,0,0,0,0]);
 same([st.nodes,st.rays,st.checked,st.maxE,st.fullSupports,st.pairRayScreens],[3,0,0,2,0,6]);
}else{
 const [last,rows,uni,lt]=expectedLower[selection];
 same(qrows13,[[13,13,180,last,rows]]);
 same(Object.values(uniformStats),uni);
 same(Object.values(lateA),lt);
 same(Object.values(late),[0,0,0,0,0,0,0]);
 same(st.nodes,0);
}
console.log(JSON.stringify({validated:mode,selection,solutions:0,elapsedMs:Date.now()-started}));
