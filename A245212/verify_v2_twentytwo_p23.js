'use strict';
// Exact a=22 resonance at p=23, with the lifted last-prime ceiling.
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
const aExp=22n,AA=aExp+1n,t=1n<<AA;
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
 for(let d=1n;d<dplus&&d<lim;d++){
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
  if(F>10000000n)throw Error('F envelope '+[u,e,v,F]);
  uniformStats.maxF=Math.max(uniformStats.maxF,Number(F));
  const dmax=F+1n+logq(v,2n*M*(F+1n)),w=v-1n,
   Nmax=dmax*H0*v*w*(F+1n)+S0*v*w,R=1n+2n*Nmax;
  const thresh1=4n*(1n+Nmax)*((dmax+1n)*H0+S0*w),
   thresh2=2n*M*R*R*(dmax+R+2n);
  const f0=1n+logq(v,thresh1>thresh2?thresh1:thresh2),
   d0=1n+S0*w/H0,d1=2n+logq(v,2n*v*v*M*(F+2n));
  const D0=d0>d1?d0:d1;
  let lastF=F;
  if(H0>S0*w){
   const Cplus=F+1n,Dplus=dmax+1n;
   const Eerr=Dplus*H0+S0*w,Rcap=2n*(Nmax+1n)+1n;
   const Z0=8n*(H0*v*v*Cplus+S0*w*v*Rcap);
   const tests=[2n*Eerr,8n*(H0*Dplus+S0*w)*Rcap*Rcap,8n*(H0*Dplus+S0*w)*Z0];
   const bound=tests.reduce((a,b)=>a>b?a:b);
   let x=v,f0=1n;while(x<=bound){x*=v;f0++;}
   if(f0<=F){lastF=f0-1n;positiveTail.applied++;positiveTail.pruned+=Number(F-lastF);
    positiveTail.maxBefore=Math.max(positiveTail.maxBefore,Number(F));
    positiveTail.maxAfter=Math.max(positiveTail.maxAfter,Number(lastF));}
  }
  if(lastF>100000n)throw Error('positive replay workload guard '+[u,e,v,lastF]);
  for(let f=1n;f<=lastF;f++){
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
   boundedJump(v,q,H0,S0,U0,R,k,fmax,dmax);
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





const jump={groups:0,rectangular:0,interval:0,ceilings:0,odd:0,modr:0,reverse:0,terminal:0,degenerate:0};
function floorInt(x,y){if(y<=0n)throw Error('signed floor denominator');return x>=0n?x/y:-((-x+y-1n)/y);}
function ceilingRunEnd(D,hi,g,N,r,E,H){
 const upper=r*g-N,slope=r*E-H;
 if(upper<0n||upper>=g)throw Error('ceiling slack mismatch');
 let end=hi;
 if(slope<0n){const bound=D+upper/(-slope);if(bound<end)end=bound;}
 else if(slope>E){const bound=D+(g-upper-1n)/(slope-E);if(bound<end)end=bound;}
 if(end<D)throw Error('empty ceiling run');
 return end;
}
// Signed slopes, possible changing endpoints, and exact inverse controls.
for(let h=1n;h<=6n;h++)for(let s=1n;s<=6n;s++)for(let e=1n;e<=6n;e++)
 for(let d=2n;d<=12n;d++)if(d*e>s){
  const g=d*e-s,N=(d-1n)*h+s,r=(N+g-1n)/g;
  const limit=ceilingRunEnd(d,12n,g,N,r,e,h);
  let brute=d;
  while(brute<12n){
   const u=brute+1n,gg=u*e-s,nn=(u-1n)*h+s;
   if((nn+gg-1n)/gg!==r)break;
   brute=u;
  }
  if(limit!==brute)throw Error('ceiling run control');
 }
for(const r of [3n,13n,29n,101n])for(let d=1n;d<=8n;d++){
 const [Hr,Sr,Ur]=loc(r,d),H=2n*Ur,S=2n*Ur,U=Hr+Sr;
 const z=(r-1n)*S-H,T=2n*U*(r-1n)-r*H;
 if(z===0n||T===0n||r*z/((r-1n)*T)!==d+1n)throw Error('inverse ray control');
}

const proxyStats={columns:0,runs:0,rebuilds:0},plainWeights=process.argv.includes('--plain-weights');
function sgnExact(a){return a>0n?1:a<0n?-1:0;}
function proxyScale(v,H,S,dmax,R) {
 return 1n+(R+1n)*((dmax+1n)*H+S*(v-1n));
}
function proxyValues(v,c,H,S,U,Y) {
 const w=v-1n,C=c+1n;
 return [H*(v*(w*C-1n)*Y+1n),S*w*(v*Y-1n),U*C*w*w*Y];
}
for(const v of [3n,5n,11n])for(const rmax of [17n,31n])for(const dmax of [4n,9n])
 for(let c=4n;c<=10n;c++)for(const [H0,S0,U0] of [[11n,3n,6n],[4n,3n,3n],[11n,7n,7n],[12n,8n,6n]]){
  const Y=v**c,P=proxyScale(v,H0,S0,dmax,rmax);
  if(Y<P)continue;
  const [H,S,U]=proxyValues(v,c,H0,S0,U0,P),[h,s,u]=proxyValues(v,c,H0,S0,U0,Y);
  for(let D=2n;D<=dmax+1n;D++){
   const g=D*(2n*U-H)-S,gg=D*(2n*u-h)-s,N=(D-1n)*H+S,NN=(D-1n)*h+s;
   if(sgnExact(g)!==sgnExact(gg))throw Error('proxy gap control');
   for(let r=v;r<=rmax;r++)if(sgnExact(r*g-N)!==sgnExact(r*gg-NN))throw Error('proxy affine control');
  }
 }

function boundedJump(v,q,H0,S0,U0,R,k,fmax,dmax){
 if(fmax>2000n||dmax>2000n)throw Error('bounded jump machine limits');
 let X=1n,proxied=false;const z=v-1n,P=proxyScale(v,H0,S0,dmax,R);
 for(let f=1n;f<=fmax;f++){
  if(!proxied){X*=v;if(!plainWeights&&X>=P)proxied=true;}
  const maxD=f<k?dmax+1n:((k<dmax+1n)?k:dmax+1n);
  if(maxD<2n)continue;
  jump.groups++;jump.rectangular+=Number(maxD-1n);
  if(jump.groups>4000000||jump.rectangular>1000000000)throw Error('bounded jump workload guard');
  let exact;
  if(!proxied){
   const Sq=(v*X-1n)/z,Uq=(f+1n)*X,Hq=(v*Uq-Sq)/z;
   exact=[H0*Hq,S0*Sq,U0*Uq];
  }else proxyStats.columns++;
  const [H,S,U]=proxied?proxyValues(v,f,H0,S0,U0,P):exact,E=2n*U-H;
  if(E<=0n)continue;
  let lo=S/E+1n,hi=maxD;if(lo<2n)lo=2n;
  function constrain(a,b,m){
   if(a>0n){const x=-floorInt(b-m,a);if(x>lo)lo=x;}
   else if(a<0n){const x=floorInt(b-m,-a);if(x<hi)hi=x;}
   else if(b<m)hi=lo-1n;
  }
  constrain(H-q*E,(q+1n)*S-H,1n);
  constrain(R*E-H,H-(R+1n)*S,0n);
  let D=lo;
  while(D<=hi){
   const g=D*E-S,N=(D-1n)*H+S,r=(N+g-1n)/g;
   if(r<=q||r>R||g<=0n)throw Error('last-base interval mismatch');
   const end=ceilingRunEnd(D,hi,g,N,r,E,H);
   jump.ceilings++;jump.interval+=Number(end-D+1n);if(proxied)proxyStats.runs++;
   if(r&1n){
    jump.odd++;
    if(proxied?candidateR(r,f,v,H0,S0):(H+S)%r===0n){
     if(!exact){const [h,s,u]=loc(v,f);exact=[H0*h,S0*s,U0*u];proxyStats.rebuilds++;}
     const [h,s,u]=exact;
     if((h+s)%r!==0n){D=end+1n;continue;}
     jump.modr++;
     const A0=(r-1n)*s-h,T=2n*u*(r-1n)-r*h;
     let test=0n;
     if(A0===0n&&T===0n){jump.degenerate++;test=D;}
     else if(A0!==0n&&T!==0n&&(A0>0n)===(T>0n)){
      const rev=r*A0/((r-1n)*T);
      if(D<=rev&&rev<=end){jump.reverse++;test=rev;}
     }
     if(test){
      const [Hr,Sr,Ur]=loc(r,test-1n);
      jump.terminal++;
      if(h*Hr+s*Sr===2n*u*Ur)throw Error('bounded jump equality '+[v,f,r,test-1n]);
     }
    }
   }
   D=end+1n;
  }
 }
}


const p=23n,qLow=29n;
const bits=n=>n.toString(2).length;
const Lg=28,Lj=23,Lw=5,Lp=5,Lpp=10;
function ceilLog(v,n){let i=0n,t=1n;while(t<n){t*=v;i++;}return i;}
function prefix(b){
 const [H,S,U]=loc(p,b),P=dH*H,S0=dS*S,M=2n*dU*U,delta=M-P,Mc=P+S0,B=b+1n,X=p**b;
 if(delta<=0n||S0>=4n*delta)throw Error('invalid p23 prefix');
 let lo=1n,hi=18n*(p-1n)*B;
 while(lo<hi){const q=(lo+hi+1n)/2n;
  if((4n*P+S0)*q*q>4n*M*(q-1n)**2n)lo=q;else hi=q-1n;}
 if(M%delta===0n&&M/delta>=qLow&&M/delta<=lo&&vp(M/delta))throw Error('mixed equality at an admissible support');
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

// Return true iff the supplied branch envelope is analytically impossible.
function freezeEnvelope(m,q,T,F,D,R=0n){
 if(T<4n||F<2n||D<2n)return true;
 const {B,X}=m,w=p-1n,G=dH,J=dS,q2=q*q,hp=p*p*B,sp=w*p;
 const tail=x=>1n+3n*x/p;
 const cut=(e)=>3n*e<p*X;
 const A=G*T+J*w;
 function low(y,r){
  const Z=tail((2n*G*hp*F+2n*J*sp*r)*y);
  return cut(4n*A*y*Z)&&cut(2n*A*y*r*r);
 }
 function mixed(r,ymin=0n){
  if(r<=q)return true;
  const r2=r*r;
  const hz=G*hp*q2*F,sz=J*sp*q2;
  let zs=tail(hz+sz*r);
  // For Z>r, r/Z<=1/sqrt(Z); neither test truncates bases.
  const bs=6n*sz;
  const alt=[1n+6n*hz/p,1n+bs*bs/(p*p),r].reduce((a,b)=>a>b?a:b);
  if(alt<zs)zs=alt;
  const ys0=tail((2n*G*hp*D+2n*J*sp*q)*zs);
  const ys1=tail(G*hp*r2*D+J*sp*q*r2);
  const ys=ys0>ys1?ys0:ys1;
  return cut(2n*A*q2*zs)&&cut(A*q2*r2)&&(ymin>=ys||low(ys,r));
 }
 if(R)return mixed(R);
 const yg=1n+4n*(G*hp*D+J*sp*q)/p;
 if(4n*A*q2>=p*X||4n*(2n*A*yg)>=p*X)return false;
 const rlo=1n+2n*(2n*G*hp*T+2n*J*sp)*yg/p;
 const rhi=1n+2n*(G*hp*q2*T+J*sp*q2)/p;
 return low(yg,rlo)&&mixed(rhi,yg);
}
function sharpen(m,q){
 const {P,S0,M,delta,Mc}=m, gap=M-delta*q;
 if(gap===0n)throw Error('mixed equality');
 const U=2n*P;
 if(gap>0n){
  const F=P*q/((q-1n)*gap),D=F+1n+ceilLog(q,2n*Mc*(F+2n));
  return freezeEnvelope(m,q,F*D,F,D)?0:1;
 }
 const slopeLow=S0*(q-1n)<=U;
 const R=1n+(slopeLow?P:U)*q/(-gap);
 let mask=0;
 if(R>q) {
  const K=3n+BigInt(bits(2n*Mc*(q+R+1n)))+BigInt(bits(R));
  let k=1n,v=q;
  while(v<=Mc*R*R*((K+1n)*(k+1n)+2n*R+1n)){k++;v*=q;}
  const F=1n+ceilLog(q,2n*Mc*(q+k+1n)*R**(k-1n));
  const D=k+ceilLog(q,2n*Mc*(R+k+1n));
  const T=k*(F>D?F:D);
  if(!freezeEnvelope(m,q,T,F,D,R))mask|=2;
 }
 if(!slopeLow) {
  const T=4n*S0*q/(-gap),D=S0*(q-1n)/P;
  if(!freezeEnvelope(m,q,T,T/2n,D<T/2n?D:T/2n))mask|=4;
 }
 return mask;
}

const reason={noNextPrime:0,slopeHighImpossible:0,boundedFreeze:0,positiveFreeze:0};
function negativeCap(m,q){
 const {P,S0,M,delta}=m,x=q-1n;
 if(delta*q<=M)throw Error('not a negative mixed gap');
 const lift=S0*x>2n*P?S0*x-2n*P:0n;
 const num=q*(4n*P*x+lift),den=4n*M*x*x;
 if(num>=den)throw Error('lifted limit misses target');
 if(num*(q+2n)<=den*(q+1n))return 0n;
 return den/(den-num);
}
function sharpenNew(m,q,count=false){
 const {P,S0,M,delta,Mc}=m,gap=M-delta*q;
 if(gap===0n)throw Error('zero mixed gap');
 if(gap>0n){
  const F=P*q/((q-1n)*gap),D=F+1n+ceilLog(q,2n*Mc*(F+2n));
  if(freezeEnvelope(m,q,F*D,F,D)){
   if(count)reason.positiveFreeze++;
   return 0;
  }
  return 1;
 }
 const R=negativeCap(m,q);
 if(R<=q+1n){
  if(count){reason.noNextPrime++;if(S0*(q-1n)>2n*P)reason.slopeHighImpossible++;}
  return 0;
 }
 const K=3n+BigInt(bits(2n*Mc*(q+R+1n)))+BigInt(bits(R));
 let k=1n,v=q;
 while(v<=Mc*R*R*((K+1n)*(k+1n)+2n*R+1n)){k++;v*=q;}
 const F=1n+ceilLog(q,2n*Mc*(q+k+1n)*R**(k-1n));
 const D=k+ceilLog(q,2n*Mc*(R+k+1n));
 const T=k*(F>D?F:D);
 if(freezeEnvelope(m,q,T,F,D,R)){
  if(count)reason.boundedFreeze++;
  return 0;
 }
 return 2;
}


const argv=process.argv.slice(2).filter(x=>x!=='--progress'),scope=argv.join(' ')||'1';
const ranges=[[1,30],[31,60],[61,90],[91,115],[116,160]],which=Number(scope)-1;
if(!Number.isInteger(which)||which<0||which>=ranges.length||String(which+1)!==scope||plainWeights)throw Error('choose slice 1..5');
const positiveTail={applied:0,pruned:0,maxBefore:0,maxAfter:0},coverage={rowFreezes:0,supportFreezes:0,oldFreeze:0,liftedNoSupport:0,positive:0,bounded:0};
const psMax=18*22*890,sieve=new Uint8Array(psMax+1),primes=[];
for(let q=2;q<=psMax;q++)if(!sieve[q]){
 if(q>=29)primes.push(BigInt(q));
 for(let j=q*q;j<=psMax;j+=q)sieve[j]=1;
}
for(let i=ranges[which][0];i<=ranges[which][1];i++){
 const b=BigInt(i),m=prefix(b);
 if(adapt(m)){coverage.rowFreezes++;continue;}
 for(const q of primes){
  if(q>m.qcap)break;
  if(adapt(m,q)){coverage.supportFreezes++;continue;}
  if(!sharpen(m,q)){coverage.oldFreeze++;continue;}
  const which=sharpenNew(m,q,true);
  if(!which){coverage.liftedNoSupport++;continue;}
  if(which===1){coverage.positive++;mixed(p,b,q,q);continue;}
  coverage.bounded++;
  const H=m.P,S=m.S0,U=m.M/2n,M=m.Mc,R=negativeCap(m,q);
  if(R<=q+1n||R>100000000n)throw Error('negative prime cap guard');
  const K=3n+il(2n*M*(q+R+1n))+il(R);
  let k=1n;while(q**k<=M*R*R*((K+1n)*(k+1n)+2n*R+1n))k++;
  const fmax=logq(q,2n*M*(q+k+1n)*R**(k-1n)),dmax=k-1n+logq(q,2n*M*(R+k+1n));
  boundedJump(q,q,H,S,U,R,k,fmax,dmax);
 }
 if(progress&&i%10===0)console.log('row',i,JSON.stringify(coverage),Date.now()-started);
}
const expected={"1":[[1,30],[0,0,943,1055,916,1648],[1055,1045,0,0],[31652,499206,1776],[183527,41071,49,0,140898,1,0,0,657,0],[0,0,0,0,0,0,0],[54793,1315248,1086382,1042271,521791,914,142,142,0],[42,4990,657,62],[0,0,0,0,0,0,0,0,0,0]],"2":[[31,60],[0,0,2601,2592,2272,4106],[2592,2581,0,0],[125507,3198906,5645],[792540,136977,61,0,646953,0,0,0,1306,0],[0,0,0,0,0,0,0],[225377,8749503,7593972,7360187,3680749,3179,321,321,0],[44,11705,1306,96],[0,0,0,0,0,0,0,0,0,0]],"3":[[61,90],[0,0,8762,4028,3491,1704],[4028,4026,0,0],[64667,2035399,2809],[1841975,319522,107,0,1512646,0,0,0,1937,0],[0,0,0,0,0,0,0],[117291,5624005,4957366,4796992,2398290,1598,139,139,0],[62,23353,1937,129],[0,0,0,0,0,0,0,0,0,0]],"4":[[91,115],[0,44,13844,2675,3100,0],[2675,2675,0,0],[0,0,0],[2508438,450079,87,0,2044023,0,0,0,2464,0],[0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0],[49,24917,2464,156],[0,0,0,0,0,0,0,0,0,0]],"5":[[116,160],[6,22242,16588,0,63,0],[0,0,0,0],[0,0,0],[880133,306072,47,0,568044,0,0,0,2833,0],[0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0],[26,21840,2833,176],[0,0,0,0,0,0,0,0,0,0]]};
const got=[ranges[which],Object.values(coverage),Object.values(reason),Object.values(proxyStats),Object.values(uniformStats),Object.values(late),Object.values(jump),Object.values(positiveTail),Object.values(st)];
if(JSON.stringify(got)!==JSON.stringify(expected[scope]))throw Error('literal p23 replay scope mismatch '+JSON.stringify(got));
console.log(JSON.stringify({scope,validated:true,range:ranges[which],coverage,reason,proxyStats,uniformStats,late,jump,positiveTail,st,solutions:0,elapsedMs:Date.now()-started}));
