'use strict';
// Exact a=12 resonant supports, smallest odd prime 13.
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
const aExp=12n,AA=aExp+1n,t=1n<<AA;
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
 if(dplus>3000n||lim>20000000n)throw Error('late cap');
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
   boundedAffine(v,q,H0,S0,U0,R,k,fmax,dmax);
  }
  if(!slopeLow)compressedLate(v,H0,S0,U0,R,gamma,delta,B);
 }
 const max=e+1n>AA?e+1n:AA;
 for(let r=q+2n;r<=max;r+=2n)if(vp(r)&&U0%r===0n){
  uniformStats.exceptions++;
  visit(H0,S0,U0,[v,r],st);
 }
}
function nextPrime(p){let q=p+2n;while(!vp(q))q+=2n;return q;}


const p=13n,qLow=17n;
const bits=n=>n.toString(2).length;
const Lg=17,Lj=13,Lw=4,Lp=4,Lpp=8;
function ceilLog(v,n){let i=0n,t=1n;while(t<n){t*=v;i++;}return i;}
function prefix(b){
 const [H,S,U]=loc(p,b),P=dH*H,S0=dS*S,M=2n*dU*U,delta=M-P,Mc=P+S0,B=b+1n,X=p**b;
 if(delta<=0n||S0>=4n*delta)throw Error('invalid p13 prefix');
 let lo=1n,hi=18n*(p-1n)*B;
 while(lo<hi){const q=(lo+hi+1n)/2n;
  if((4n*P+S0)*q*q>4n*M*(q-1n)**2n)lo=q;else hi=q-1n;}
 return {b,B,X,P,S0,M,delta,Mc,qcap:lo};
}
function adapt(m,qGiven=0n){
 const {B,X,P,S0,M,delta,Mc,qcap}=m;
 const qmin=qGiven||qLow,qmax=qGiven||qcap,Q=bits(qmax),L=bits(B);
 let up=M/delta,down=up;
 if(qGiven){
  if(delta*qGiven===M)throw Error('unexpected mixed equality');
  up=delta*qGiven>M?qGiven:qGiven+1n;
  down=delta*qGiven<M?qGiven:0n;
 }else{
  for(;up<=qmax;up++)if(vp(up)&&delta*up>M)break;
  if(down>qmax)down=qmax;
  for(;down>=qmin;down--)if(vp(down)&&delta*down<M)break;
 }
 let F=0n;
 for(const q of [qmin,down])if(q>=qmin&&q<=qmax&&delta*q<M){
   const f=P*q/((q-1n)*(M-delta*q));if(F<f)F=f;
 }
 const eMax=F?F+1n+ceilLog(qmin,2n*Mc*(F+2n)):0n;
 let R=0n,lateCD=0n;
 if(up<=qmax){
   const d=delta*up-M;
   R=1n+2n*P*up/d;
   lateCD=4n*S0*up/d;
 }
 let k=0n,fmax=0n,dmax=0n;
 if(R>=qmin){
  const K=3n+BigInt(bits(2n*Mc*(2n*R+1n)))+BigInt(bits(R));
  k=1n;let v=qmin;
  while(v<=Mc*R*R*((K+1n)*(k+1n)+2n*R+1n)){k++;v*=qmin;}
  fmax=ceilLog(qmin,2n*Mc*(R+k+1n)*R**(k-1n));
  dmax=k-1n+ceilLog(qmin,2n*Mc*(R+k+1n));
 }
 let cd=F*eMax>lateCD?F*eMax:lateCD;
 const w=k*(1n+(fmax>dmax?fmax:dmax));if(w>cd)cd=w;
 const T=bits(cd);
 const Y0=Math.max(T+Lg+Lpp+L,Lj+Lw+Lp+Q)+4;
 const R1=Math.max(T+Lg+Lpp+L+Y0+1,Lj+Lw+Lp+Y0+1);
 const R2=Math.max(T+Lg+Lpp+L+2*Q,Lj+Lw+Lp+2*Q);
 const Z1=Math.max(Lg+Lpp+L+2*Q+T+3,2*(Lj+Lw+Lp+2*Q+3),R2+1);
 const Y1=Math.max(Lg+Lpp+L+2*R2+T,Lj+Lw+Lp+Q+2*R2,Lg+Lpp+L+T+Z1+1,Lj+Lw+Lp+Q+Z1+1)+4;
 function medium(Ym,Rm){
   const Zm=Math.max(T+Lg+Lpp+L+Ym+1,Lj+Lw+Lp+Rm+Ym+1)+3;
   return [Math.max(Lg+2+T+Ym+Zm,Lj+Lw+2+Ym+Zm),Math.max(Lg+1+2*Rm+T+Ym,Lj+Lw+1+2*Rm+Ym)];
 }
 const need=Math.max(T+Lg+2*Q+4,Lg+1+T+Y0+3,
  ...medium(Y0,R1).map(x=>x+3), ...medium(Y1,R2).map(x=>x+3),
  Lg+1+2*Q+T+Z1+3,Lg+2*Q+2*R2+T+3);
 return bits(X)-1>=need;
}

