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
   if(++late.patterns>20000000)throw Error('late workload cap');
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
 if(++uniformStats.pairs>10000000)throw Error('ordinary mixed pair workload cap');const w=q-1n;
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
const positiveMaskStats={rows:0,rectangular:0,affinePruned:0,residuePruned:0,pairs:0};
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
  const apply=lastF>50000n,profiles=apply?maskProfiles(H0,S0,2n*U0,v):[];
  if(apply)positiveMaskStats.rows++;
  for(let f=1n;f<=lastF;f++){
   const C=f+1n,dmax=f+1n+logq(v,2n*M*(f+1n)),dhi=f>=f0&&dmax>=D0?D0-1n:dmax;
   let lo=lowerD(Ffloor,C);const hi=dhi+1n;
   if(lo>hi)continue;
   if(apply){
    const width=Number(hi-lo+1n);positiveMaskStats.rectangular+=width;if(positiveMaskStats.rectangular>30000000)throw Error('positive mask workload cap');
    if(f>=f0){
     const V=S0*v*w,E=2n*U0*C*w*w-H0*v*(w*C-1n);
     if(E<=0n){positiveMaskStats.affinePruned+=width;continue;}
     const min=(V+E-1n)/E;
     if(min>lo){positiveMaskStats.affinePruned+=Number(min>hi?hi-lo+1n:min-lo);lo=min;}
     if(lo>hi)continue;
    }
    const masks=profiles.map(z=>periodicMask(z,Number(C)));
    if(masks.some(z=>z===null)){positiveMaskStats.residuePruned+=Number(hi-lo+1n);continue;}
    const active=masks.filter(Boolean);
    for(let D=lo; D<=hi; ){
     const first=active.length?seekD(D,hi,active,false):D;
     positiveMaskStats.residuePruned+=Number(first-D);
     if(first>hi)break;
     positiveMaskStats.pairs++;cmpPair(e,v,H0,S0,U0,f,first-1n,q+1n,0n);
     D=first+1n;
    }
   }else for(let D=lo;D<=hi;D++)cmpPair(e,v,H0,S0,U0,f,D-1n,q+1n,0n);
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
  if(jump.groups>4000000||jump.rectangular>30000000)throw Error('bounded jump workload guard');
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

const positiveTail={applied:0,pruned:0,maxBefore:0,maxAfter:0};
const pairs=[[37,823,55,46,128,128,421,497,148,7,275,264],[37,827,55,46,128,128,310,386,147,8,272,262],[37,829,55,46,128,128,1237,1313,147,8,284,272],[37,839,55,46,128,128,198,319,144,11,270,260],[37,853,55,46,128,128,278,353,141,14,272,262],[37,857,55,46,128,128,269,344,140,15,272,262],[37,859,55,46,128,128,725,800,140,15,280,268],[37,863,55,46,128,128,707,782,139,16,279,268],[37,877,55,46,128,128,332,407,135,20,274,263],[37,881,55,46,128,128,378,453,134,21,275,264],[37,883,60,49,128,128,2659,2734,131,16,291,277],[37,887,55,46,128,128,253,334,132,23,272,261],[37,907,60,49,128,128,2212,2287,124,23,289,276],[37,911,55,46,128,128,328,403,125,30,274,263],[37,919,55,46,128,128,970,1045,123,32,283,270],[37,929,55,46,128,128,344,418,119,36,274,264],[37,937,60,49,128,128,3043,3118,114,33,292,279],[37,941,55,46,128,128,540,614,115,40,278,267],[37,947,55,46,128,128,931,1005,113,42,283,270],[37,953,60,49,128,128,7015,7090,108,39,300,285],[37,967,55,46,128,128,1545,1619,105,50,287,274],[37,971,55,46,128,128,818,892,103,52,282,270],[37,977,55,46,128,128,544,618,100,55,278,267],[37,983,60,49,128,128,17632,17706,95,52,308,291],[37,991,60,49,128,128,4151,4225,91,56,296,281],[37,997,60,49,128,131,9909,9983,88,59,303,287],[37,1009,55,46,256,256,1075,1216,340,71,287,275],[37,1013,60,49,256,256,2490,2631,335,68,294,281],[37,1019,55,46,256,256,930,1070,334,77,285,274],[37,1021,60,49,256,256,1419,1559,330,73,289,277],[37,1031,60,49,256,256,14355,14496,324,79,309,293],[37,1033,55,46,256,256,985,1125,325,86,286,274],[37,1039,60,49,256,256,1288,1428,318,85,288,276],[37,1049,60,49,256,256,3532,3672,311,92,297,283],[37,1051,60,49,256,256,1194,1334,309,94,288,276],[37,1061,60,49,256,256,1525,1665,301,102,290,278],[37,1063,55,46,256,256,1035,1175,302,109,287,275],[37,1069,60,49,256,256,1623,1763,294,109,290,278],[37,1087,60,49,256,256,1281,1420,276,127,289,277],[37,1091,60,49,256,256,2176,2315,272,131,293,280],[37,1093,60,49,256,256,3906,4045,270,133,298,284],[37,1097,60,49,256,256,1849,1988,265,138,292,279],[37,1103,60,49,256,256,3310,3449,258,145,297,283],[37,1109,60,49,256,256,2222,2361,250,153,293,280],[37,1117,60,49,256,262,3101,3240,239,164,296,283],[37,1123,60,49,256,274,3559,3698,230,173,298,284],[37,1129,60,49,256,287,2336,2475,220,183,294,281],[37,1151,60,49,512,512,5618,5888,690,225,304,290],[37,1153,60,49,512,512,2752,3021,685,230,298,285],[37,1163,60,49,512,512,6883,7152,661,254,305,292],[37,1171,65,52,512,512,285834,286103,636,271,338,319],[37,1181,60,49,512,512,7177,7446,606,309,306,292],[37,1187,65,52,512,512,17534,17803,581,326,314,299],[37,1193,60,49,512,556,14954,15222,559,356,313,298],[37,1201,65,52,512,612,26370,26638,518,389,318,302],[37,1213,65,52,1024,1024,28769,29297,1471,460,320,305],[37,1217,60,49,1024,1024,10766,11294,1445,494,312,298],[37,1223,65,52,1024,1024,31293,31821,1394,537,321,306],[37,1229,65,52,1024,1039,84360,84887,1337,594,330,313],[37,1231,65,52,1024,1092,18339,18866,1315,616,317,302],[37,1237,65,52,1024,1288,20659,21186,1242,689,318,304],[37,1249,70,55,1024,1883,459716,460242,1038,885,346,328],[37,1259,65,52,2048,3609,44133,45177,2820,1159,328,314],[37,1277,70,55,4096,211514,572487,574563,5707,2360,362,350],[37,1279,70,55,4096,272786,333180,335255,5410,2657,358,347],[37,1283,75,58,4096,1156712,432473,1164844,4543,3516,369,360],[37,1289,75,58,8192,1438680,1260764,1454941,9575,6676,375,365]];
const budgets=new Map([[823,[99,271324,0,95534]],[827,[99,277050,0,95108]],[829,[99,279897,0,95033]],[839,[99,292631,0,93489]],[853,[99,313707,0,92321]],[857,[99,319781,0,92103]],[859,[99,322677,0,92030]],[863,[99,324218,0,91455]],[877,[99,349861,0,92092]],[881,[99,357024,0,91635]],[883,[107,395270,0,115954]],[887,[99,367580,0,91283]],[907,[107,445882,0,112899]],[911,[99,414551,0,88860]],[919,[99,432888,0,88468]],[929,[99,456848,0,87196]],[937,[107,522278,0,109897]],[941,[99,487018,0,86512]],[947,[99,502791,0,86256]],[953,[107,568977,0,108862]],[967,[99,560937,0,84163]],[971,[99,574190,0,83552]],[977,[99,590490,0,86053]],[983,[107,670502,0,107418]],[991,[107,697443,0,106563]],[997,[107,726973,0,106598]],[1009,[99,709508,0,83570]],[1013,[107,798652,0,104530]],[1019,[99,752108,0,82294]],[1021,[107,838106,0,104267]],[1031,[107,890059,0,103178]],[1033,[99,816994,0,81112]],[1039,[107,929512,0,105214]],[1049,[107,990201,0,104191]],[1051,[107,1001970,0,104810]],[1061,[107,1065477,0,103996]],[1063,[99,971511,0,81263]],[1069,[107,1119933,0,102221]],[1087,[107,1231276,0,102450]],[1091,[107,1272745,0,103321]],[1093,[107,1288131,0,102969]],[1097,[107,1317628,0,102590]],[1103,[107,1361030,0,102254]],[1109,[107,1407345,0,102083]],[1117,[107,1457866,0,104728]],[1123,[107,1496130,0,104805]],[1129,[107,1529371,0,104182]],[1151,[107,1545635,0,101594]],[1153,[107,1566317,0,112623]],[1163,[107,1571523,0,109055]],[1171,[115,1845299,0,138731]],[1181,[107,1565133,0,120400]],[1187,[115,1847148,0,142242]],[1193,[107,1562815,0,126952]],[1201,[115,1836671,0,156293]],[1213,[115,1822455,0,174945]],[1217,[107,1529728,0,163399]],[1223,[115,1800608,0,195719]],[1229,[115,1770968,0,224899]],[1231,[115,1772142,0,221724]],[1237,[115,1737609,0,253786]],[1249,[123,1900709,0,408412]],[1259,[115,1264944,0,654514]],[1277,[123,0,0,1837205]],[1279,[123,0,0,1739758]],[1283,[131,0,0,2083915]],[1289,[131,0,0,2036082]]]);
const raw=process.argv.slice(2).filter(x=>x!=='--progress'),arg=raw[0]||'1',idx=Number(arg);
if(raw.length>1||!Number.isInteger(idx)||idx<1||idx>17||String(idx)!==arg)throw Error('choose p37 selector 1..17');
const cuts=[],work=[];
for(const exp of pairs.slice(4*(idx-1),4*idx)){
 const [p,q,bb,cc]=exp.slice(0,4).map(BigInt),T=commonNear(p,q,bb,cc);
 const got=[...exp.slice(0,4),...T.slice(1).map(Number)];
 if(!T[0]||JSON.stringify(got)!==JSON.stringify(exp))throw Error('analytic prefix coverage '+[p,q]);
 const mp=uniformStats.pairs,lp=late.patterns,jp=jump.rectangular,ic=jump.interval,ct=jump.ceilings,ft=uniformStats.final+late.ceil+jump.terminal+st.checked+st.terminalChecks;
 for(let b=1n;b<bb;b++)mixed(p,b,q,q);
 for(let e=1n;e<cc;e++)mixed(q,e,p,q);
 cuts.push(got);
 work.push([Number(p),Number(q),Number(bb+cc-2n),uniformStats.pairs-mp,late.patterns-lp,jump.rectangular-jp,jump.interval-ic,jump.ceilings-ct,uniformStats.final+late.ceil+jump.terminal+st.checked+st.terminalChecks-ft]);
 const chk=work.at(-1),sup=budgets.get(Number(q));
 if(!sup||chk[2]!==sup[0]||chk[3]>sup[1]||chk[4]!==sup[2]||chk[5]>sup[3]||chk[4]!==0)throw Error('preflight bound discrepancy');
 if(progress)console.log('pair',JSON.stringify(chk),Date.now()-started);
}
const expected={"1":[[[37,823,55,46,128,128,421,497,148,7,275,264],[37,827,55,46,128,128,310,386,147,8,272,262],[37,829,55,46,128,128,1237,1313,147,8,284,272],[37,839,55,46,128,128,198,319,144,11,270,260]],[[37,823,99,271324,0,95534,90999,23889,7],[37,827,99,277050,0,95108,90386,24067,10],[37,829,99,279897,0,95033,90266,23321,37],[37,839,99,292631,0,93489,89170,24941,12]],[1120902,82090,1057,0,1038155,55,0,16320,1214,74],[0,0,0,0,0,0,0],[9428,379164,360821,96218,47985,86,11,11,0],[5430,42097,84],[8833,0,261662,0],[29,4838,1214,87],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"2":[[[37,853,55,46,128,128,278,353,141,14,272,262],[37,857,55,46,128,128,269,344,140,15,272,262],[37,859,55,46,128,128,725,800,140,15,280,268],[37,863,55,46,128,128,707,782,139,16,279,268]],[[37,853,99,313707,0,92321,87374,23365,23],[37,857,99,319781,0,92103,87064,21837,20],[37,859,99,322677,0,92030,86915,24009,15],[37,863,99,324218,0,91455,86451,22275,15]],[1280383,107252,1814,5,1172478,60,0,9610,37271,73],[0,0,0,0,0,0,0],[9156,367909,347804,91486,45849,112,13,13,0],[5217,39461,114],[8511,0,253293,0],[35,52883,37271,93],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"3":[[[37,877,55,46,128,128,332,407,135,20,274,263],[37,881,55,46,128,128,378,453,134,21,275,264],[37,883,60,49,128,128,2659,2734,131,16,291,277],[37,887,55,46,128,128,253,334,132,23,272,261]],[[37,877,99,349861,0,92092,86129,21925,12],[37,881,99,357024,0,91635,85527,24971,11],[37,883,107,395270,0,115954,109748,30248,13],[37,887,99,367580,0,91283,84931,21934,8]],[1469735,128372,4813,6,1340753,36,0,86272,374,78],[0,0,0,0,0,0,0],[9661,390964,366335,99078,49334,99,8,8,0],[5556,42935,134],[8940,0,263620,0],[36,2899,374,99],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"4":[[[37,907,60,49,128,128,2212,2287,124,23,289,276],[37,911,55,46,128,128,328,403,125,30,274,263],[37,919,55,46,128,128,970,1045,123,32,283,270],[37,929,55,46,128,128,344,418,119,36,274,264]],[[37,907,107,445882,0,112899,106648,27986,17],[37,911,99,414551,0,88860,82393,22913,12],[37,919,99,432888,0,88468,81542,21844,26],[37,929,99,456848,0,87196,80661,21298,12]],[1750169,182997,4728,5,1566467,53,0,27215,777,78],[0,0,0,0,0,0,0],[9289,377423,351244,94041,46922,103,14,14,0],[5283,40373,178],[8534,0,253148,0],[43,4963,777,117],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"5":[[[37,937,60,49,128,128,3043,3118,114,33,292,279],[37,941,55,46,128,128,540,614,115,40,278,267],[37,947,55,46,128,128,931,1005,113,42,283,270],[37,953,60,49,128,128,7015,7090,108,39,300,285]],[[37,937,107,522278,0,109897,102933,28489,17],[37,941,99,487018,0,86512,79344,20891,8],[37,947,99,502791,0,86256,78828,20783,14],[37,953,107,568977,0,108862,101159,27577,26]],[2081064,247060,8761,6,1833350,49,0,16588,1811,77],[0,0,0,0,0,0,0],[9486,391527,362264,97740,48712,123,16,16,0],[5364,41486,200],[8656,0,259576,0],[50,9069,1811,123],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"6":[[[37,967,55,46,128,128,1545,1619,105,50,287,274],[37,971,55,46,128,128,818,892,103,52,282,270],[37,977,55,46,128,128,544,618,100,55,278,267],[37,983,60,49,128,128,17632,17706,95,52,308,291]],[[37,967,99,560937,0,84163,76608,20481,13],[37,971,99,574190,0,83552,76246,20710,18],[37,977,99,590490,0,86053,77361,20143,40],[37,983,107,670502,0,107418,98851,25481,7]],[2396119,342602,7076,7,2052527,71,0,248911,38111,76],[0,0,0,0,0,0,0],[8899,361186,329066,86815,43655,124,7,7,0],[5045,37329,153],[8051,0,237336,0],[58,51475,38111,141],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"7":[[[37,991,60,49,128,128,4151,4225,91,56,296,281],[37,997,60,49,128,131,9909,9983,88,59,303,287],[37,1009,55,46,256,256,1075,1216,340,71,287,275],[37,1013,60,49,256,256,2490,2631,335,68,294,281]],[[37,991,107,697443,0,106563,97897,28060,18],[37,997,107,726973,0,106598,97204,24946,23],[37,1009,99,709508,0,83570,73501,19962,9],[37,1013,107,798652,0,104530,95256,25894,67]],[2932576,478213,13603,20,2452952,97,0,67255,1533,76],[0,0,0,0,0,0,0],[9661,401261,363858,98862,49574,137,20,20,0],[5473,42197,209],[8662,0,258672,0],[66,11025,1533,159],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"8":[[[37,1019,55,46,256,256,930,1070,334,77,285,274],[37,1021,60,49,256,256,1419,1559,330,73,289,277],[37,1031,60,49,256,256,14355,14496,324,79,309,293],[37,1033,55,46,256,256,985,1125,325,86,286,274]],[[37,1019,99,752108,0,82294,72564,19442,28],[37,1021,107,838106,0,104267,94396,26381,25],[37,1031,107,890059,0,103178,93177,25245,22],[37,1033,99,816994,0,81112,70986,18635,27]],[3297267,646274,16412,28,2649825,90,0,28030,9908,76],[0,0,0,0,0,0,0],[8994,370851,331123,89703,44687,153,12,12,0],[5074,38327,200],[7980,0,235166,0],[77,30418,9908,171],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"9":[[[37,1039,60,49,256,256,1288,1428,318,85,288,276],[37,1049,60,49,256,256,3532,3672,311,92,297,283],[37,1051,60,49,256,256,1194,1334,309,94,288,276],[37,1061,60,49,256,256,1525,1665,301,102,290,278]],[[37,1039,107,929512,0,105214,94464,25088,24],[37,1049,107,990201,0,104191,92630,26129,36],[37,1051,107,1001970,0,104810,92480,26734,58],[37,1061,107,1065477,0,103996,90995,25026,46]],[3987160,893355,22338,15,3092359,152,0,598016,2011,76],[0,0,0,0,0,0,0],[9973,418211,370569,102977,51593,151,12,12,0],[5697,45210,211],[8792,0,260013,0],[86,16386,2011,195],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"10":[[[37,1063,55,46,256,256,1035,1175,302,109,287,275],[37,1069,60,49,256,256,1623,1763,294,109,290,278],[37,1087,60,49,256,256,1281,1420,276,127,289,277],[37,1091,60,49,256,256,2176,2315,272,131,293,280]],[[37,1063,99,971511,0,81263,69297,18598,46],[37,1069,107,1119933,0,102221,89764,24940,53],[37,1087,107,1231276,0,102450,89702,23609,55],[37,1091,107,1272745,0,103321,89279,25669,51]],[4595465,1367526,44040,41,3226470,188,0,200148,3505,75],[0,0,0,0,0,0,0],[9439,389255,338042,92816,46607,142,17,17,0],[5421,41036,156],[8196,0,237891,0],[104,25690,3505,231],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"11":[[[37,1093,60,49,256,256,3906,4045,270,133,298,284],[37,1097,60,49,256,256,1849,1988,265,138,292,279],[37,1103,60,49,256,256,3310,3449,258,145,297,283],[37,1109,60,49,256,256,2222,2361,250,153,293,280]],[[37,1093,107,1288131,0,102969,88828,23835,18],[37,1097,107,1317628,0,102590,88161,23042,62],[37,1103,107,1361030,0,102254,87494,23067,23],[37,1109,107,1407345,0,102083,86569,23195,15]],[5374134,1937841,40063,42,3434498,104,0,108605,21759,75],[0,0,0,0,0,0,0],[9784,409896,351052,93139,46644,122,14,14,0],[5621,40878,173],[8411,0,250032,0],[120,55312,21759,255],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"12":[[[37,1117,60,49,256,262,3101,3240,239,164,296,283],[37,1123,60,49,256,274,3559,3698,230,173,298,284],[37,1129,60,49,256,287,2336,2475,220,183,294,281],[37,1151,60,49,512,512,5618,5888,690,225,304,290]],[[37,1117,107,1457866,0,104728,88059,23661,32],[37,1123,107,1496130,0,104805,86941,23330,40],[37,1129,107,1529371,0,104182,85846,23322,34],[37,1151,107,1545635,0,101594,84450,22920,30]],[6029002,2605810,53781,46,3422843,120,0,234575,41987,75],[0,0,0,0,0,0,0],[10047,415309,345296,93233,46368,124,16,16,0],[5878,42652,193],[8429,0,244090,0],[146,93435,41987,321],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"13":[[[37,1153,60,49,512,512,2752,3021,685,230,298,285],[37,1163,60,49,512,512,6883,7152,661,254,305,292],[37,1171,65,52,512,512,285834,286103,636,271,338,319],[37,1181,60,49,512,512,7177,7446,606,309,306,292]],[[37,1153,107,1566317,0,112623,89651,23547,72],[37,1163,107,1571523,0,109055,86412,23329,14],[37,1171,115,1845299,0,138731,112912,31475,99],[37,1181,107,1565133,0,120400,92476,25616,39]],[6548272,2950791,60551,85,3597566,210,0,1472681,12344,80],[0,0,0,0,0,0,0],[11347,480809,381451,103967,52328,164,14,14,0],[6866,52723,232],[9326,0,268256,0],[160,91795,12344,339],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"14":[[[37,1187,65,52,512,512,17534,17803,581,326,314,299],[37,1193,60,49,512,556,14954,15222,559,356,313,298],[37,1201,65,52,512,612,26370,26638,518,389,318,302],[37,1213,65,52,1024,1024,28769,29297,1471,460,320,305]],[[37,1187,115,1847148,0,142242,113546,30707,70],[37,1193,107,1562815,0,126952,94446,23758,26],[37,1201,115,1836671,0,156293,121987,34560,137],[37,1213,115,1822455,0,174945,133225,36072,31]],[7069089,3193532,69994,89,3875646,244,0,461366,43024,87],[0,0,0,0,0,0,0],[13587,600432,463204,125097,62459,206,20,20,0],[8445,68704,176],[11038,0,326438,0],[154,219479,43024,342],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"15":[[[37,1217,60,49,1024,1024,10766,11294,1445,494,312,298],[37,1223,65,52,1024,1024,31293,31821,1394,537,321,306],[37,1229,65,52,1024,1039,84360,84887,1337,594,330,313],[37,1231,65,52,1024,1092,18339,18866,1315,616,317,302]],[[37,1217,107,1529728,0,163399,118293,32121,91],[37,1223,115,1800608,0,195719,147755,38687,95],[37,1229,115,1770968,0,224899,168871,44005,35],[37,1231,115,1772142,0,221724,166070,46139,43]],[6873446,3116806,97143,121,3756761,236,0,1311596,224362,105],[0,0,0,0,0,0,0],[16984,805741,600989,160952,80252,302,28,28,0],[11143,103276,339],[13662,0,424871,0],[134,520452,224362,343],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"16":[[[37,1237,65,52,1024,1288,20659,21186,1242,689,318,304],[37,1249,70,55,1024,1883,459716,460242,1038,885,346,328],[37,1259,65,52,2048,3609,44133,45177,2820,1159,328,314],[37,1277,70,55,4096,211514,572487,574563,5707,2360,362,350]],[[37,1237,115,1737609,0,253786,188887,50613,29],[37,1249,123,1900709,0,408412,317153,83374,28],[37,1259,115,1264944,0,654514,520315,139423,105],[37,1277,123,0,0,1837205,1550130,372353,30]],[4903262,2228047,51251,81,2675296,146,0,55433789,501418,246],[0,0,0,0,0,0,0],[39607,3153917,2576485,645763,323518,696,46,46,0],[28455,504819,710],[33797,0,1750495,0],[76,916120,501418,362],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],"17":[[[37,1279,70,55,4096,272786,333180,335255,5410,2657,358,347],[37,1283,75,58,4096,1156712,432473,1164844,4543,3516,369,360],[37,1289,75,58,8192,1438680,1260764,1454941,9575,6676,375,365]],[[37,1279,123,0,0,1739758,1506106,377305,22],[37,1283,131,0,0,2083915,1767515,414041,23],[37,1289,131,0,0,2036082,1717205,436279,28]],[0,0,0,0,0,0,0,252333,566,258],[0,0,0,0,0,0,0],[57424,5859755,4990826,1227625,614251,990,73,73,0],[42183,977640,1009],[50708,0,3274407,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]]};
const got=[cuts,work,Object.values(uniformStats),Object.values(late),Object.values(jump),Object.values(proxyStats),Object.values(maskStats),Object.values(positiveTail),Object.values(positiveMaskStats),Object.values(st)];
if(JSON.stringify(got)!==JSON.stringify(expected[arg]))throw Error('p37 positive-thin literal replay');
console.log(JSON.stringify({selector:idx,validated:true,cuts,work,uniformStats,late,jump,proxyStats,maskStats,positiveTail,positiveMaskStats,st,solutions:0,elapsedMs:Date.now()-started}));
