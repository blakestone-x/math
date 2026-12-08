'use strict';
// a=34 exact support.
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
const aExp=34n,AA=aExp+1n,t=1n<<AA;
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
 "lower":[[3,5,7,11,13,17,19,23],[[19,1,6,9,1493,230,126],[23,1,4,21,295,53,49]],[],[],[283,108,7,168],[1074,60,0],[1401,0,14714,0],[5640,1507,5,0,2156,0,0,49652,220,21],[4251,1936,0,0,0,2119,0],[1686,20052,14838,115,64,0,0,0,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "p29 1":[[29],[[29,1,4,14,183,32,29],[29,2,4,6,473,81,71],[29,3,4,14,855,137,119],[29,4,6,6,25723,2822,600]],[],[],[3072,2253,312,507],[3502,362,0],[4432,0,49951,0],[26384,9261,14,0,8259,0,0,1387089,628,21],[27308,14022,0,1,0,10240,0],[5656,73935,50598,573,312,0,0,0,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "p31 1":[[31],[[31,1,4,93,155,25,25],[31,2,4,6,349,59,54],[31,3,4,93,445,75,75],[31,4,4,6,1051,166,119],[31,5,4,93,1165,181,181]],[],[],[506,52,10,444],[3235,262,4],[3874,0,38478,0],[9153,3236,4,0,3974,0,0,2869124,196,26],[10282,9742,0,0,0,432,0],[4758,50206,39054,472,207,1,1,1,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "p31 2":[[31],[[31,6,5,6,7473,934,622],[31,7,10,93,5997,772,772]],[],[],[1706,312,305,1089],[7626,952,1],[8297,0,66218,0],[36832,6982,1,0,9750,0,0,6691741,695,23],[152921,110726,0,4,0,9834,0],[11082,104522,67949,1662,829,1,1,1,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "upper1a":[[37],[],[],[],[0,0,0,0],[28479,22919,36],[43478,0,1348097,0],[5479802,331441,2788,4,5143327,92,0,1540655,8793,87],[0,0,0,0,0,0,0],[46420,1463380,1393861,44231,22186,19,5,5,0],[158,30235,8793,129],[0,0,0,0,0],[770595,35101,2739,338,7582,0,0,0,0,0,[63,63,63],141899796,157]],
 "upper1b":[[37],[],[],[],[0,0,0,0],[0,0,0],[0,0,0,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0],[0,0,0,0],[0,0,0,0,0],[335595,11630,0,304,3368,0,0,0,0,0,[59,59,59],62274579,183]],
 "upper2a":[[41,43],[],[],[],[0,0,0,0],[15108,8826,29],[22406,0,615763,0],[2130024,228990,1765,3,1898746,39,0,271583,20016,84],[0,0,0,0,0,0,0],[23290,654972,633622,16077,8024,14,2,2,0],[105,36697,20016,129],[0,0,0,0,0],[436728,17930,1344,323,6167,0,0,0,0,0,[54,54,54],68791775,162]],
 "upper2b":[[47,53,59,61,67,71,73,79,83,89,97,101],[],[],[],[0,0,0,0],[7033,3290,11],[10394,0,229602,0],[638672,80979,573,0,556732,8,0,109361,33798,60],[0,0,0,0,0,0,0],[10500,238515,236123,5516,2815,6,1,1,0],[55,40123,33798,95],[0,0,0,0,0],[269314,14083,612,295,5257,0,0,0,0,0,[41,41,41],34955502,159]],
 "near 1":[[],[],[[37,491,55,46,128,128,997,1079,149,6,274,264],[37,499,55,46,128,128,723,805,144,11,272,262],[37,503,55,46,128,128,434,516,141,14,268,258],[37,509,55,46,128,128,768,849,137,18,272,262]],[],[0,0,0,0],[6897,7160,8],[11087,0,445069,0],[1283140,137538,1932,0,1145152,17,0,63403,9252,80],[0,0,0,0,0,0,0],[11574,476202,460109,14269,7141,5,0,0,0],[37,14563,9252,109],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 2":[[],[],[[37,521,55,46,128,128,999,1080,127,28,275,264],[37,523,55,46,128,128,846,927,125,30,274,263],[37,541,55,46,128,128,955,1036,104,51,275,264],[37,547,55,46,128,137,1033,1114,95,60,276,265]],[],[0,0,0,0],[6814,9521,39],[10875,0,422003,0],[2145928,384045,4799,2,1760538,18,0,332374,4645,78],[0,0,0,0,0,0,0],[11489,466299,443243,19554,9786,14,1,1,0],[57,16440,4645,163],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 3":[[],[],[[37,557,55,46,256,256,1689,1843,333,78,282,271],[37,563,60,49,256,256,7629,7783,317,86,295,282],[37,569,65,52,256,256,78653,78807,298,97,315,299],[37,571,55,46,256,256,2007,2160,297,114,284,273]],[],[0,0,0,0],[8239,8028,27],[12785,0,520977,0],[4012804,1295639,18375,12,2716480,23,0,177964,5805,88],[0,0,0,0,0,0,0],[13727,577945,539287,16434,8112,13,4,4,0],[98,33108,5805,233],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 4":[[],[],[[37,577,55,46,256,256,2897,3050,276,135,287,275],[37,587,60,49,256,337,7236,7389,225,178,296,283],[37,593,60,49,512,512,4921,5218,695,220,294,282],[37,599,60,49,512,568,17541,17838,638,277,305,292]],[],[0,0,0,0],[10763,10782,18],[15595,0,650868,0],[4829461,2176555,38558,28,2652892,36,0,5967390,20472,100],[0,0,0,0,0,0,0],[16994,745819,672626,18907,9508,7,0,0,0],[128,110446,20472,295],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 5":[[],[],[[37,601,60,49,512,640,8730,9027,613,302,299,288],[37,607,60,49,512,1019,14294,14590,514,401,305,293],[37,613,60,49,1024,2434,24051,24635,1369,570,312,301],[37,617,65,52,1024,9687,54247,54831,1167,764,323,313]],[],[0,0,0,0],[25152,55488,63],[33258,0,2048622,0],[3311236,1511297,20221,18,1799957,16,0,13880324,75687,202],[0,0,0,0,0,0,0],[35923,2384270,2161838,81364,40442,37,2,2,0],[66,332652,75687,316],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 6":[[],[],[[37,619,65,52,2048,78583,71298,82242,3056,923,332,324],[41,211,55,46,128,128,520,617,155,0,262,256],[41,223,55,46,256,256,4360,4544,341,70,283,274],[41,227,55,46,256,963,9423,9607,258,153,293,285]],[],[0,0,0,0],[23636,48503,59],[32762,0,2033206,0],[1391661,519316,5887,8,872266,13,0,354089,50183,214],[0,0,0,0,0,0,0],[34213,2277952,2145035,74554,37362,35,5,5,0],[44,90775,50183,237],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 7":[[],[],[[41,229,65,52,512,110890,318350,318709,665,242,337,331],[41,233,70,55,8192,2858100,2913902,2919493,11624,4635,366,361],[43,173,50,43,128,128,1243,1345,143,20,268,261],[43,179,60,49,256,724,220109,220304,300,103,318,305]],[],[0,0,0,0],[29900,48951,40],[43102,0,2761079,0],[834377,286551,3172,4,547712,18,0,505680,20613,186],[0,0,0,0,0,0,0],[43925,2964446,2895009,80786,40345,32,2,2,0],[24,39141,20613,237],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 8":[[],[],[[43,181,60,49,512,108850,31306,109570,672,243,321,319],[47,127,50,43,128,128,1392,1503,162,1,267,261],[47,131,55,46,256,1217,21059,21271,347,64,297,290],[53,97,50,43,128,128,224,344,163,0,251,248]],[],[0,0,0,0],[22478,34019,62],[32643,0,1778557,0],[806031,235281,2142,1,570671,7,0,615058,8251,161],[0,0,0,0,0,0,0],[32959,1886868,1864613,56396,28027,36,1,1,0],[30,27007,8251,210],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "near 9":[[],[],[[53,101,70,55,4096,1610238,1624427,1627962,5532,2535,354,352],[59,83,55,46,128,7196,8894,9022,128,27,292,291],[61,79,55,46,128,2089,4310,4441,151,4,282,280],[67,71,60,49,128,20041,7730,20182,132,15,297,298]],[],[0,0,0,0],[33251,56472,116],[48943,0,2959666,0],[27118,9656,85,0,17462,0,0,240963,8148,151],[0,0,0,0,0,0,0],[49033,3117682,3111980,95880,47936,82,10,10,0],[1,7966,8148,182],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 1":[[],[],[],[["37","631","120","66","396900","3604827408209","156","160","392","621","612","44"],["37","641","113","63","36654","7584375293","146","150","371","589","581","41"],["37","643","113","62","31112","9680936705","145","149","370","586","578","41"]],[0,0,0,0],[68836,239038,365],[89760,0,7773622,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[95314,8898918,8357450,346016,172975,168,21,21,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 2":[[],[],[],[["37","647","112","62","23940","3604827408209","144","148","368","583","575","41"],["37","653","112","62","17859","7529174943","143","147","365","579","571","40"],["37","659","111","61","14294","1305449898","142","146","363","576","568","40"]],[0,0,0,0],[55490,117922,152],[74728,0,6501809,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[80276,7365212,6829625,181987,91265,88,5,5,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 3":[[],[],[],[["37","661","111","61","13412","614425594","141","145","362","575","567","40"],["37","673","110","60","9845","514322072","140","144","360","572","563","40"],["37","677","110","60","9061","915624653","140","144","359","571","562","40"]],[0,0,0,0],[50437,172368,265],[68602,0,5707562,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[74398,6753360,6202303,269212,134577,124,9,9,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 4":[[],[],[],[["37","683","110","60","8106","255831220","139","143","358","569","560","39"],["37","691","109","60","7126","682527177","139","143","357","567","559","39"],["37","701","109","59","6211","444711868","138","142","356","566","557","39"]],[0,0,0,0],[47158,134007,239],[64408,0,5406752,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[70623,6394832,5805770,207809,103568,132,12,12,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 5":[[],[],[],[["37","709","109","59","5646","1294452850","138","142","355","565","556","39"],["37","719","109","59","5082","168849690","138","141","354","564","555","39"],["41","239","104","70","9800","3604827408209","137","141","351","557","551","46"]],[0,0,0,0],[49174,125179,187],[68376,0,5756800,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[73376,6635408,6166276,200697,100142,106,5,5,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 6":[[],[],[],[["41","241","103","70","7304","473172283","136","139","348","552","547","45"],["47","137","98","76","6440","3604827408209","133","137","342","542","539","49"],["53","103","94","80","5460","3604827408209","131","135","338","536","534","52"]],[0,0,0,0],[57202,102346,183],[83181,0,7139284,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[84057,7608122,7527599,173015,86677,129,5,5,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]],
 "negative 7":[[],[],[],[["67","73","88","86","6396","136745493","131","134","336","532","532","55"]],[0,0,0,0],[20080,71141,147],[29279,0,2363162,0],[0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0],[29282,2631209,2631050,117895,58769,70,5,5,0],[0,0,0,0],[0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0]]
};
const modeKey=(argv.join(' ')||'support')+(oddOnly?' --odd-only':'');
if(modeKey!=='support'&&!Object.hasOwn(expected,modeKey))throw Error('choose replay shard');
const heavy=new Set(["37,491","37,499","37,503","37,509","37,521","37,523","37,541","37,547","37,557","37,563","37,569","37,571","37,577","37,587","37,593","37,599","37,601","37,607","37,613","37,617","37,619","41,211","41,223","41,227","41,229","41,233","43,173","43,179","43,181","47,127","47,131","53,97","53,101","59,83","61,79","67,71"]);
const negativeSet=new Set(["37,631","37,641","37,643","37,647","37,653","37,659","37,661","37,673","37,677","37,683","37,691","37,701","37,709","37,719","41,239","41,241","47,137","53,103","67,73"]);
const negRows=[];
const positiveTail={applied:0,pruned:0,maxBefore:0,maxAfter:0};
const capMachine=26000;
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
const bounds=[[37n,491n,55n,46n],[37n,499n,55n,46n],[37n,503n,55n,46n],[37n,509n,55n,46n],[37n,521n,55n,46n],[37n,523n,55n,46n],[37n,541n,55n,46n],[37n,547n,55n,46n],[37n,557n,55n,46n],[37n,563n,60n,49n],[37n,569n,65n,52n],[37n,571n,55n,46n],[37n,577n,55n,46n],[37n,587n,60n,49n],[37n,593n,60n,49n],[37n,599n,60n,49n],[37n,601n,60n,49n],[37n,607n,60n,49n],[37n,613n,60n,49n],[37n,617n,65n,52n],[37n,619n,65n,52n],[41n,211n,55n,46n],[41n,223n,55n,46n],[41n,227n,55n,46n],[41n,229n,65n,52n],[41n,233n,70n,55n],[43n,173n,50n,43n],[43n,179n,60n,49n],[43n,181n,60n,49n],[47n,127n,50n,43n],[47n,131n,55n,46n],[53n,97n,50n,43n],[53n,101n,70n,55n],[59n,83n,55n,46n],[61n,79n,55n,46n],[67n,71n,60n,49n]];
function symbolicQ(p,q){
 const delta=p-AA,B=AA*(p-1n);
 // Compare the closure bound before evaluating the integer quadratic.
 if(delta*q>=2n*(B+1n))return false;
 if(p*q*q>=t)throw Error('symbolic second-prime truncation');
 return B*(2n*q-1n)>=delta*q*q;
}
function symbolicMixed(p,q){
 const delta=p-AA,B=AA*(p-1n),M=delta*q-B;
 if(delta<2n||p>=3n*AA||AA<35n||(B+1n)*p>=delta*t||q*delta>=2n*(B+1n))throw Error('symbolic support envelope');
 if(M<=0n)return [1,0n];
 const N=B*(q-1n),Q=p*q;
 if((N+1n)*Q>=M*t)throw Error('symbolic last floor precondition');
 return [-1,N/M];
}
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
  for(let q=qp;;q=nextPrime(q)){
   const sy=symbolicQ(p,q),direct=sign(mul(top,mul(L(q),L(q))),A)>0;
   if(sy!==direct)throw Error('symbolic second support');
   if(!sy)break;
   last=q;const g=mul(top,L(q)),z=sign(g,A),[sz,sR]=symbolicMixed(p,q);
   if(z!==sz)throw Error('symbolic mixed support sign');
   if(!z)throw Error('zero limiting denominator');
   if(z<0){
    const R=(AA*g[1]-1n)/(AA*g[1]-g[0]);
    if(sR!==R)throw Error('symbolic last cap');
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
 const exp=[["103","107","109","155931463923257473","4457969894817792"],[[3,0],[5,0],[7,0],[11,0],[13,0],[17,0],[19,1],[23,1],[29,4],[31,7]],["37,491","37,499","37,503","37,509","37,521","37,523","37,541","37,547","37,557","37,563","37,569","37,571","37,577","37,587","37,593","37,599","37,601","37,607","37,613","37,617","37,619","41,211","41,223","41,227","41,229","41,233","43,173","43,179","43,181","47,127","47,131","53,97","53,101","59,83","61,79","67,71"],["37,631","37,641","37,643","37,647","37,653","37,659","37,661","37,673","37,677","37,683","37,691","37,701","37,709","37,719","41,239","41,241","47,137","53,103","67,73"],[["37","41","1259",81,77],["41","43","463",33,37],["43","47","359",25,30],["47","53","263",15,23],["53","59","199",8,19],["59","61","167",5,16],["61","67","157",3,15],["67","71","139",0,13],["71","73","131",0,12],["73","79","131",0,11],["79","83","113",0,8],["83","89","113",0,7],["89","97","113",0,6],["97","101","107",0,3],["101","103","103",0,1]],[10950,3069,3098,1593,921,692,854,402,405,214,99,50,19,7,1]];
 if(dH!==1168231104513n||dS!==34359738367n||dU!==601295421440n||JSON.stringify(snap)!==JSON.stringify(exp))throw Error('ordered support scope');
 if(JSON.stringify(positive)!==JSON.stringify([...heavy])||JSON.stringify(negative)!==JSON.stringify([...negativeSet])||JSON.stringify(positive)!==JSON.stringify(bounds.map(x=>x.slice(0,2).join(','))))throw Error('exceptional support split');
 console.log(JSON.stringify({mode,validated:true,stop,prescribed,positive,negative,upper,fixed}));
 process.exit(0);
}else if(mode==='p29'||mode==='p31'){
 const [p,cap,qr,ranges]=mode==='p29'?[29n,4n,31n,[[1,4]]]:[31n,7n,37n,[[1,5],[6,7]]];
 const j=Number(argv[1])-1;byP.push(Number(p));
 if(!ranges[j]||sign(mul(alpha,localH(p,cap)),A)>=0||sign(mul(alpha,localH(p,cap+1n)),A)<0)throw Error('prescribed p exponent limits');
 for(let b=BigInt(ranges[j][0]);b<=BigInt(ranges[j][1]);b++){
 if(b===cap){
  const w=p-1n,J=aExp-p+1n,el=p%J,B=b+1n,d=w*el+J,N=AA*B*w*w;
  const [h,s,u]=loc(p,b),H=dH*h,S=dS*s,W=2n*dU*u,Delta=W-H;
  if(Delta<=0n||b!==p/J||d*W<=N*Delta||d*W>=(N+1n)*Delta||d*S<=p*w*Delta||d*S>=(p*w+1n)*Delta)throw Error('offset-floor verification');

 }
 one(p,b,qr,BigInt(capMachine));
}
}else if(mode==='negative'){
 
 for(const [idx,pair] of [...negativeSet].entries()){
  if(argv[1]&&Number(argv[1])!==1+Math.floor(idx/3))continue;
  const [p,q]=pair.split(',').map(BigInt),[bb,cc,R,...proof]=negativeThin(p,q);
  if(bb>125n||cc>90n||R>400000n)throw Error('negative thin machine guard');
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
  if(argv[1]&&Number(argv[1])!==1+Math.floor(idx/4))continue;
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
 if(p===29n||p===31n||mode==='lower'&&p>23n||mode.startsWith('upper1')&&p!==37n||mode==='upper2a'&&(p!==41n&&p!==43n)||mode==='upper2b'&&p<47n)continue;
 byP.push(Number(p));
 if(sign(top,A)>0){
  for(let b=1n;b<100n;b++){
   const [H,,U]=loc(p,b);
   if(sign(mul(alpha,Q(H,U)),A)>=0)break;
   if(b===99n)throw Error('first exponent envelope');
   if(!group||group===1&&(p!==19n||b===1n)||group===2&&b===2n||group===3)one(p,b,qp,BigInt(capMachine));
  }
 }else for(let q=qp;symbolicQ(p,q);q=nextPrime(q)){
  if(heavy.has(p+','+q)||negativeSet.has(p+','+q))continue;
  if(mode==='upper1a'&&q>900n||mode==='upper1b'&&q<=900n)continue;
  
  if(progress)console.log('support',String(p),String(q),Date.now()-started);
  const gg=mul(top,L(q)),[sig,sR]=symbolicMixed(p,q);
  if(sign(gg,A)!==sig)throw Error('symbolic replay sign');
  if(sig===0)throw Error('mixed limiting equality');
  if(sig<0){
   for(let r=nextPrime(q);r<=sR;r=nextPrime(r)){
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
if(JSON.stringify(got)!==JSON.stringify(expected[modeKey]))throw Error('literal a34 exact scope mismatch '+JSON.stringify(got));
console.log(JSON.stringify({mode,validated:true,oddOnly,selector:argv[1]||null,byP,rows,nearRows,negRows,windowStats,proxyStats,maskStats,uniformStats,late,jump,positiveTail,positiveMaskStats,st,elapsedMs:Date.now()-started,solutions:0}));
