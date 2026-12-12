'use strict';
// Exact a=28 with exact periodic exponent masks.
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
const aExp=28n,AA=aExp+1n,t=1n<<AA;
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
 const P=m===32?64:m*unit.length,table=new Map();
 if(m!==32&&(m%2===0||m>27))throw Error('small odd modulus guard');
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
const oddOnly=process.argv.includes('--odd-only');
const twoMask=localResidues(32);
function maskProfiles(H,S,W,v){
 const g=1n<<[tw(H),tw(S),tw(W)].reduce((a,b)=>a<b?a:b),pair=mixedResidues(H/g,S/g,W/g,[twoMask]);
 return [...mixedResidues(H,S,W,modTables.filter(z=>[5,7,9,11].includes(z.m))),...(oddOnly?[]:pair)].flatMap(z=>{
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
 while(sign(mul(alpha,mul(localH(p,lim),localH(q,lim))),A)<=0)lim*=2n;
 if(lim>4096n)throw Error('near lim');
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
function negativeThin(p,q){
 const [gn,gd]=mul(alpha,mul(L(p),L(q))),del=AA*gd-gn;
 if(del<=0n)throw Error('need negative limiting gap');
 const R=(AA*gd-1n)/del;
 if(R<=q)throw Error('empty fixed support');
 const gapNum=AA*gd-del*R,gapDen=gd*(R-1n);
 if(gapNum<=0n)throw Error('nonpositive last spacing');
 const [kn,kd]=mul(Q(gn,gd),L(q+2n)),K=(kn+kd-1n)/kd;
 const U0=(3n*K*gapDen+gapNum-1n)/gapNum;
 const Dbase=t*(p-1n)*(q-1n)*(R-1n)**2n;
 const powerLo=1n+(2n*K*Dbase+p*(p-1n)-1n)/(p*(p-1n));
 const littleE=1n+logBin(p,powerLo);
 const Dsmall=t*littleE*powerLo*(q-1n)*(R-1n),Dsep=maxN(2n*Dbase*U0,Dsmall);
 const U1=(2n*K+4n)*Dsep+8n*R;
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
 return [b,c,R,U0,il(U1),il(U),il(Z0),il(X0),il(Y0),DT];
}

const argv=process.argv.slice(2).filter(x=>x!=='--progress'&&x!=='--odd-only'),mode=argv[0]||'support',byP=[],rows=[],nearRows=[];
const expected={
 "lower":[[3,5,7,11,13,17,19,23],[[17,1,4,14,415,73,61],[19,1,4,9,281,52,43],[23,1,4,21,155,27,26],[23,2,4,6,513,88,80],[23,3,5,21,1219,190,172]],[],[],[430,48,29,353],[2297,413,2],[2612,0,27811,0],[13163,4567,25,0,5528,0,0,157322,122,20],[5098,3407,0,0,0,1296,0],[3619,41184,28635,707,351,0,0,0,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "upper1":[[31],[],[],[],[0,0,0,0],[19039,20746,65],[28511,0,792438,0],[3409753,193439,1497,5,3213978,102,0,2181436,5284,86],[0,0,0,0,0,0,0],[30051,864527,834605,39732,19899,15,3,3,0],[118,21420,5284,128],[686561,33085,2562,419,7177,0,0,0,0,0,[58,58,58],146844051,203]],
 "upper2":[[37,41,43,47,53,59,61,67,71,73,79],[],[],[],[0,0,0,0],[17068,17017,57],[24827,0,720094,0],[2445662,397539,3660,2,2046112,35,2,220913,6218,93],[0,0,0,0,0,0,0],[25131,764408,756414,28589,14227,30,7,7,0],[112,34654,6218,151],[283938,15828,872,292,5225,0,0,0,0,0,[35,34,31],36187502,165]],
 "near 1":[[],[],[[31,353,50,43,128,128,462,544,151,12,245,236],[31,359,50,43,128,128,594,676,145,18,248,238],[31,367,50,43,128,128,547,628,135,28,247,238],[31,373,55,46,128,128,638,719,123,32,248,239],[31,379,55,46,128,128,8302,8383,113,42,270,257]],[],[0,0,0,0],[8283,12483,39],[12991,0,453296,0],[1953772,167106,2455,5,1785967,29,0,970982,3410,78],[0,0,0,0,0,0,0],[13620,499731,481238,24994,12463,17,2,2,0],[56,12120,3410,144],[0,0,0,0,0,0,0,0,0,0]],
 "near 2":[[],[],[[31,383,55,46,128,129,2000,2081,104,51,258,247],[31,389,55,46,256,256,1756,1911,344,67,259,249],[31,397,55,46,256,256,2019,2173,315,96,261,250],[31,401,55,46,256,256,5780,5934,296,115,270,258],[31,409,60,49,256,342,8906,9060,236,167,274,262]],[],[0,0,0,0],[10802,16016,53],[16346,0,596152,0],[4482589,967411,15259,25,3514705,67,0,148958,14498,82],[0,0,0,0,0,0,0],[17358,673518,632544,30654,15445,26,2,2,0],[122,64869,14498,289],[0,0,0,0,0,0,0,0,0,0]],
 "near 3":[[],[],[[31,419,60,49,512,830,66713,67012,597,318,295,281],[31,421,60,49,512,1149,14008,14307,540,375,282,271],[31,431,70,55,2048,685058,765366,766534,2430,1541,335,328],[31,433,70,55,4096,1368157,690928,1375411,4843,3224,339,333],[37,127,55,46,256,631,10342,10542,336,75,268,261]],[],[0,0,0,0],[40003,136485,300],[54238,0,3545094,0],[2262830,709153,11741,21,1553698,36,0,5482999,15027,220],[0,0,0,0,0,0,0],[56943,4155811,3894994,201486,100620,107,10,10,0],[49,113037,15027,292],[0,0,0,0,0,0,0,0,0,0]],
 "near 4":[[],[],[[47,73,55,46,256,24446,12110,24742,342,69,280,280],[53,61,50,43,128,179,152,321,163,0,227,227]],[],[0,0,0,0],[11506,20084,34],[16784,0,850879,0],[398128,138236,1151,0,259856,3,0,241599,3148,124],[0,0,0,0,0,0,0],[16795,904683,904207,33672,16882,30,2,2,0],[19,8633,3148,170],[0,0,0,0,0,0,0,0,0,0]],
 "negative 1":[[],[],[],[["31","439","109","61","47632","10816972144","134","138","339","537","529","40"],["31","443","107","60","24033","2273510988","131","135","333","527","520","39"],["31","449","105","59","13920","46652230974","128","132","328","520","513","39"]],[0,0,0,0],[56851,182421,349],[75674,0,6072395,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[79860,6979951,6595061,272835,136136,150,12,12,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 2":[[],[],[],[["31","457","104","58","9016","683540219","126","130","324","515","507","38"],["31","461","104","57","7696","1164820564","126","129","323","513","505","38"],["31","463","104","57","7177","317514986","125","129","322","512","504","38"]],[0,0,0,0],[46256,172362,550],[63283,0,4831550,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[67616,5756016,5370287,266513,133000,187,11,11,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 3":[[],[],[],[["31","467","103","57","6334","180394756","125","129","321","510","502","38"],["37","131","99","73","33930","46652230974","128","132","325","514","511","48"],["41","97","95","77","27840","46652230974","126","130","321","507","505","50"]],[0,0,0,0],[61920,176891,313],[84626,0,6747034,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[86514,7498102,7331977,273174,136691,199,14,14,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]]
};
const modeKey=(argv.join(' ')||'support')+(oddOnly?' --odd-only':'');
if(!/^(support|lower|upper1|upper2|near [1-4]|negative [1-3])$/.test(modeKey))throw Error('choose one asserted replay shard');
const heavy=new Set(["31,353","31,359","31,367","31,373","31,379","31,383","31,389","31,397","31,401","31,409","31,419","31,421","31,431","31,433","37,127","47,73","53,61"]);
const negativeSet=new Set(["31,439","31,443","31,449","31,457","31,461","31,463","31,467","37,131","41,97"]);
const negRows=[];
const positiveTail={applied:0,pruned:0,maxBefore:0,maxAfter:0};
const capMachine=25000;
const sieve=new Uint8Array(capMachine+1);
for(let q=2;q*q<=capMachine;q++)if(!sieve[q])for(let k=q*q;k<=capMachine;k+=q)sieve[k]=1;
const windowStats={total:0,excluded:0,keptSmall:0,wide:0};
function one(p,b,lo,hi){
 const [D,F,cap]=sharpenPrefix(p,b);
 const [h,s,u]=loc(p,b),H=dH*h,S=dS*s,W=2n*dU*u;
 const test=q=>(F*H+S)*q*(q+2n)>F*W*(q-1n)*(q+1n);
 const tables=cachedResidues(H,S,W),vs=[tw(H),tw(S),tw(W)];
 if(hi!==BigInt(capMachine)||test(hi+1n))throw Error('fixed prefix q cap machine envelope');
 let left=lo,right=hi;
 while(left<right){const q=(left+right+1n)/2n;if(test(q))left=q;else right=q-1n;}
 let q=lo,m=0,keep=0;if(!(q&1n))q++;
 for(;q<=left&&test(q);q+=2n)if(!sieve[Number(q)]){
  m++;windowStats.total++;
  const state=finiteProductWindow(H,S,W,F,tables,vs,q);
  if(!state){windowStats.excluded++;continue;}
  if(state===1)windowStats.keptSmall++;else windowStats.wide++;
  keep++;mixed(p,b,q,q);if(progress&&keep%1000===1)console.log('row',String(p),String(b),String(q),Date.now()-started);
 }
 if(q-2n!==cap-(cap&1n?0n:1n))throw Error('startup cap mismatch');
 rows.push([Number(p),Number(b),Number(D),Number(F),Number(q-2n),m,keep]);
}
const bounds=[[31n,353n,50n,43n],[31n,359n,50n,43n],[31n,367n,50n,43n],[31n,373n,55n,46n],[31n,379n,55n,46n],[31n,383n,55n,46n],[31n,389n,55n,46n],[31n,397n,55n,46n],[31n,401n,55n,46n],[31n,409n,60n,49n],[31n,419n,60n,49n],[31n,421n,60n,49n],[31n,431n,70n,55n],[31n,433n,70n,55n],[37n,127n,55n,46n],[47n,73n,55n,46n],[53n,61n,50n,43n]];
if(mode==='support'){
 const prescribed=[],positive=[],negative=[],upper=[],fixed=[];
 let stop;
 for(let p=3n;;p=nextPrime(p)){
  const qp=nextPrime(p),rp=nextPrime(qp),top=mul(alpha,L(p)),vertex=mul(top,mul(L(qp),L(rp)));
  if(sign(vertex,A)<=0){stop=[p,qp,rp,...vertex].map(String);break;}
  if(p===AA)continue;
  if(sign(top,A)>0){
   let e=1n;while(sign(mul(alpha,localH(p,e)),A)<0)e++;
   prescribed.push([Number(p),Number(e-1n)]);
   continue;
  }
  let last=0n,pos=0,neg=0,tripleCount=0;
  for(let q=qp;sign(mul(top,mul(L(q),L(q))),A)>0;q=nextPrime(q)){
   last=q;const g=mul(top,L(q)),z=sign(g,A);
   if(!z)throw Error('zero limiting denominator');
   if(z<0){
    const R=(AA*g[1]-1n)/(AA*g[1]-g[0]);
    if(R>=5000n)negative.push(p+','+q);
    else{neg++;for(let r=nextPrime(q);r<=R;r=nextPrime(r))tripleCount++;}
   }else{
    let E=1n;while(sign(mul(alpha,mul(localH(p,E),localH(q,E))),A)<=0)E*=2n;
    if(E>64n)positive.push(p+','+q);else pos++;
   }
  }
  upper.push([String(p),String(qp),String(last),pos,neg]);fixed.push(tripleCount);
 }
 const snap=[stop,prescribed,positive,negative,upper,fixed];
 const exp=[["83","89","97","3590430166765481","123969936031744"],[[3,0],[5,0],[7,0],[11,0],[13,0],[17,1],[19,1],[23,3]],["31,353","31,359","31,367","31,373","31,379","31,383","31,389","31,397","31,401","31,409","31,419","31,421","31,431","31,433","37,127","47,73","53,61"],["31,439","31,443","31,449","31,457","31,461","31,463","31,467","37,131","41,97"],[["31","37","863",59,59],["37","41","257",18,23],["41","43","191",11,18],["43","47","173",9,17],["47","53","139",5,13],["53","59","113",1,12],["59","61","109",0,12],["61","67","107",0,10],["67","71","97",0,6],["71","73","89",0,4],["73","79","89",0,3],["79","83","89",0,2]],[7177,1545,1121,1065,515,439,283,148,61,31,15,2]];
 if(dH!==15032385537n||dS!==536870911n||dU!==7784628224n||JSON.stringify(snap)!==JSON.stringify(exp))throw Error('ordered support scope');
 if(JSON.stringify(positive)!==JSON.stringify([...heavy])||JSON.stringify(negative)!==JSON.stringify([...negativeSet])||JSON.stringify(positive)!==JSON.stringify(bounds.map(x=>x.slice(0,2).join(','))))throw Error('exceptional support split');
 console.log(JSON.stringify({mode,validated:true,stop,prescribed,positive,negative,upper,fixed}));
 process.exit(0);
}else if(mode==='negative'){
 
 for(const [idx,pair] of [...negativeSet].entries()){
  if(argv[1]&&Number(argv[1])!==1+Math.floor(idx/3))continue;
  const [p,q]=pair.split(',').map(BigInt),[bb,cc,R,...proof]=negativeThin(p,q);
  if(bb>125n||cc>80n||R>210000n)throw Error('negative thin machine guard');
  for(const [u,v,high] of [[p,q,bb],[q,p,cc]])for(let e=1n;e<high;e++){
   const [H,S,U]=loc(u,e),h=dH*H,s=dS*S,z=dU*U,M=h+s;
   const K0=3n+il(2n*M*(v+R+1n))+il(R);
   let k=1n;while(v**k<=M*R*R*((K0+1n)*(k+1n)+2n*R+1n))k++;
   const fc=logBin(v,2n*M*(v+k+1n)*R**(k-1n)),dc=k-1n+logBin(v,2n*M*(R+k+1n));
   boundedJump(v,q,h,s,z,R,k,fc,dc,productBound(h,s,2n*z));
  }
  negRows.push([String(p),String(q),...[bb,cc,R,...proof].map(String)]);
  if(progress)console.log('negative',JSON.stringify(negRows.at(-1)),Date.now()-started);
 }
}else if(mode==='near'){
 
 for(const [idx,[p,q,bb,cc]] of bounds.entries()){
  if(argv[1]&&Number(argv[1])!==1+Math.floor(idx/5))continue;
  const T=commonNear(p,q,bb,cc);
  if(!T[0])throw Error('near analytical cutoff fails at '+[p,q,bb,cc,T]);
  for(let b=1n;b<bb;b++)mixed(p,b,q,q);
  for(let c=1n;c<cc;c++)mixed(q,c,p,q);
  nearRows.push([Number(p),Number(q),Number(bb),Number(cc),...T.slice(1).map(Number)]);
  if(progress)console.log('near',JSON.stringify(nearRows.at(-1)),Date.now()-started);
 }
}else {
 const group=0;
 for(let p=3n;;p=nextPrime(p)){
 const qp=nextPrime(p),rp=nextPrime(qp),top=mul(alpha,L(p));
 if(sign(mul(top,mul(L(qp),L(rp))),A)<=0)break;
 if(p===AA||mode==='lower'&&p>23n||mode==='upper1'&&p!==31n||mode==='upper2'&&p<=31n)continue;
 byP.push(Number(p));
 if(sign(top,A)>0){
  for(let b=1n;b<100n;b++){
   const [H,,U]=loc(p,b);
   if(sign(mul(alpha,Q(H,U)),A)>=0)break;
   if(b===99n)throw Error('first exponent envelope');
   if(!group||group===1&&(p!==19n||b===1n)||group===2&&b===2n||group===3)one(p,b,qp,25000n);
  }
 }else for(let q=qp;sign(mul(top,mul(L(q),L(q))),A)>0;q=nextPrime(q)){
  if(heavy.has(p+','+q)||negativeSet.has(p+','+q))continue;
  if(progress)console.log('support',String(p),String(q),Date.now()-started);
  const gg=mul(top,L(q)),sig=sign(gg,A);
  if(sig===0)throw Error('mixed limiting equality');
  if(sig<0){
   for(let r=nextPrime(q);sign(mul(gg,L(r)),A)>0;r=nextPrime(r)){
    st.fullSupports++;visit(dH,dS,dU,[p,q,r],st);
   }
  }else{
   let E=1n;while(sign(mul(alpha,mul(localH(p,E),localH(q,E))),A)<=0)E*=2n;
   if(E>64n)throw Error('unclassified heavy support');
   for(const [u,v] of [[p,q],[q,p]])for(let e=1n;e<E;e++)mixed(u,e,v,q);
  }
 }
}
}
const got=[byP,rows,nearRows,negRows,Object.values(windowStats),Object.values(proxyStats),Object.values(maskStats),Object.values(uniformStats),Object.values(late),Object.values(jump),Object.values(positiveTail),Object.values(st)];
if(JSON.stringify(got)!==JSON.stringify(expected[modeKey]))throw Error('literal a28 nonresonant scope mismatch '+JSON.stringify(got));
console.log(JSON.stringify({mode,validated:true,oddOnly,selector:argv[1]||null,byP,rows,nearRows,negRows,windowStats,proxyStats,maskStats,uniformStats,late,jump,positiveTail,st,elapsedMs:Date.now()-started,solutions:0}));
