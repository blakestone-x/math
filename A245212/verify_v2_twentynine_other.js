'use strict';
// a=29 complement; top b=29 is replayed separately.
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
const aExp=29n,AA=aExp+1n,t=1n<<AA;
const dH=aExp*t+1n,dS=t-1n,dU=AA*(t/2n),alpha=Q(dH,t),beta=Q(dS,t),A=Q(AA);
const L=p=>Q(p,p-1n);
const st={nodes:0,rays:0,checked:0,maxE:0,fullSupports:0,partialSupports:0,
 smallPrimeCandidates:0,largeRecovered:0,terminalRays:0,terminalChecks:0};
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
  if(lastF>150000n)throw Error('positive replay workload guard '+[u,e,v,lastF]);
  const apply=lastF>50000n,profiles=apply?maskProfiles(H0,S0,2n*U0,v):[];
  if(apply)positiveMaskStats.rows++;
  for(let f=1n;f<=lastF;f++){
   const C=f+1n,dmax=f+1n+logq(v,2n*M*(f+1n)),dhi=f>=f0&&dmax>=D0?D0-1n:dmax;
   let lo=lowerD(Ffloor,C);const hi=dhi+1n;
   if(lo>hi)continue;
   if(apply){
    const width=Number(hi-lo+1n);positiveMaskStats.rectangular+=width;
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
function seekD(D,hi,masks,count=true){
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
 if(c>lo&&count)maskStats.skippedD+=c-lo;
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
 if(lim>8192n)throw Error('near lim');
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
 "lower":[[3,5,7,11,13,17,19,23],[[17,1,4,14,547,94,89],[19,1,4,9,333,59,47],[23,1,4,21,171,30,29],[23,2,4,6,719,119,90],[23,3,10,21,4315,581,380]],[],[],[883,248,28,607],[3541,279,1],[4843,0,40110,0],[14540,2966,2,0,6233,0,0,216065,136,21],[35841,19047,0,0,0,12870,0],[5639,58816,40814,555,263,0,0,0,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "upper1a":[[31],[],[],[],[0,0,0,0],[35824,30504,78],[54380,0,1559030,0],[7983497,296298,2846,10,7681300,266,0,8994507,26938,81],[0,0,0,0,0,0,0],[58492,1697615,1621941,60831,30224,47,8,8,0],[207,83936,26938,118],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "upper1b":[[31],[],[],[],[0,0,0,0],[0,0,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0],[0,0,0,0],[0,0,0,0,0],[1514604,55594,3369,435,14072,0,0,0,0,0,[62,62,62],370113989,486]],
 "upper2":[[37,41,43,47,53,59,61,67,71,73,79],[],[],[],[0,0,0,0],[18171,17638,69],[26716,0,747822,0],[2642179,373262,3357,3,2266874,52,0,236421,10989,93],[0,0,0,0,0,0,0],[27138,796216,784398,30377,15292,51,7,7,0],[126,59982,10989,148],[0,0,0,0,0],[379265,20084,1127,289,6769,0,0,0,0,0,[40,40,40],49857827,199]],
 "toplow 1":[[29],[[29,1,4,14,127,21,21],[29,2,4,6,225,38,36],[29,3,4,14,277,49,48],[29,4,4,6,413,70,59],[29,5,4,14,457,78,76],[29,6,4,4,743,122,98],[29,7,4,14,671,111,110],[29,8,4,6,931,148,138],[29,9,4,14,933,148,148],[29,10,4,6,1299,201,169],[29,11,4,14,1261,195,192],[29,12,4,6,1787,267,204],[29,13,4,14,1681,253,253],[29,14,4,4,3235,447,262],[29,15,4,14,2245,324,321]],[],[],[2472,337,145,1990],[17376,4574,14],[21338,0,348128,0],[166847,91284,113,0,49625,0,0,705615,101705,31],[2443,597,0,0,0,1846,0],[28968,515477,359481,10276,5113,7,2,2,0],[0,0,0,0],[1,1628848,422362,1196366,10120],[0,0,0,0,0,0,0,0,0,0]],
 "toplow 2":[[29],[[29,16,4,6,3479,477,358],[29,17,4,14,3033,424,409],[29,18,4,6,5143,675,534],[29,19,4,14,4217,567,541],[29,20,4,6,8393,1041,756],[29,21,4,14,6195,794,783],[29,22,5,6,17543,2007,761],[29,23,5,14,10169,1239,1201]],[],[],[7224,1881,880,4463],[51393,16953,18],[57939,0,1107169,0],[348294,127977,38,0,143357,0,0,7748363,1556,33],[113857,58278,0,0,0,47470,0],[88425,1869891,1143254,34312,17279,4,1,1,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "toplow 3":[[29],[[29,24,6,6,207527,18586,2731]],[],[],[18586,15855,1608,1123],[12461,3382,1],[15762,0,294889,0],[74517,19284,5,0,36889,0,0,5132058,370,33],[75369,23014,0,0,0,48250,0],[21585,477541,302031,6956,3529,1,1,1,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "toplow 4":[[29],[[29,25,8,14,22235,2480,2400]],[],[],[2480,80,953,1447],[19997,3676,0],[21970,0,382759,0],[96392,21612,2,0,39876,0,0,44455149,1154,35],[251147,145566,0,3,0,65822,0],[35145,755768,391662,8682,4366,0,0,0,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "toplow 5":[[29],[[29,26,10,10,334231,28726,2646]],[],[],[28726,26080,641,2005],[22475,4450,2],[30069,0,501146,0],[107450,16163,0,0,54448,0,0,18807891,618,33],[343551,159792,0,0,0,137005,0],[39231,855506,510500,9303,4680,1,0,0,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "toplow 6":[[29],[[29,27,15,15,459461,38415,4485]],[],[],[38415,33930,1283,3202],[38608,13162,2],[51730,0,697227,0],[270201,26215,1,0,79348,0,0,10569786,4296,32],[699319,247264,0,4,0,379793,0],[67906,1427182,722857,25597,12763,3,2,2,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "toplow 7":[[29],[[29,28,29,30,705605,56959,17275]],[],[],[56959,39684,9206,8069],[71858,20347,3],[110183,0,950632,0],[355722,11921,0,0,123174,0,0,100785677,2133,32],[5567029,2279413,0,13,0,2381126,0],[126010,2435877,982554,31922,16044,0,0,0,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 1":[[],[],[[31,607,50,43,128,128,210,314,151,12,247,238],[31,613,50,43,128,128,204,317,149,14,247,238],[31,617,55,46,128,128,315,390,145,10,250,240],[31,619,50,43,128,128,217,320,147,16,248,238],[31,631,55,46,128,128,336,411,140,15,251,241]],[],[0,0,0,0],[6352,7688,25],[10142,0,349105,0],[1376022,63182,1668,0,1312438,30,0,76160,429,72],[0,0,0,0,0,0,0],[10811,383809,366030,16150,8055,6,1,1,0],[37,2961,429,91],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 2":[[],[],[[31,641,55,46,128,128,311,385,136,19,250,240],[31,643,60,49,128,128,10489,10564,133,14,280,265],[31,647,55,46,128,128,748,822,134,21,258,246],[31,653,55,46,128,128,375,449,131,24,252,242],[31,659,60,49,128,128,5283,5358,126,21,274,260]],[],[0,0,0,0],[7213,9374,22],[11651,0,430523,0],[1916508,99175,2590,4,1816818,50,0,14002,1239,78],[0,0,0,0,0,0,0],[12431,473045,452073,20301,10107,19,0,0,0],[49,6799,1239,109],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 3":[[],[],[[31,661,55,46,128,128,2572,2646,128,27,268,255],[31,673,55,46,128,128,2260,2334,122,33,267,254],[31,677,60,49,128,128,14707,14781,117,30,283,268],[31,683,55,46,128,128,578,652,116,39,256,245],[31,691,55,46,128,128,466,540,111,44,254,243]],[],[0,0,0,0],[6811,8151,37],[10922,0,395020,0],[2363345,152785,1755,4,2210113,44,0,292155,10523,76],[0,0,0,0,0,0,0],[11760,440265,414853,18399,9162,18,4,4,0],[59,17905,10523,127],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 4":[[],[],[[31,701,55,46,128,128,1091,1165,105,50,261,249],[31,709,55,46,128,128,692,765,99,56,258,246],[31,719,55,46,128,133,620,693,91,64,257,246],[31,727,60,49,256,256,9267,9407,338,65,282,268],[31,733,55,46,256,256,1514,1654,335,76,267,255]],[],[0,0,0,0],[6624,7809,27],[10399,0,373478,0],[3380753,312539,10082,12,3067615,64,0,92711,22682,76],[0,0,0,0,0,0,0],[11476,426275,392937,17713,8800,19,4,4,0],[81,36771,22682,163],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 5":[[],[],[[31,739,55,46,256,256,1709,1849,329,82,268,256],[31,743,60,49,256,256,4442,4582,322,81,276,263],[31,751,55,46,256,256,956,1095,315,96,263,252],[31,757,55,46,256,256,2739,2878,308,103,272,259],[31,761,55,46,256,256,1139,1278,302,109,265,253]],[],[0,0,0,0],[6765,7759,34],[10266,0,364802,0],[4537659,597627,10882,8,3938714,74,0,653380,3195,75],[0,0,0,0,0,0,0],[11590,428461,383958,17331,8553,17,2,2,0],[108,25209,3195,205],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 6":[[],[],[[31,769,60,49,256,256,13611,13750,288,115,286,271],[31,773,55,46,256,256,2145,2284,284,127,270,258],[31,787,60,49,256,256,5659,5798,255,148,279,265],[31,797,60,49,256,280,16608,16747,232,171,288,273],[31,809,60,49,512,512,4452,4721,709,206,279,266]],[],[0,0,0,0],[7751,9358,25],[11420,0,417665,0],[6686680,1500463,36169,32,5185193,113,0,435636,48914,75],[0,0,0,0,0,0,0],[13118,503507,439237,19367,9810,18,3,3,0],[159,131596,48914,318],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 7":[[],[],[[31,811,60,49,512,512,2969,3238,702,213,275,264],[31,821,60,49,512,512,6188,6457,664,251,282,269],[31,823,60,49,512,512,5306,5575,655,260,280,268],[31,827,60,49,512,512,8143,8412,636,279,284,271],[31,829,65,52,512,512,41221,41490,623,284,298,282]],[],[0,0,0,0],[9755,11707,50],[13476,0,502514,0],[7917987,2246442,54965,67,5671612,141,0,721093,14091,79],[0,0,0,0,0,0,0],[15814,631077,527301,22079,10936,27,3,3,0],[192,128120,14091,338],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 8":[[],[],[[31,839,60,49,512,584,7291,7559,563,352,284,271],[31,853,65,52,1024,1024,75945,76473,1453,478,306,290],[31,857,60,49,1024,1027,16518,17046,1402,537,293,279],[31,859,65,52,1024,1071,85006,85534,1369,562,307,291],[31,863,65,52,1024,1291,352618,353146,1298,633,320,302]],[],[0,0,0,0],[16089,25002,66],[20411,0,873535,0],[8029741,2309421,73107,109,5720429,171,0,2065177,289988,123],[0,0,0,0,0,0,0],[24051,1138446,918440,38176,18978,35,2,2,0],[156,795930,289988,341],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 9":[[],[],[[31,877,65,52,2048,4366,124505,125550,2902,1077,314,300],[31,881,65,52,2048,13079,133056,134101,2655,1324,318,305],[31,883,70,55,2048,28505,165383,166427,2485,1486,322,310],[31,887,70,55,4096,186299,398459,400539,6079,1988,335,325],[37,149,55,46,256,316,3632,3825,346,65,262,254]],[],[0,0,0,0],[50639,158953,226],[62386,0,4836668,0],[2325536,767329,17564,20,1558227,42,0,10163594,1427972,245],[0,0,0,0,0,0,0],[68974,5930508,5181591,213951,106961,150,3,3,0],[38,1930755,1427972,365],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 10":[[],[],[[37,151,60,49,256,3221,28752,28945,268,135,287,279],[41,107,55,46,256,8972,10154,10367,322,89,278,275],[41,109,65,52,8192,3907890,3934489,3940985,11944,4323,347,345],[47,79,50,43,128,415,3247,3369,150,13,258,253],[53,67,55,46,256,9833,11192,11444,326,85,277,276]],[],[0,0,0,0],[36861,79198,168],[53779,0,3054768,0],[281833,123408,1906,2,158427,7,0,347097,249730,155],[0,0,0,0,0,0,0],[54121,3303400,3278691,132681,66234,147,13,13,0],[9,269381,249730,240],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 1":[[],[],[],[["31","907","115","57","116486","280342021999","142","146","359","568","558","38"],["31","911","114","57","74454","23752547473","140","144","355","562","552","38"],["31","919","112","56","43484","21609470789","137","141","350","555","545","37"]],[0,0,0,0],[60367,178576,413],[73922,0,6173287,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[83391,7451800,6589099,251261,125569,197,9,9,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 2":[[],[],[],[["31","929","111","55","28800","96529389978","136","140","346","549","539","37"],["31","937","111","55","22767","2750385350","135","139","344","546","536","36"],["31","941","110","55","20634","8248071790","134","138","343","545","535","36"]],[0,0,0,0],[51020,154860,273],[63132,0,5143378,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[72739,6395725,5530113,223402,111405,148,7,7,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 3":[[],[],[],[["31","947","110","54","18114","1124981340","134","138","342","543","533","36"],["31","953","110","54","16166","17562036868","133","137","341","541","531","36"],["31","967","109","54","12976","4181813406","132","136","339","539","529","36"]],[0,0,0,0],[47347,130754,330],[58537,0,4736780,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[68460,5954563,5067852,189964,94611,138,10,10,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 4":[[],[],[],[["31","971","109","54","12295","601164472","132","136","339","538","528","36"],["31","977","109","54","11407","506492244","132","136","338","537","527","35"],["31","983","109","53","10648","1789356741","131","135","338","536","526","35"]],[0,0,0,0],[45181,117540,187],[55599,0,4500864,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[66019,5741650,4809968,172504,86340,97,4,4,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 5":[[],[],[],[["31","991","108","53","9791","1402529774","131","135","337","535","525","35"],["31","997","108","53","9241","1103605495","131","135","337","535","525","35"],["31","1009","108","53","8322","228880666","130","134","336","534","523","35"]],[0,0,0,0],[43128,121906,314],[52538,0,4196874,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[63477,5478276,4512448,175740,87840,135,9,9,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 6":[[],[],[],[["31","1013","108","53","8060","1124467985","130","134","335","533","523","35"],["31","1019","108","53","7699","1137181094","130","134","335","532","522","35"],["31","1021","108","53","7586","229086871","130","134","335","532","522","35"]],[0,0,0,0],[42207,116901,282],[51094,0,4088127,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[62578,5420511,4396116,168894,84402,122,7,7,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 7":[[],[],[],[["31","1031","108","53","7076","459876509","130","134","334","531","521","35"],["31","1033","108","52","6983","328438241","130","133","334","531","521","35"],["31","1039","108","52","6720","161881054","130","133","334","531","521","35"]],[0,0,0,0],[40996,106816,291],[49193,0,3916775,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[61146,5252088,4197206,154499,77405,156,7,7,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 8":[[],[],[],[["31","1049","107","52","6330","612932845","129","133","334","530","520","35"],["31","1051","107","52","6258","434461476","129","133","333","530","520","35"],["31","1061","107","52","5925","233031247","129","133","333","530","519","35"]],[0,0,0,0],[39925,116077,340],[47168,0,3699117,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[59742,5119026,4007729,166251,83015,148,12,12,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 9":[[],[],[],[["31","1063","107","52","5863","132405835","129","133","333","529","519","35"],["31","1069","107","52","5687","174351403","129","133","333","529","519","35"],["31","1087","107","52","5226","114584377","129","132","332","528","518","34"]],[0,0,0,0],[39422,100190,275],[45918,0,3642891,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[59173,5068908,3909632,142741,71476,131,3,3,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 10":[[],[],[],[["31","1091","107","52","5136","646312138","129","132","332","528","518","34"],["31","1093","107","52","5092","351232064","129","132","332","528","518","34"],["31","1097","107","52","5007","723467628","129","132","332","528","517","34"]],[0,0,0,0],[38921,102070,305],[44652,0,3540651,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[58668,5058150,3812288,144178,72111,132,3,3,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 11":[[],[],[],[["37","157","98","69","8867","657012558","125","129","320","507","503","45"],["43","97","99","81","120960","96529389978","135","139","339","535","533","53"]],[0,0,0,0],[48308,151968,327],[65726,0,5307699,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[66199,5847788,5807464,232809,116533,237,20,20,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]]
};
const modeKey=(argv.join(' ')||'support')+(oddOnly?' --odd-only':'');
if(!/^(support|lower|toplow [1-7]|upper1[ab]|upper2|near (?:[1-9]|10)|negative (?:[1-9]|10|11))$/.test(modeKey))throw Error('choose replay shard');
const heavy=new Set(["31,607","31,613","31,617","31,619","31,631","31,641","31,643","31,647","31,653","31,659","31,661","31,673","31,677","31,683","31,691","31,701","31,709","31,719","31,727","31,733","31,739","31,743","31,751","31,757","31,761","31,769","31,773","31,787","31,797","31,809","31,811","31,821","31,823","31,827","31,829","31,839","31,853","31,857","31,859","31,863","31,877","31,881","31,883","31,887","37,149","37,151","41,107","41,109","47,79","53,67"]);
const negativeSet=new Set(["31,907","31,911","31,919","31,929","31,937","31,941","31,947","31,953","31,967","31,971","31,977","31,983","31,991","31,997","31,1009","31,1013","31,1019","31,1021","31,1031","31,1033","31,1039","31,1049","31,1051","31,1061","31,1063","31,1069","31,1087","31,1091","31,1093","31,1097","37,157","43,97"]);
const negRows=[];
const positiveTail={applied:0,pruned:0,maxBefore:0,maxAfter:0};
const capMachine=710000;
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
const bounds=[[31n,607n,50n,43n],[31n,613n,50n,43n],[31n,617n,55n,46n],[31n,619n,50n,43n],[31n,631n,55n,46n],[31n,641n,55n,46n],[31n,643n,60n,49n],[31n,647n,55n,46n],[31n,653n,55n,46n],[31n,659n,60n,49n],[31n,661n,55n,46n],[31n,673n,55n,46n],[31n,677n,60n,49n],[31n,683n,55n,46n],[31n,691n,55n,46n],[31n,701n,55n,46n],[31n,709n,55n,46n],[31n,719n,55n,46n],[31n,727n,60n,49n],[31n,733n,55n,46n],[31n,739n,55n,46n],[31n,743n,60n,49n],[31n,751n,55n,46n],[31n,757n,55n,46n],[31n,761n,55n,46n],[31n,769n,60n,49n],[31n,773n,55n,46n],[31n,787n,60n,49n],[31n,797n,60n,49n],[31n,809n,60n,49n],[31n,811n,60n,49n],[31n,821n,60n,49n],[31n,823n,60n,49n],[31n,827n,60n,49n],[31n,829n,65n,52n],[31n,839n,60n,49n],[31n,853n,65n,52n],[31n,857n,60n,49n],[31n,859n,65n,52n],[31n,863n,65n,52n],[31n,877n,65n,52n],[31n,881n,65n,52n],[31n,883n,70n,55n],[31n,887n,70n,55n],[37n,149n,55n,46n],[37n,151n,60n,49n],[41n,107n,55n,46n],[41n,109n,65n,52n],[47n,79n,50n,43n],[53n,67n,55n,46n]];
if(mode==='support'){
 const prescribed=[],positive=[],negative=[],upper=[],fixed=[];
 let stop;
 for(let p=3n;;p=nextPrime(p)){
  const qp=nextPrime(p),rp=nextPrime(qp),top=mul(alpha,L(p)),vertex=mul(top,mul(L(qp),L(rp)));
  if(sign(vertex,A)<=0){stop=[p,qp,rp,...vertex].map(String);break;}
  if(p===aExp)continue;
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
 const exp=[["83","89","97","7437319630901161","247939872063488"],[[3,0],[5,0],[7,0],[11,0],[13,0],[17,1],[19,1],[23,3]],["31,607","31,613","31,617","31,619","31,631","31,641","31,643","31,647","31,653","31,659","31,661","31,673","31,677","31,683","31,691","31,701","31,709","31,719","31,727","31,733","31,739","31,743","31,751","31,757","31,761","31,769","31,773","31,787","31,797","31,809","31,811","31,821","31,823","31,827","31,829","31,839","31,853","31,857","31,859","31,863","31,877","31,881","31,883","31,887","37,149","37,151","41,107","41,109","47,79","53,67"],["31,907","31,911","31,919","31,929","31,937","31,941","31,947","31,953","31,967","31,971","31,977","31,983","31,991","31,997","31,1009","31,1013","31,1019","31,1021","31,1031","31,1033","31,1039","31,1049","31,1051","31,1061","31,1063","31,1069","31,1087","31,1091","31,1093","31,1097","37,157","43,97"],[["31","37","1789",99,94],["37","41","307",22,26],["41","43","211",14,18],["43","47","193",10,19],["47","53","157",6,15],["53","59","131",2,13],["59","61","113",0,13],["61","67","113",0,12],["67","71","103",0,8],["71","73","101",0,6],["73","79","97",0,4],["79","83","89",0,2]],[14072,1855,996,1167,961,610,776,227,96,48,25,8]];
 if(dH!==31138512897n||dS!==1073741823n||dU!==16106127360n||JSON.stringify(snap)!==JSON.stringify(exp))throw Error('ordered support scope');
 if(JSON.stringify(positive)!==JSON.stringify([...heavy])||JSON.stringify(negative)!==JSON.stringify([...negativeSet])||JSON.stringify(positive)!==JSON.stringify(bounds.map(x=>x.slice(0,2).join(','))))throw Error('exceptional support split');
 console.log(JSON.stringify({mode,validated:true,stop,prescribed,positive,negative,upper,fixed}));
 process.exit(0);
}else if(mode==='toplow'){
 const ranges=[[1,15],[16,23],[24,24],[25,25],[26,26],[27,27],[28,28]],j=Number(argv[1])-1,p=29n;
 byP.push(29);
 if(!ranges[j]||sign(mul(alpha,localH(p,29n)),A)>=0||sign(mul(alpha,localH(p,30n)),A)<0)throw Error('top p exponent limits');
 for(let b=BigInt(ranges[j][0]);b<=BigInt(ranges[j][1]);b++)one(p,b,31n,BigInt(capMachine));
}else if(mode==='negative'){
 
 for(const [idx,pair] of [...negativeSet].entries()){
  if(argv[1]&&Number(argv[1])!==1+Math.floor(idx/3))continue;
  const [p,q]=pair.split(',').map(BigInt),[bb,cc,R,...proof]=negativeThin(p,q);
  if(bb>125n||cc>85n||R>210000n)throw Error('negative thin machine guard');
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
 if(p===aExp||mode==='lower'&&p>23n||mode.startsWith('upper1')&&p!==31n||mode==='upper2'&&p<=31n)continue;
 byP.push(Number(p));
 if(sign(top,A)>0){
  for(let b=1n;b<100n;b++){
   const [H,,U]=loc(p,b);
   if(sign(mul(alpha,Q(H,U)),A)>=0)break;
   if(b===99n)throw Error('first exponent envelope');
   if(!group||group===1&&(p!==19n||b===1n)||group===2&&b===2n||group===3)one(p,b,qp,BigInt(capMachine));
  }
 }else for(let q=qp;sign(mul(top,mul(L(q),L(q))),A)>0;q=nextPrime(q)){
  if(heavy.has(p+','+q)||negativeSet.has(p+','+q))continue;
  if(mode==='upper1a'&&q>1100n||mode==='upper1b'&&q<=1100n)continue;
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
const got=[byP,rows,nearRows,negRows,Object.values(windowStats),Object.values(proxyStats),Object.values(maskStats),Object.values(uniformStats),Object.values(late),Object.values(jump),Object.values(positiveTail),Object.values(positiveMaskStats),Object.values(st)];
if(JSON.stringify(got)!==JSON.stringify(expected[modeKey]))throw Error('literal a29 complementary scope mismatch '+JSON.stringify(got));
console.log(JSON.stringify({mode,validated:true,oddOnly,selector:argv[1]||null,byP,rows,nearRows,negRows,windowStats,proxyStats,maskStats,uniformStats,late,jump,positiveTail,positiveMaskStats,st,elapsedMs:Date.now()-started,solutions:0}));
