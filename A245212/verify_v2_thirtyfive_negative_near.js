'use strict';
// Exact a=26 with exact periodic exponent masks.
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
const aExp=35n,AA=aExp+1n,t=1n<<AA;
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

function tw(n){if(n<=0n)throw Error('v2 domain');let k=0n;while(!(n&1n)){k++;n>>=1n;}return k;}
function parityProduct(H,S,W,threshold){
 const h0=tw(H),s0=tw(S),w0=tw(W);
 function possible(C,D){
  const evenC=!(C&1n),evenD=!(D&1n),vc=tw(C),vd=tw(D);
  const h=h0+vc+tw(C+1n)+vd+tw(D+1n)-2n,w=w0+vc+vd;
  if(!evenC&&!evenD)return h===s0?w>h:(h<s0?h:s0)===w;
  const sm=s0+(evenC?vc:0n)+(evenD?vd:0n);
  if(h===w)return true;
  return (h<w?h:w)>=sm;
 }
 for(let F=threshold;F<=4096n;F++)for(let C=2n;C*C<=F;C++)if(F%C===0n&&possible(C,F/C))return F;
 throw Error('parity floor exceeds machine bound');
}
function sharpenPrefix(p,b){
 const [h,s,u]=loc(p,b),H=dH*h,S=dS*s,W=2n*dU*u,delta=W-H;
 if(delta<=0n)throw Error('prefix sign');
 const f0=S/delta+1n,D0=f0<4n?4n:f0,F=parityProduct(H,S,W,D0);
 const signAbove=q=>(F*H+S)*q*(q+2n)>F*W*(q-1n)*(q+1n);
 let lo=2n,hi=2n;while(signAbove(hi))hi*=2n;
 while(lo<hi){const q=(lo+hi+1n)/2n;if(signAbove(q))lo=q;else hi=q-1n;}
 return [D0,F,lo];
}

function productBound(H,S,W){
 const gap=W-H;if(gap<=0n)throw Error('fixed prefix outside target');
 const b=S/gap+1n;return parityProduct(H,S,W,b<4n?4n:b);
}
function lowerD(F,C){const z=(F+C-1n)/C;return z<2n?2n:z;}


function gcdSmall(a,b){while(b){[a,b]=[b,a%b];}return a;}
function localResidues(m){
 const unit=Array.from({length:m-1},(_,i)=>i+1).filter(a=>gcdSmall(a,m)===1);
 const P=m*unit.length,table=new Map();
 if(m%2===0||m>27)throw Error('small odd modulus guard');
 for(const x of unit){
  let xp=1,s=0,h=0;const arr=[[0,0,0]];
  for(let E=1;E<=P;E++){
   s=(s+xp)%m;h=(h+E*xp)%m;
   const U=E*xp%m;
   xp=xp*x%m;
   if(E<P)arr.push([h,s,U]);else if(h||s||U||xp!==1)throw Error('local exponent period');
  }
  table.set(x,arr);
 }
 return {m,P,unit,table};
}
const modTables=[3,5,7,9,11,13,25,27].map(localResidues);
function mixedResidues(H,S,W,mods=modTables){
 return mods.map(z=>({...z,H:Number(H%BigInt(z.m)),S:Number(S%BigInt(z.m)),W:Number(W%BigInt(z.m))}));
}

function parityGivenQ(vs,C,D,q2){
 const [h0,s0,w0]=vs,vc=tw(C),vd=tw(D);
 const h=h0+vc+tw(C+1n)+vd+tw(D+1n)-2n,w=w0+vc+vd;
 const known=s0+((C&1n)?0n:vc-1n+q2);
 if(D&1n)return h===known?w>h:(h<known?h:known)===w;
 return h===w||(h<w?h:w)>=known+vd;
}
function cachedResidues(H,S,W){
 const tab=mixedResidues(H,S,W);
 return tab.map(z=>({...z,cache:new Map()}));
}
function knownQPossible(tables,C,D,q){
 for(const {m,P,unit,table,H,S,W,cache} of tables){
  const qm=Number(q%BigInt(m));
  if(!table.has(qm))continue;
  const c=Number(C%BigInt(P)),d=Number(D%BigInt(P)),key=c*P+d;
  let allowed=cache.get(key);
  if(allowed===undefined){
   allowed=0;
   for(const v of unit){
    const [hv,sv,uv]=table.get(v)[c],A=H*hv,B=S*sv,C0=W*uv;
    for(const r of unit){
     const [hr,sr,ur]=table.get(r)[d];
     if((A*hr+B*sr-C0*ur)%m===0){allowed|=1<<v;break;}
    }
   }
   cache.set(key,allowed);
  }
  if(!(allowed&(1<<qm)))return false;
 }
 return true;
}
function finiteProductWindow(H,S,W,F0,tables,vs,q){
 const x=q*(q+2n),g=W*(q-1n)*(q+1n)-H*x;
 if(g<=0n)return 2;
 const upper=(S*x-1n)/g;
 if(upper>64n)return 2;
 const q2=tw(q+1n);
 for(let F=F0;F<=upper;F++)for(let C=2n;C<=F/2n;C++)if(F%C===0n){
  const D=F/C;
  if(parityGivenQ(vs,C,D,q2)&&knownQPossible(tables,C,D,q))return 1;
 }
 return 0;
}