const affine={groups:0,rectangular:0,interval:0,odd:0,modr:0,terminal:0};
function floorInt(x,y){if(y<=0n)throw Error('positive denominator required');return x>=0n?x/y:-((-x+y-1n)/y);}
function boundedAffine(v,q,H0,S0,U0,R,k,fmax,dmax){
 if(fmax>2000n||dmax>2000n)throw Error('bounded affine machine limits');
 let X=1n;const z=v-1n;
 for(let f=1n;f<=fmax;f++){
  X*=v;
  const maxD=f<k?dmax+1n:((k<dmax+1n)?k:dmax+1n);
  if(maxD<2n)continue;
  affine.groups++;
  affine.rectangular+=Number(maxD-1n);
  if(affine.groups>3000000||affine.rectangular>1000000000)throw Error('bounded affine workload guard');
  const Sq=(v*X-1n)/z,Uq=(f+1n)*X,Hq=(v*Uq-Sq)/z;
  const H=H0*Hq,S=S0*Sq,U=U0*Uq,E=2n*U-H;
  if(E<=0n)continue;
  let lo=S/E+1n,hi=maxD;if(lo<2n)lo=2n;
  function constrain(a,b,m){
   // Intersect with aD+b>=m, allowing negative slopes/offsets.
   if(a>0n){const x=-floorInt(b-m,a);if(x>lo)lo=x;}
   else if(a<0n){const x=floorInt(b-m,-a);if(x<hi)hi=x;}
   else if(b<m)hi=lo-1n;
  }
  // r>q iff (dH+S)-qg>0; r<=R iff (dH+S)-Rg<=0.
  constrain(H-q*E,(q+1n)*S-H,1n);
  constrain(R*E-H,H-(R+1n)*S,0n);
  for(let D=lo;D<=hi;D++){
   affine.interval++;
   const d=D-1n,g=D*E-S,N=d*H+S,r=(N+g-1n)/g;
   if(r<=q||r>R||g<=0n)throw Error('last-base interval mismatch');
   if(!(r&1n))continue;
   affine.odd++;
   if((H+S)%r)continue;
   affine.modr++;
   const [Hr,Sr,Ur]=loc(r,d);
   affine.terminal++;
   if(H*Hr+S*Sr===2n*U*Ur)throw Error('bounded affine equality '+[v,f,r,d]);
  }
 }
}
const argv=process.argv.slice(2).filter(x=>x!=='--progress');
const blo=BigInt(argv[0]||1),bhi=BigInt(argv[1]||40);
const expected={"1,40":[[0,0,4599],[87525,2125586,1154337,577331,1145,1145],[404431,219661,337,0,153870,0,0,9957653,2262,45],[21,0,0,0,0,21,0]],"41,80":[[0,0,11801],[386510,15818441,9025159,4512571,3868,3868],[1293510,533678,339,0,710622,0,0,11073689,1952,73],[129,0,0,0,0,129,0]],"81,120":[[0,1177,17243],[861770,49894214,28935591,14463643,7679,7679],[2999179,1249877,492,0,1658106,0,0,82664502,3172,96],[324,0,0,0,0,324,0]],"121,157":[[3,14590,6112],[554271,38268244,21291021,10642146,4553,4553],[3929908,2688363,712,0,1063670,0,0,31007190,8880,112],[206,0,0,0,0,206,0]],"158,169":[[11,732,0],[0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0]]};
const scope=[blo,bhi].join(',');
if(!Object.hasOwn(expected,scope))throw Error('allowed slices: 1 40; 41 80; 81 120; 121 157; 158 169');
const psMax=18*12*615,sieve=new Uint8Array(psMax+1),primes=[];
for(let q=2;q<=psMax;q++)if(!sieve[q]){
 if(q>=17)primes.push(BigInt(q));
 for(let d=q*q;d<=psMax;d+=q)sieve[d]=1;
}
const coverage={rowFreeze:0,supportFreeze:0,replayed:0};
for(let b=blo;b<=bhi;b++){
 const m=prefix(b);
 if(adapt(m)){coverage.rowFreeze++;continue;}
 for(const q of primes){
  if(q>m.qcap)break;
  if(adapt(m,q)){coverage.supportFreeze++;continue;}
  coverage.replayed++;mixed(p,b,q,q);
  if(uniformStats.pairs>40000000||late.patterns>50000000)throw Error('mixed workload guard');
 }
 if(progress&&b%10n===0n)console.log('row',String(b),coverage.replayed,affine.groups,uniformStats.pairs,late.patterns,Date.now()-started);
}
const got=[Object.values(coverage),Object.values(affine),Object.values(uniformStats),Object.values(late)];
if(JSON.stringify(got)!==JSON.stringify(expected[scope])||st.nodes!==0)throw Error('counter mismatch '+JSON.stringify(got));
console.log(JSON.stringify({blo:Number(blo),bhi:Number(bhi),coverage,affine,uniformStats,late,st,solutions:0,validated:true,elapsedMs:Date.now()-started}));
