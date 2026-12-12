'use strict';
// Exact a=27 with exact periodic exponent masks.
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
const aExp=27n,AA=aExp+1n,t=1n<<AA;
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
 "lower 1":[[3,5,7,11,13,17,19],[[17,1,4,14,331,60,54],[19,1,4,9,239,44,37]],[],[],[104,13,1,90],[615,66,1],[728,0,8244,0],[1196,159,1,0,854,0,0,36991,35,21],[621,452,0,0,0,144,0],[939,11155,8400,113,58,0,0,0,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "lower 2":[[19],[[19,2,13,14,21769,2434,1523]],[],[],[2434,911,1163,360],[2210,253,0],[3040,0,12758,0],[12644,521,0,0,2759,0,0,929994,560,17],[122573,51835,0,5,0,55444,0],[3528,32299,13095,337,184,0,0,0,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "lower 3":[[23],[[23,1,4,21,141,25,23],[23,2,4,6,391,68,63],[23,3,4,21,689,115,106],[23,4,8,12,4697,625,331]],[],[],[833,310,29,494],[3037,343,5],[3894,0,36926,0],[23218,6417,18,0,6308,0,0,145960,696,20],[18917,8580,0,0,0,8972,0],[4835,55259,37614,577,303,1,1,1,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "upper1a":[[29],[],[],[],[0,0,0,0],[9480,4571,14],[13665,0,280821,0],[979550,55843,482,0,922077,38,0,614708,14624,46],[0,0,0,0,0,0,0],[15555,324436,290473,9198,4549,5,0,0,0],[67,26728,14624,69],[0,0,0,0,0,0,0,0,0,0]],
 "upper1b":[[29],[],[],[],[0,0,0,0],[19829,16580,28],[30801,0,1000745,0],[5535720,180896,3364,4,5353195,135,0,2459458,9717,78],[0,0,0,0,0,0,0],[32773,1087086,1036031,34077,17095,19,2,2,0],[114,25443,9717,111],[451554,18103,2586,433,4107,0,0,0,0,0,[65,65,65],108474651,84]],
 "upper1c":[[29],[],[],[],[0,0,0,0],[0,0,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0],[0,0,0,0],[1022355,42529,1989,417,9451,0,0,0,0,0,[63,63,63],244387372,347]],
 "upper2":[[31],[],[],[],[0,0,0,0],[15450,11108,45],[22969,0,693336,0],[2676763,184138,6602,22,2491039,470,0,2857125,7226,89],[0,0,0,0,0,0,0],[23931,735405,716223,20748,10321,25,2,2,0],[97,26948,7226,134],[322144,16044,1111,388,3787,0,0,0,0,0,[58,58,58],63486571,101]],
 "upper3":[[37,41,43,47,53,59,61,67,71,73],[],[],[],[0,0,0,0],[11470,6889,38],[16739,0,431052,0],[1608665,204665,1902,4,1402430,89,0,5155664,4156,75],[0,0,0,0,0,0,0],[16944,450760,445015,11550,5821,30,6,6,0],[86,19897,4156,116],[210478,12243,532,282,4059,0,0,0,0,0,[41,41,41],25408691,116]],
 "near 1":[[],[],[[29,541,50,43,128,128,273,348,151,12,241,232],[29,547,55,46,128,128,469,544,146,9,246,235],[29,557,55,46,128,128,622,697,142,13,248,237],[29,563,50,43,128,128,335,409,142,21,243,233],[29,569,50,43,128,128,275,349,139,24,242,232],[29,571,60,49,128,128,7948,8023,133,14,270,255]],[],[0,0,0,0],[7953,7105,24],[12729,0,472499,0],[1853030,100122,1433,3,1752266,36,0,22905,943,78],[0,0,0,0,0,0,0],[13615,515983,489151,15758,7840,18,1,1,0],[51,6063,943,102],[0,0,0,0,0,0,0,0,0,0]],
 "near 2":[[],[],[[29,577,55,46,128,128,5762,5837,133,22,267,253],[29,587,55,46,128,128,495,569,127,28,247,236],[29,593,55,46,128,128,1995,2069,124,31,258,246],[29,599,55,46,128,128,845,919,120,35,251,240],[29,601,55,46,128,128,2447,2521,119,36,260,247],[29,607,55,46,128,128,4255,4329,115,40,265,251]],[],[0,0,0,0],[8030,7223,15],[12868,0,480184,0],[2648600,185848,6294,7,2462194,73,0,91353,17911,72],[0,0,0,0,0,0,0],[13869,530700,497623,16208,8015,11,1,1,0],[69,26760,17911,126],[0,0,0,0,0,0,0,0,0,0]],
 "near 3":[[],[],[[29,613,55,46,128,128,614,688,110,45,249,238],[29,617,55,46,128,128,714,787,107,48,250,239],[29,619,55,46,128,128,5446,5520,106,49,267,253],[29,631,55,46,128,129,886,959,95,60,252,240],[29,641,55,46,256,256,1063,1203,341,70,256,245],[29,643,55,46,256,256,1498,1638,339,72,259,247]],[],[0,0,0,0],[7871,7144,17],[12378,0,456343,0],[3742212,370727,9614,14,3370253,53,0,128340,2123,70],[0,0,0,0,0,0,0],[13608,517887,474295,16372,8100,9,0,0,0],[94,18624,2123,162],[0,0,0,0,0,0,0,0,0,0]],
 "near 4":[[],[],[[29,647,55,46,256,256,813,953,334,77,254,243],[29,653,55,46,256,256,1383,1523,327,84,258,247],[29,659,55,46,256,256,1621,1760,319,92,260,248],[29,661,55,46,256,256,1335,1474,316,95,258,247],[29,673,55,46,256,256,2663,2802,297,114,264,252],[29,677,60,49,256,256,19296,19435,287,116,281,266]],[],[0,0,0,0],[8327,7753,28],[12631,0,463852,0],[5569864,855607,27771,17,4712759,97,0,514739,60869,74],[0,0,0,0,0,0,0],[14206,542784,482520,16749,8402,18,5,5,0],[132,90263,60869,222],[0,0,0,0,0,0,0,0,0,0]],
 "near 5":[[],[],[[29,683,55,46,256,256,1647,1786,277,134,260,248],[29,691,60,49,256,256,7880,8019,256,147,274,259],[29,701,55,46,256,295,2730,2868,230,181,265,253],[29,709,60,49,512,512,4297,4566,711,204,271,258],[29,719,60,49,512,512,5561,5830,666,249,273,260],[29,727,60,49,512,512,14736,15005,619,296,281,267]],[],[0,0,0,0],[10570,9798,35],[14926,0,558022,0],[8335577,2361346,76018,71,5973500,200,0,1651738,20440,76],[0,0,0,0,0,0,0],[17276,685524,578857,18425,9288,13,2,2,0],[207,116295,20440,319],[0,0,0,0,0,0,0,0,0,0]],
 "near 6":[[],[],[[29,733,65,52,512,566,74854,75123,571,336,296,279],[29,739,60,49,512,704,10474,10742,516,399,280,266],[29,743,65,52,1024,1024,41507,42036,1490,441,293,278],[29,751,60,49,1024,1212,25129,25657,1363,576,289,275],[29,757,60,49,1024,1870,23580,24107,1215,724,290,276],[29,761,65,52,1024,2592,42074,42601,1071,860,296,282]],[],[0,0,0,0],[24139,40150,80],[30294,0,1497678,0],[8820181,2730461,67420,57,6089777,103,0,16633799,63331,165],[0,0,0,0,0,0,0],[35005,1900667,1570054,56688,28065,33,2,2,0],[166,481364,63331,341],[0,0,0,0,0,0,0,0,0,0]],
 "near 7":[[],[],[[29,769,70,55,2048,21509,201356,202401,2608,1363,315,303],[29,773,70,55,2048,194744,157741,198801,2060,1911,321,311],[31,251,55,46,128,128,1542,1629,130,25,249,240],[31,257,55,46,128,140,15318,15405,107,48,269,256],[31,263,60,49,256,256,19186,19352,320,83,273,261],[31,269,55,46,256,496,10129,10294,239,172,270,259]],[],[0,0,0,0],[38772,92646,107],[50548,0,3616769,0],[3171122,694389,52723,60,2476320,216,0,7797802,103751,244],[0,0,0,0,0,0,0],[54517,4276163,3833569,128953,64370,85,10,10,0],[79,223971,103751,363],[0,0,0,0,0,0,0,0,0,0]],
 "near 8":[[],[],[[31,271,55,46,512,828,9040,9362,698,225,270,261],[31,277,65,52,1024,121672,264552,265186,1097,834,314,307],[37,107,55,46,128,128,88589,88697,145,10,278,265],[37,109,50,43,256,740,4338,4544,357,62,257,251],[41,83,50,43,128,147,1596,1712,157,6,242,237],[47,67,60,49,256,89600,13679,89890,304,99,286,288]],[],[0,0,0,0],[37725,55594,160],[53764,0,3067860,0],[1564413,541721,24675,30,1022337,80,0,2268709,10120,195],[0,0,0,0,0,0,0],[54802,3292793,3212459,88464,44457,139,11,11,0],[48,54008,10120,258],[0,0,0,0,0,0,0,0,0,0]],
 "negative 1":[[],[],[],[["29","787","115","57","205413","159574714691","140","144","352","557","547","38"],["29","797","111","55","48005","29706938884","133","137","339","537","528","37"],["29","809","109","54","25338","2059529560","131","134","333","528","519","36"]],[0,0,0,0],[58723,154028,121],[72119,0,5943989,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[80849,7115462,6324296,217225,108627,78,4,4,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 2":[[],[],[],[["29","811","109","54","23520","22519817363","130","134","333","528","518","36"],["29","821","108","54","17375","5305682767","129","133","330","524","514","36"],["29","823","108","53","16524","2456388476","129","133","330","523","513","35"]],[0,0,0,0],[48585,107296,199],[60522,0,4907385,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[69367,5976830,5186657,157122,78467,98,10,10,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 3":[[],[],[],[["29","827","108","53","15060","5668444486","128","132","329","522","512","35"],["29","829","108","53","14425","1028327002","128","132","328","521","511","35"],["29","839","107","53","11945","1348366438","127","131","327","519","509","35"]],[0,0,0,0],[45956,100073,147],[57296,0,4613680,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[66381,5683705,4876427,147972,73928,96,9,9,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 4":[[],[],[],[["29","853","107","52","9680","410874552","127","130","325","516","507","35"],["29","857","107","52","9193","1209207467","126","130","325","516","506","35"],["29","859","107","52","8968","257328622","126","130","325","515","506","35"]],[0,0,0,0],[42755,93876,172],[53025,0,4206942,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[62637,5309790,4461994,138550,69160,94,9,9,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 5":[[],[],[],[["29","863","106","52","8554","419647348","126","130","324","515","505","35"],["29","877","106","52","7384","216711642","125","129","323","513","503","34"],["29","881","106","52","7112","268958041","125","129","323","512","503","34"]],[0,0,0,0],[41486,90027,129],[51064,0,4065139,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[61187,5206140,4314790,133007,66272,76,3,3,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 6":[[],[],[],[["29","883","106","52","6984","206469209","125","129","322","512","502","34"],["29","887","106","52","6743","152136090","125","129","322","512","502","34"],["29","907","105","51","5774","124223735","124","128","321","510","500","34"]],[0,0,0,0],[40278,84041,158],[49091,0,3906805,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[59794,5087768,4139904,123873,62193,105,7,7,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 7":[[],[],[],[["29","911","105","51","5617","152653516","124","128","321","510","500","34"],["29","919","105","51","5331","432964594","124","128","320","509","499","34"],["29","929","105","51","5017","129585754","124","128","320","509","499","34"]],[0,0,0,0],[38573,84592,180],[46094,0,3611373,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[57668,4870917,3850395,123971,62008,94,4,4,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 8":[[],[],[],[["31","281","107","65","78400","22519817363","132","136","334","529","522","42"],["31","283","104","63","26320","22519817363","128","132","324","514","507","41"],["31","293","100","60","6289","520168756","121","125","312","495","488","39"]],[0,0,0,0],[59383,144972,337],[80190,0,6481966,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[82749,7156113,6924150,216433,108133,197,21,21,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 9":[[],[],[],[["37","113","95","72","12544","22519817363","121","125","310","490","487","47"],["43","79","89","77","10192","22519817363","119","123","305","482","480","49"]],[0,0,0,0],[40467,86955,288],[56746,0,4516355,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[57034,4859019,4836188,138726,69300,206,23,23,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 1 --odd-only":[[],[],[],[["29","787","115","57","205413","159574714691","140","144","352","557","547","38"],["29","797","111","55","48005","29706938884","133","137","339","537","528","37"],["29","809","109","54","25338","2059529560","131","134","333","528","519","36"]],[0,0,0,0],[58723,710345,679],[72108,0,4807471,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[80849,7115462,6324296,969499,484682,455,37,37,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0]]
};
const modeKey=(argv.join(' ')||'support')+(oddOnly?' --odd-only':'');
if(modeKey!=='support'&&!Object.hasOwn(expected,modeKey))throw Error('choose one asserted replay shard');
const heavy=new Set(["29,541","29,547","29,557","29,563","29,569","29,571","29,577","29,587","29,593","29,599","29,601","29,607","29,613","29,617","29,619","29,631","29,641","29,643","29,647","29,653","29,659","29,661","29,673","29,677","29,683","29,691","29,701","29,709","29,719","29,727","29,733","29,739","29,743","29,751","29,757","29,761","29,769","29,773","31,251","31,257","31,263","31,269","31,271","31,277","37,107","37,109","41,83","47,67"]);
const negativeSet=new Set(["29,787","29,797","29,809","29,811","29,821","29,823","29,827","29,829","29,839","29,853","29,857","29,859","29,863","29,877","29,881","29,883","29,887","29,907","29,911","29,919","29,929","31,281","31,283","31,293","37,113","43,79"]);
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
const bounds=[[29n,541n,50n,43n],[29n,547n,55n,46n],[29n,557n,55n,46n],[29n,563n,50n,43n],[29n,569n,50n,43n],[29n,571n,60n,49n],[29n,577n,55n,46n],[29n,587n,55n,46n],[29n,593n,55n,46n],[29n,599n,55n,46n],[29n,601n,55n,46n],[29n,607n,55n,46n],[29n,613n,55n,46n],[29n,617n,55n,46n],[29n,619n,55n,46n],[29n,631n,55n,46n],[29n,641n,55n,46n],[29n,643n,55n,46n],[29n,647n,55n,46n],[29n,653n,55n,46n],[29n,659n,55n,46n],[29n,661n,55n,46n],[29n,673n,55n,46n],[29n,677n,60n,49n],[29n,683n,55n,46n],[29n,691n,60n,49n],[29n,701n,55n,46n],[29n,709n,60n,49n],[29n,719n,60n,49n],[29n,727n,60n,49n],[29n,733n,65n,52n],[29n,739n,60n,49n],[29n,743n,65n,52n],[29n,751n,60n,49n],[29n,757n,60n,49n],[29n,761n,65n,52n],[29n,769n,70n,55n],[29n,773n,70n,55n],[31n,251n,55n,46n],[31n,257n,55n,46n],[31n,263n,60n,49n],[31n,269n,55n,46n],[31n,271n,55n,46n],[31n,277n,65n,52n],[37n,107n,55n,46n],[37n,109n,50n,43n],[41n,83n,50n,43n],[47n,67n,60n,49n]];
if(mode==='support'){
 const prescribed=[],positive=[],negative=[],upper=[],fixed=[];
 let stop;
 for(let p=3n;;p=nextPrime(p)){
  const qp=nextPrime(p),rp=nextPrime(qp),top=mul(alpha,L(p)),vertex=mul(top,mul(L(qp),L(rp)));
  if(sign(vertex,A)<=0){stop=[p,qp,rp,...vertex].map(String);break;}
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
 const exp=[["79","83","89","4229595478419349","151088359538688"],[[3,0],[5,0],[7,0],[11,0],[13,0],[17,1],[19,2],[23,4]],["29,541","29,547","29,557","29,563","29,569","29,571","29,577","29,587","29,593","29,599","29,601","29,607","29,613","29,617","29,619","29,631","29,641","29,643","29,647","29,653","29,659","29,661","29,673","29,677","29,683","29,691","29,701","29,709","29,719","29,727","29,733","29,739","29,743","29,751","29,757","29,761","29,769","29,773","31,251","31,257","31,263","31,269","31,271","31,277","37,107","37,109","41,83","47,67"],["29,787","29,797","29,809","29,811","29,821","29,823","29,827","29,829","29,839","29,853","29,857","29,859","29,863","29,877","29,881","29,883","29,887","29,907","29,911","29,919","29,929","31,281","31,283","31,293","37,113","43,79"],[["29","31","1567",89,89],["31","37","557",42,40],["37","41","223",15,18],["41","43","167",9,16],["43","47","151",7,14],["47","53","131",3,13],["53","59","113",0,14],["59","61","103",0,10],["61","67","101",0,8],["67","71","89",0,5],["71","73","89",0,4],["73","79","89",0,3]],[13558,3787,691,879,559,602,1006,169,92,40,16,5]];
 if(dH!==7247757313n||dS!==268435455n||dU!==3758096384n||JSON.stringify(snap)!==JSON.stringify(exp))throw Error('ordered support scope');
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
  if(argv[1]&&Number(argv[1])!==1+Math.floor(idx/6))continue;
  const T=commonNear(p,q,bb,cc);
  if(!T[0])throw Error('near analytical cutoff fails at '+[p,q,bb,cc,T]);
  for(let b=1n;b<bb;b++)mixed(p,b,q,q);
  for(let c=1n;c<cc;c++)mixed(q,c,p,q);
  nearRows.push([Number(p),Number(q),Number(bb),Number(cc),...T.slice(1).map(Number)]);
  if(progress)console.log('near',JSON.stringify(nearRows.at(-1)),Date.now()-started);
 }
}else {
 const group=argv[1]?Number(argv[1]):0;
 for(let p=3n;;p=nextPrime(p)){
 const qp=nextPrime(p),rp=nextPrime(qp),top=mul(alpha,L(p));
 if(sign(mul(top,mul(L(qp),L(rp))),A)<=0)break;
 if(mode==='lower'&&(p>23n||group===1&&p>19n||group===2&&p!==19n||group===3&&p<23n)||mode.startsWith('upper1')&&p!==29n||mode==='upper2'&&p!==31n||mode==='upper3'&&p<37n)continue;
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
  if(mode==='upper1a'&&q>400n||mode==='upper1b'&&(q<=400n||q>1000n)||mode==='upper1c'&&q<=1000n)continue;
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
if(JSON.stringify(got)!==JSON.stringify(expected[modeKey]))throw Error('literal a27 scope mismatch '+JSON.stringify(got));
console.log(JSON.stringify({mode,validated:true,oddOnly,selector:argv[1]||null,byP,rows,nearRows,negRows,windowStats,proxyStats,maskStats,uniformStats,late,jump,positiveTail,st,elapsedMs:Date.now()-started,solutions:0}));