function compressedLate(v,H0,S0,U0,capR,gamma,delta,B,Ffloor){
 const dplus=floor(dv(mul(B,Q(v)),gamma)),w=v-1n;
 const F=mul(Q(2n),mul(B,mul(L(v),Q(capR+1n,capR))));
 const lim = floor(dv(F,mul(delta,Q(2n))));
 if(dplus>4000n||lim>20000000n)throw Error('late cap');
 for(let d=1n;d<dplus&&d<lim;d++){
  const fplus=floor(dv(F,mul(delta,Q(d+1n))));
  const flo=lowerD(Ffloor,d+1n)-1n;
  if(fplus<=flo)continue;
  const err=(d+1n)*H0+S0*w, maxN=d*H0*v*w*fplus+S0*v*w;
  let safe=1n,X0=v;
  while(X0<=4n*(1n+maxN)*err){safe++;X0*=v;}
  for(let f=flo;f<fplus;f++){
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
 const Ffloor=productBound(H0,S0,2n*U0);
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
   for(let d=lowerD(Ffloor,f+1n)-1n;d<=hi;d++)cmpPair(e,v,H0,S0,U0,f,d,q+1n,0n);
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
   boundedJump(v,q,H0,S0,U0,R,k,fmax,dmax,Ffloor);
  }
  if(!slopeLow)compressedLate(v,H0,S0,U0,R,gamma,delta,B,Ffloor);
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

const proxyStats={columns:0,runs:0,rebuilds:0};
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


const maskStats={columns:0,emptyColumns:0,skippedD:0,inverseRejects:0};
const plainD=process.argv.includes('--plain-d');
function maskProfiles(H,S,W,v){
 if(plainD)return [];
 return mixedResidues(H,S,W,modTables.filter(z=>[5,7,9,11].includes(z.m))).flatMap(z=>{
  const x=Number(v%BigInt(z.m)),line=z.table.get(x);
  return line?[{...z,line,masks:new Map()}]:[];
 });
}
function periodicMask(z,c){
 const i=c%z.P,old=z.masks.get(i);
 if(old!==undefined)return old;
 const {m,P,H,S,W,unit,table,line}=z,[hv,sv,uv]=line[i],a=H*hv,b=S*sv,k=W*uv;
 const ok=new Uint8Array(P);let total=0;
 for(let d=0;d<P;d++)for(const r of unit){
  const [hr,sr,ur]=table.get(r)[d];
  if((a*hr+b*sr-k*ur)%m===0){ok[d]=1;total++;break;}
 }
 if(!total){z.masks.set(i,null);return null;}
 if(total===P){z.masks.set(i,false);return false;}
 const skip=new Uint16Array(P);
 let distance=P;
 for(let d=2*P-1;d>=0;d--){
  distance=ok[d%P]?0:distance+1;
  if(d<P)skip[d]=distance;
 }
 const out={P,skip};z.masks.set(i,out);return out;
}
function seekD(D,hi,masks){
 const lo=Number(D),max=Number(hi);
 if(!Number.isSafeInteger(lo)||!Number.isSafeInteger(max)||max>2001)throw Error('periodic exponent machine guard');
 let c=lo;
 while(c<=max){
  let n=0;
  for(const z of masks){const d=z.skip[c%z.P];if(d>n)n=d;}
  if(!n)break;
  c+=n;
 }
 c=Math.min(c,max+1);
 if(c>lo)maskStats.skippedD+=c-lo;
 return BigInt(c);
}
function maskAccept(D,masks){const d=Number(D);return masks.every(z=>z.skip[d%z.P]===0);}

function boundedJump(v,q,H0,S0,U0,R,k,fmax,dmax,Ffloor){
 if(fmax>2000n||dmax>2000n)throw Error('bounded jump machine limits');
 let X=1n,proxied=false;const z=v-1n,P=proxyScale(v,H0,S0,dmax,R),profiles=maskProfiles(H0,S0,2n*U0,v);
 for(let f=1n;f<=fmax;f++){
  if(!proxied){X*=v;if(X>=P)proxied=true;}
  const maxD=f<k?dmax+1n:((k<dmax+1n)?k:dmax+1n);
  const minD=lowerD(Ffloor,f+1n);
  if(maxD<minD)continue;
  jump.groups++;jump.rectangular+=Number(maxD-minD+1n);
  if(jump.groups>4000000||jump.rectangular>1000000000)throw Error('bounded jump workload guard');
  let exact;
  if(!proxied){
   const Sq=(v*X-1n)/z,Uq=(f+1n)*X,Hq=(v*Uq-Sq)/z;
   exact=[H0*Hq,S0*Sq,U0*Uq];
  }else proxyStats.columns++;
  const [H,S,U]=proxied?proxyValues(v,f,H0,S0,U0,P):exact,E=2n*U-H;
  if(E<=0n)continue;
  let lo=S/E+1n,hi=maxD;if(lo<minD)lo=minD;
  function constrain(a,b,m){
   if(a>0n){const x=-floorInt(b-m,a);if(x>lo)lo=x;}
   else if(a<0n){const x=floorInt(b-m,-a);if(x<hi)hi=x;}
   else if(b<m)hi=lo-1n;
  }
  constrain(H-q*E,(q+1n)*S-H,1n);
  constrain(R*E-H,H-(R+1n)*S,0n);
  if(lo>hi)continue;
  jump.interval+=Number(hi-lo+1n);
  const masks=profiles.map(m=>periodicMask(m,Number(f+1n)));
  if(masks.some(z=>z===null)){
   maskStats.columns++;maskStats.emptyColumns++;maskStats.skippedD+=Number(hi-lo+1n);continue;
  }
  const active=masks.filter(Boolean);if(active.length)maskStats.columns++;
  const next=d=>active.length?seekD(d,hi,active):d;
  let D=next(lo);
  while(D<=hi){
   const g=D*E-S,N=(D-1n)*H+S,r=(N+g-1n)/g;
   if(r<=q||r>R||g<=0n)throw Error('last-base interval mismatch');
   const end=ceilingRunEnd(D,hi,g,N,r,E,H);
   jump.ceilings++;if(proxied)proxyStats.runs++;
   if(r&1n){
    jump.odd++;
    if(proxied?candidateR(r,f,v,H0,S0):(H+S)%r===0n){
     if(!exact){const [h,s,u]=loc(v,f);exact=[H0*h,S0*s,U0*u];proxyStats.rebuilds++;}
     const [h,s,u]=exact;
     if((h+s)%r!==0n){D=next(end+1n);continue;}
     jump.modr++;
     const A0=(r-1n)*s-h,T=2n*u*(r-1n)-r*h;
     let test=0n;
     if(A0===0n&&T===0n){jump.degenerate++;test=D;}
     else if(A0!==0n&&T!==0n&&(A0>0n)===(T>0n)){
      const rev=r*A0/((r-1n)*T);
      if(D<=rev&&rev<=end){if(maskAccept(rev,active)){jump.reverse++;test=rev;}else maskStats.inverseRejects++;}
     }
     if(test){
      const [Hr,Sr,Ur]=loc(r,test-1n);
      jump.terminal++;
      if(h*Hr+s*Sr===2n*u*Ur)throw Error('bounded jump equality '+[v,f,r,test-1n]);
     }
    }
   }
   D=next(end+1n);
  }
 }
}


function maxN(...xs){return xs.reduce((a,b)=>a>b?a:b);}
function logBin(q,x) {
 let lo=0n,hi=il(x);
 while(lo<hi){const m=(lo+hi)/2n;if(q**m>=x)hi=m;else lo=m+1n;}
 return lo;
}

function commonNear(p,q,bb,cc){
 let lim=1n;
 for(;;){
  const [h,,u]=loc(p,lim),[k,,v]=loc(q,lim);
  if(dH*h*k>AA*t*u*v)break;
  lim*=2n;if(lim>16384n)throw Error('near doubling scope');
 }
 if(lim>16384n)throw Error('near lim '+[p,q,lim]);
 let Bmax=0n,Cmax=0n,Dmax=0n,npos=0,nneg=0;
 for(const [u,v,ulow,vlow] of [[p,q,bb,cc],[q,p,cc,bb]]){
  if(ulow>=lim)continue;
  function row(e){
   const [h,s,u0]=loc(u,e),H=dH*h,S=dS*s,W=2n*dU*u0,P=H*v;
   return {H,S,W,P,diff:P-W*(v-1n),M:H+S};
  }
  function lift(E,F,D){
   if(F<vlow+1n)return false;
   if(u===p){Bmax=maxN(Bmax,E);Cmax=maxN(Cmax,F);}
   else {Bmax=maxN(Bmax,F);Cmax=maxN(Cmax,E);}
   Dmax=maxN(Dmax,D);return true;
  }
  const bottom=row(ulow);
  let a=ulow,b=lim;
  while(a<b){const e=(a+b)/2n;if(row(e).diff>=0n)b=e;else a=e+1n;}
  if(a<lim){
   const z=row(a),top=row(lim-1n);
   if(!z.diff)throw Error('exact zero near leaf');
   const F=z.P/((v-1n)*z.diff),D=F+1n+logBin(v,2n*top.M*(F+2n));
   if(lift(lim,F,D))npos+=Number(lim-a);
  }
  if(a>ulow){
   const z=row(a-1n);
   if(bottom.S*(v-1n)>2n*bottom.H)throw Error('near late branch');
   const R=1n+z.P/(-z.diff);
   if(R<=q)continue;
   const K=3n+il(2n*z.M*(v+R+1n))+il(R);
   let kl=1n,kh=1n;
   const enough=k=>v**k>z.M*R**2n*((K+1n)*(k+1n)+2n*R+1n);
   while(!enough(kh))kh*=2n;
   while(kl<kh){const m=(kl+kh)/2n;if(enough(m))kh=m;else kl=m+1n;}
   const k=kl,F=1n+logBin(v,2n*z.M*(v+k+1n)*R**(k-1n)),D=k+logBin(v,2n*z.M*(R+k+1n));
   if(lift(a,F,D))nneg+=Number(a-ulow);
  }
 }
 if(!Bmax)return [true,lim,0n,0n,0n,npos,nneg,0,0];
 const w=p-1n,z=q-1n,h=p*p*Bmax,k=q*q*Cmax,s=w*p,l=z*q;
 if(dH*(z*(cc+1n)-1n)<=dS*w*z||dH*(w*(bb+1n)-1n)<=dS*w*z)throw Error('near retained sign');
 const R=1n+2n*(dH*h*k*(Dmax-1n)+dS*s*l);
 const Z=maxN(R,1n+8n*dH*h*k,1n+(8n*dS*s*l)**2n);
 const K=maxN(R*R,2n*Z);
 const tx=8n*(dH*k*Dmax+dS*w*l)*K,ty=8n*(dH*h*Dmax+dS*z*s)*K;
 return [p**bb>tx&&q**cc>ty,lim,Bmax,Cmax,Dmax,npos,nneg,Number(il(tx)),Number(il(ty))];
}
function smallAxisGap(p,q,R,Q0){
 let bound=1n,steps=0,candidates=0;
 const left=q+2n;
 if(R>2000000n||left>R)throw Error('small-axis cap');
 for(let branch=0;branch<3;branch++){
  const v0=branch===0?p:branch===1?q:left;
  for(let e=1n,X=v0;X<Q0;X*=v0,e++){
   if(e>120n)throw Error('small-axis exponent cap');
   function gap(r){
    const u=branch===0?p:branch===1?q:r,v=branch===0?q:p,w=branch===2?q:r;
    const [H,,U]=loc(u,e),den=t*U*(v-1n)*(w-1n);
    return [dH*H*v*w-AA*den,den];
   }
   let lo=left,hi=R+1n;
   while(lo<hi){const m=(lo+hi)/2n;if(gap(m)[0]<=0n)hi=m;else lo=m+1n;steps++;}
   for(const r of [lo-1n,lo,lo+1n])if(r>=left&&r<=R){
    const [g,d]=gap(r);candidates++;
    if(g){const den=abs(g),ceil=(d+den-1n)/den;if(ceil>bound)bound=ceil;}
   }
  }
 }
 return [bound,steps,candidates];
}
function negativeThin(p,q,cap=0n,weighted=false,grid=false){
 const [gn,gd]=mul(alpha,mul(L(p),L(q))),del=AA*gd-gn;
 if(del<=0n)throw Error('need negative limiting gap');
 const exact=(AA*gd-1n)/del,R=cap||exact;
 if(R>exact)throw Error('uncertified last-base cap');
 if(R<=q)throw Error('empty fixed support');
 const gapNum=AA*gd-del*R,gapDen=gd*(R-1n);
 if(gapNum<=0n)throw Error('nonpositive last spacing');
 const [kn,kd]=mul(Q(gn,gd),L(q+2n)),K=(kn+kd-1n)/kd;
 const sw=q*q-1n+2n*q*(p-1n),dw=(q*q-1n)*(p-1n);
 const cutN=K*gapDen*(weighted?sw:3n),cutD=gapNum*(weighted?dw:1n);
 const U0=(cutN+cutD-1n)/cutD;
 const Dbase=t*(p-1n)*(q-1n)*(R-1n)**2n;
 const powerLo=1n+(2n*K*Dbase+p*(p-1n)-1n)/(p*(p-1n));
 const littleE=1n+logBin(p,powerLo);
 const [Dsmall,steps,hits]=grid?smallAxisGap(p,q,R,powerLo):[t*littleE*powerLo*(q-1n)*(R-1n),0,0],Dsep=maxN(2n*Dbase*U0,Dsmall);
 let U1=(2n*K+4n)*Dsep+8n*R;
 if(grid){
  const weightN=2n*K*Dsep*(p+q-2n),weightD=(p-1n)*(q-1n),Y=8n*Dsep;
  let lo=1n,hi=1n<<((il(Y)+1n)/2n);
  while(lo<hi){const v=(lo+hi)/2n;if(v*v>=Y)hi=v;else lo=v+1n;}
  U1=maxN((weightN+weightD-1n)/weightD,lo,8n*R);
 }
 const U=il(dH+dS)+il(U0)+il(U1)+(U0+U1+1n)*il(R)+2n;
 const w=p-1n,z=q-1n,h=p*p*U,k=q*q*U,sp=w*p,sq=z*q;
 const Z0=1n+8n*(dH*h*k+dS*sp*sq*R),DT=1n+logBin(q+2n,Z0);
 const Px=dH*k*U+dS*w*sq,Py=dH*h*U+dS*z*sp;
 const X0=1n+8n*maxN(Px*R**2n,2n*(dH*k*DT+dS*w*sq)*Z0);
 const Y0=1n+8n*maxN(Py*R**2n,2n*(dH*h*DT+dS*z*sp)*Z0);
 let b=logBin(p,X0),c=logBin(q,Y0);
 while(dH*(w*(b+1n)-1n)<=dS*w*z)b++;
 while(dH*(z*(c+1n)-1n)<=dS*w*z)c++;
 if(p**b<X0||q**c<Y0)throw Error('frozen comparison');
 return [b,c,R,U0,il(U1),il(U),il(Z0),il(X0),il(Y0),DT,il(Dsmall),il(Dsep),BigInt(steps),BigInt(hits)];
}




const rows=[[37,1297,1679615,1679609,3,1679617],[37,1301,336959,336929,15,336960],[37,1303,241055,241051,2,241056],[37,1307,153870,153841,14,153870],[37,1319,74266,74257,4,74266],[37,1321,68428,68399,14,68428],[37,1327,55435,55411,12,55435],[37,1361,27116,27109,3,27116],[37,1367,24934,24923,5,24934],[37,1373,23092,23087,2,23092],[37,1381,21040,21031,4,21040],[37,1399,17590,17581,4,17590],[37,1409,16148,16141,3,16148],[37,1423,14511,14503,4,14511],[37,1427,14107,14107,0,14107],[37,1429,13914,13913,0,13914],[37,1433,13546,13537,4,13546],[37,1439,13032,13009,11,13032],[37,1447,12410,12409,0,12410],[37,1451,12123,12119,2,12123],[37,1453,11985,11981,2,11985],[37,1459,11592,11587,2,11592],[37,1471,10886,10883,1,10886],[37,1481,10367,10357,5,10368],[37,1483,10270,10267,1,10270],[37,1487,10083,10079,2,10083],[37,1489,9991,9973,9,9991],[37,1493,9815,9811,2,9815],[37,1499,9563,9551,6,9563],[37,1511,9102,9091,5,9102],[37,1523,8689,8689,0,8689],[37,1531,8437,8431,3,8437],[37,1543,8090,8089,0,8090],[37,1549,7929,7927,1,7929],[37,1553,7826,7823,1,7826],[37,1559,7677,7673,2,7677],[37,1567,7489,7489,0,7489],[37,1571,7398,7393,2,7398],[37,1579,7226,7219,3,7226],[37,1583,7143,7129,7,7143],[37,1597,6871,6871,0,6871],[37,1601,6798,6793,2,6798],[37,1607,6692,6691,0,6692],[37,1609,6658,6653,2,6658],[37,1613,6590,6581,4,6590],[37,1619,6492,6491,0,6492],[37,1621,6460,6451,4,6460],[37,1627,6366,6361,2,6366],[37,1637,6217,6217,0,6217],[37,1657,5945,5939,3,5945],[37,1663,5869,5869,0,5869],[37,1667,5819,5813,3,5819],[37,1669,5795,5791,2,5795],[37,1693,5523,5521,1,5523],[37,1697,5481,5479,1,5481],[37,1699,5460,5449,5,5460],[37,1709,5359,5351,4,5359],[37,1721,5244,5237,3,5244],[37,1723,5226,5209,8,5226],[37,1733,5136,5119,8,5136],[37,1741,5067,5059,4,5067],[37,1747,5017,5011,3,5017],[41,293,16819,16811,4,16819],[43,223,6850,6841,4,6850],[47,151,49679,49669,5,49680],[71,73,5183,5179,2,5184]];
const id=Number(process.argv[2]||'1');
if(!Number.isInteger(id)||id<1||id>22)throw Error('choose shard 1..22');
const positiveTail={applied:0,pruned:0,maxBefore:0,maxAfter:0},cuts=[];
for(const [pp,qq,rawR,primeR,skips,actualR] of rows.slice(3*(id-1),3*id)){
 const p=BigInt(pp),q=BigInt(qq),cap=BigInt(primeR),B=AA*(p-1n),D=(p-AA)*q-B,N=B*(q-1n);
 if(D<=0n||Number((N-1n)/D)!==rawR||Number((N*t-1n)/(D*t-p*q))!==actualR||!vp(p)||!vp(q)||!vp(cap))throw Error('critical prime support');
 if(rawR<5000||primeR>1679609||skips>64)throw Error('bounded prime predecessor');
 let r=BigInt(rawR);if(!(r&1n))r--;
 for(let j=0;j<skips;j++,r-=2n)if(vp(r))throw Error('unexamined last prime above cap');
 if(r!==cap||cap<=q)throw Error('bad prime predecessor');
 const cut=negativeThin(p,q,cap,true,true),[bb,cc,R]=cut;
 if(bb>135n||cc>100n||R>1679609n)throw Error('bounded negative thin scope');
 cuts.push([pp,qq,...cut.map(String)]);
 for(const [u,v,hi] of [[p,q,bb],[q,p,cc]])for(let e=1n;e<hi;e++){
  const [h,s,u0]=loc(u,e),H=dH*h,S=dS*s,U=dU*u0,M=H+S;
  const K=3n+il(2n*M*(v+R+1n))+il(R);
  let k=1n;while(v**k<=M*R*R*((K+1n)*(k+1n)+2n*R+1n))k++;
  const fmax=logBin(v,2n*M*(v+k+1n)*R**(k-1n)),dmax=k-1n+logBin(v,2n*M*(R+k+1n));
  boundedJump(v,q,H,S,U,R,k,fmax,dmax,productBound(H,S,2n*U));
 }
}
const expected={"1":[[[37,1297,"105","52","1679609","10401612246","129","133","341","544","534","34","43","128","688","82"],[37,1301,"98","49","336929","110174973","118","122","318","510","500","32","39","116","601","80"],[37,1303,"99","49","241051","348430957","118","122","320","512","502","32","39","117","554","78"]],[74661,6078945,5141894,1293446,646446,1309,102,102,0],[55904,1001781,1750],[63036,0,3491441,0]],"2":[[[37,1307,"96","47","153841","24125419","113","117","309","497","487","31","35","112","511","72"],[37,1319,"94","47","74257","17594048","111","115","304","489","479","31","31","109","482","72"],[37,1321,"93","46","68399","4728058","108","112","300","483","472","30","34","107","479","72"]],[58664,4533027,3685845,925667,462460,876,73,73,0],[42195,698132,1062],[47715,0,2499986,0]],"3":[[[37,1327,"92","46","55411","3795863","107","111","298","480","469","30","34","106","459","72"],[37,1361,"91","45","27109","3023531","105","109","293","472","462","30","33","104","413","70"],[37,1367,"90","44","24923","1651210","104","108","291","469","459","29","26","103","413","70"]],[50909,3828385,2978539,728938,363965,701,41,41,0],[35572,543117,1053],[39738,0,2037964,0]],"4":[[[37,1373,"91","45","23087","2986303","105","109","292","471","461","29","27","104","415","70"],[37,1381,"90","44","21031","1336988","103","107","289","467","456","29","29","102","412","70"],[37,1399,"89","44","17581","990808","102","106","287","464","454","29","25","101","391","70"]],[47873,3579694,2694366,684463,342259,896,51,51,0],[32941,510108,1117],[36254,0,1806844,0]],"5":[[[37,1409,"89","44","16141","1058423","102","106","287","463","453","29","28","101","391","70"],[37,1423,"89","43","14503","777504","101","105","285","461","451","29","26","100","387","70"],[37,1427,"91","44","14107","9895008","105","109","293","472","461","29","28","104","388","70"]],[45739,3392293,2468482,623172,311750,944,55,55,0],[31078,465931,1086],[33524,0,1655941,0]],"6":[[[37,1429,"90","44","13913","2980920","103","107","289","467","456","29","27","102","386","70"],[37,1433,"89","43","13537","578067","101","105","284","459","449","29","25","100","388","70"],[37,1439,"88","43","13009","216225","99","103","281","455","444","28","27","98","387","70"]],[44753,3298904,2362649,597603,298426,703,66,66,0],[30296,448048,908],[32277,0,1582010,0]],"7":[[[37,1447,"90","44","12409","2711513","103","107","288","465","455","29","26","102","384","70"],[37,1451,"89","43","12119","903818","101","105","285","460","450","29","27","100","385","70"],[37,1453,"89","43","11981","871611","101","105","285","460","450","29","24","100","383","70"]],[44517,3292699,2319370,571720,286110,727,28,28,0],[30009,429000,901],[31635,0,1570510,0]],"8":[[[37,1459,"89","43","11587","739409","101","105","284","459","449","28","25","100","381","70"],[37,1471,"89","43","10883","1043417","101","105","285","460","450","29","27","100","382","70"],[37,1481,"88","43","10357","292218","99","103","281","454","444","28","28","98","380","70"]],[43545,3196447,2204342,567531,283889,825,60,60,0],[29268,432566,1077],[30209,0,1461830,0]],"9":[[[37,1483,"88","43","10267","794414","101","104","284","459","448","28","27","99","380","70"],[37,1487,"88","43","10079","757409","100","104","284","458","448","28","28","99","382","70"],[37,1489,"87","42","9973","157302","98","102","279","451","441","28","26","97","379","70"]],[42598,3123732,2097908,515202,257529,692,46,46,0],[28617,394988,864],[28923,0,1423692,0]],"10":[[[37,1493,"88","43","9811","656258","100","104","283","457","447","28","24","99","378","70"],[37,1499,"87","42","9551","217120","98","102","280","452","442","28","25","97","364","70"],[37,1511,"87","42","9091","222153","98","102","280","452","442","28","25","97","337","64"]],[41883,3055713,2007879,506836,252914,714,45,45,0],[28067,391865,830],[27862,0,1345448,0]],"11":[[[37,1523,"90","43","8689","4700479","103","106","288","465","454","29","26","102","333","64"],[37,1531,"87","42","8431","313269","99","102","280","453","442","28","26","98","334","64"],[37,1543,"88","43","8089","1075675","100","104","283","458","447","28","26","99","333","64"]],[42074,3098454,1974495,477322,238037,696,40,40,0],[27996,372116,787],[27194,0,1345394,0]],"12":[[[37,1549,"88","42","7927","701723","100","103","282","456","445","28","26","99","335","64"],[37,1553,"88","42","7823","533475","99","103","281","455","444","28","28","98","334","64"],[37,1559,"87","42","7673","395794","99","102","280","453","442","28","32","98","336","64"]],[40914,2979941,1827705,452942,226771,704,40,40,0],[27121,358210,819],[25527,0,1234764,0]],"13":[[[37,1567,"91","44","7489","26684495","105","108","292","471","461","29","25","104","332","64"],[37,1571,"87","42","7393","272997","98","102","279","451","441","28","27","97","334","64"],[37,1579,"87","42","7219","208738","98","101","278","450","439","28","27","97","330","64"]],[41667,3078033,1858469,460233,230174,782,34,34,0],[27571,366707,820],[25555,0,1249352,0]],"14":[[[37,1583,"86","41","7129","102662","97","100","276","447","436","27","28","96","330","64"],[37,1597,"89","43","6871","1730479","101","104","284","459","448","28","26","100","331","64"],[37,1601,"87","42","6793","242172","98","101","278","450","439","28","24","97","333","64"]],[40418,2953568,1697160,414851,206772,670,43,43,0],[26675,336936,921],[23714,0,1154273,0]],"15":[[[37,1607,"88","42","6691","874399","100","103","282","456","445","28","26","98","333","64"],[37,1609,"87","42","6653","261860","98","101","278","451","440","28","23","97","331","64"],[37,1613,"86","41","6581","137807","97","101","276","448","437","27","25","96","329","64"]],[39811,2892946,1604611,389717,194933,543,25,25,0],[26222,320164,767],[22622,0,1096506,0]],"16":[[[37,1619,"88","42","6491","1211350","100","104","283","457","446","28","29","99","330","64"],[37,1621,"86","41","6451","137109","97","100","276","448","437","27","31","96","326","64"],[37,1627,"87","42","6361","221364","97","101","278","450","439","27","27","96","328","64"]],[39685,2886748,1563036,382726,190818,533,30,30,0],[26103,317925,632],[22031,0,1064388,0]],"17":[[[37,1637,"88","42","6217","1516633","100","104","283","458","447","28","27","99","317","62"],[37,1657,"86","41","5939","172800","97","101","277","448","437","27","26","96","315","62"],[37,1663,"90","43","5869","12979364","103","107","289","467","456","28","24","102","313","62"]],[40059,2915446,1517607,363381,181896,647,31,31,0],[26300,307067,731],[21257,0,1041847,0]],"18":[[[37,1667,"86","41","5813","148722","97","100","276","447","436","27","22","96","313","62"],[37,1669,"87","41","5791","221217","97","101","277","449","438","27","21","96","313","62"],[37,1693,"87","41","5521","362080","98","101","278","451","440","27","24","97","298","62"]],[38493,2772578,1315683,325825,162588,525,31,31,0],[25167,283435,685],[18897,0,895431,0]],"19":[[[37,1697,"87","41","5479","382432","98","102","279","451","440","27","26","97","299","62"],[37,1699,"86","41","5449","76546","96","99","274","444","433","27","22","94","299","62"],[37,1709,"86","41","5351","97738","96","100","275","445","434","27","26","95","300","62"]],[38204,2757300,1220960,296100,148474,620,36,36,0],[24927,265305,736],[17544,0,841927,0]],"20":[[[37,1721,"86","41","5237","102257","96","100","275","445","434","27","26","95","298","62"],[37,1723,"85","40","5209","46284","95","98","272","442","430","27","27","94","299","62"],[37,1733,"85","40","5119","44545","95","98","272","441","430","27","22","94","297","62"]],[37087,2645376,1066094,267311,133488,537,24,24,0],[24154,248539,725],[15502,0,728364,0]],"21":[[[37,1741,"86","41","5059","89591","96","99","274","444","433","27","24","94","295","62"],[37,1747,"86","41","5011","118037","96","100","275","445","434","27","26","95","297","62"],[41,293,"84","55","16811","1127807","100","104","279","449","444","35","28","99","413","81"]],[44581,3287972,2128016,524333,262243,1035,98,98,0],[29949,395479,1063],[28897,0,1364017,0]],"22":[[[43,223,"80","55","6841","169995","95","98","267","430","426","36","26","94","359","80"],[47,151,"84","64","49669","8064975","105","109","288","462","459","41","33","104","520","97"],[71,73,"69","69","5179","230022","93","97","262","422","422","44","26","92","369","90"]],[61263,4617035,4576039,1010666,505879,2631,258,258,0],[42850,660997,3264],[60563,0,2883282,0]]};
const got=[cuts,Object.values(jump),Object.values(proxyStats),Object.values(maskStats)];
if(JSON.stringify(got)!==JSON.stringify(expected[id]))throw Error('literal a35 negative-near replay');
console.log(JSON.stringify({id,validated:true,cuts,jump,proxyStats,maskStats,solutions:0,elapsedMs:Date.now()-started}));
