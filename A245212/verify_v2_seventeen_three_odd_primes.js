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
const aExp=17n,AA=aExp+1n,t=1n<<AA;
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
  if(!slopeLow){if(mode==='lower')lateSmall(v,H0,S0,U0,R,gamma,delta,B);else compressedLate(v,H0,S0,U0,R,gamma,delta,B);}
 }
 const max=e+1n>AA?e+1n:AA;
 for(let r=q+2n;r<=max;r+=2n)if(vp(r)&&U0%r===0n){
  uniformStats.exceptions++;
  visit(H0,S0,U0,[v,r],st);
 }
}
function nextPrime(p){let q=p+2n;while(!vp(q))q+=2n;return q;}





const heavy=new Set(['19,283','19,293','19,307','19,311','19,313','19,317','23,79','31,41']);
const argv=process.argv.slice(2).filter(x=>x!=='--progress'),mode=argv[0]||'core',byP=[],rows17=[],nearRows=[];
if(!['core','near','lower'].includes(mode)||mode==='core'&&argv.length>1||mode==='near'&&argv.length>2||argv.length>3)throw Error('mode: core, near [p,q], or lower lo hi');
const heavyGapTable=[
 [19n,283n,19n,123n,17173571n,327338164224n,4332991n,329999450112n],
 [19n,283n,283n,7n,303927731n,291854352384n,33008407n,333547831296n],
 [19n,293n,19n,169n,7934809n,465706156032n,8329253n,468461813760n],
 [19n,293n,293n,10n,118169007n,447028920320n,145670221n,491731812352n],
 [19n,307n,19n,323n,296873n,49092231168n,193175n,55037657088n],
 [19n,307n,307n,19n,296873n,49092231168n,146076967n,981844623360n],
 [19n,311n,19n,428n,3709813n,1252125573120n,3117749n,1255051100160n],
 [19n,311n,311n,24n,103847389n,1209217843200n,13738401n,1259601920000n],
 [19n,313n,19n,509n,3179909n,1498700316672n,2599153n,1501644718080n],
 [19n,313n,313n,29n,39780635n,1480052441088n,60389773n,1531088732160n],
 [19n,317n,19n,809n,3566545n,2412559466496n,115517n,2415541616640n],
 [19n,317n,317n,46n,8885079n,2408251916288n,55755565n,2460605218816n],
 [23n,79n,23n,1394n,56715n,353735016448n,399473n,1533951344640n],
 [23n,79n,79n,393n,656371n,1532151988224n,1631291n,1536050593792n],
 [31n,41n,31n,102n,5014771n,106954752000n,1106159n,108003328000n],
 [31n,41n,41n,77n,2802453n,322961408000n,7227089n,109051904000n]
];
const same=(x,y)=>{if(JSON.stringify(x)!==JSON.stringify(y))throw Error('scope/counter mismatch '+JSON.stringify(x));};
for(const [p,q,u,B,a,b,c,d] of heavyGapTable){
 const P=mul(alpha,mul(L(p),L(q))),w=p-1n,z=q-1n,g=x=>mul(P,sub(Q(1n),Q(1n,(u-1n)*x)));
 if(sign(mul(P,sub(sub(Q(1n),Q(1n,4200n*w)),Q(1n,1200n*z))),A)<=0||
    sign(sub(A,g(B)),Q(a,b))!==0||sign(sub(g(B+1n),A),Q(c,d))!==0||
    sign(Q(a,b),add(Q(1n,1n<<23n),Q(1n,1n<<40n)))<=0||
    sign(Q(c,d),Q(1n,1n<<25n))<=0)throw Error('heavy crossing check');
 if(dH*(86n*z-1n)<=dS*w*z||dH*(111n*w-1n)<=dS*w*z)throw Error('retained correction sign');
}
{
 const [H,S,U]=loc(17n,17n),H0=dH*H,S0=dS*S,la=mul(alpha,Q(H,U)),nu=mul(beta,Q(S,U));
 const gamma=q=>mul(la,L(q)),dl=sub(A,gamma(84521n)),dr=sub(A,gamma(338065n));
 if(!(H0&1n)||H0>=1n<<96n||S0>=1n<<88n||sign(gamma(84517n),A)<=0||
    sign(gamma(84518n),A)>=0||[84518n,84519n,84520n].some(vp)||!vp(84521n))throw Error('late endpoint/cofactor control');
 if(sign(dv(mul(two,gamma(338065n)),dr),Q(1n<<17n))<=0||
    sign(dv(mul(nu,Q(338065n)),la),Q(1n<<11n))>=0||
    sign(dv(mul(Q(2n),mul(nu,mul(L(84521n),Q((1n<<17n)+1n,1n<<17n)))),dl),Q(1n<<24n))>=0||
    S0*84520n<=10n*H0)throw Error('late uniform inequalities');
}
function row(p,b,lo,hi){
 const [H,S,U]=loc(p,b),la=mul(alpha,Q(H,U)),nu=mul(beta,Q(S,U)),delta=sub(A,la);
 const f0=floor(dv(nu,delta))+1n,D=f0<4n?4n:f0,mt=add(la,dv(nu,Q(D)));
 let q=lo,m=0;if(!(q&1n))q++;
 for(;q<=hi&&sign(mul(mt,mul(L(q),L(q))),A)>0;q+=2n){
  if(vp(q)){m++;mixed(p,b,q,q);if(progress&&m%2000===1)console.log('row',String(p),String(b),String(q),Date.now()-started);}
 }
 if(mode==='core'&&q>hi&&sign(mul(mt,mul(L(q),L(q))),A)>0)throw Error('fixed prefix q cap machine envelope');
 rows17.push([Number(p),Number(b),Number(D),Number(q-2n),m]);
}
const ls={supports:0,largeTailExcluded:0,zeroTests:0,smallCols:0,interval:0,odd:0,revival:0,terminal:0};
function lateSmall(q,H0,S0,U0,R,gamma,delta,nu){
 const w=q-1n,R0=R>q?R:q;
 const Dmax=floor(dv(mul(nu,Q(q)),gamma)),Fmax=floor(dv(mul(Q(2n),mul(nu,mul(L(q),Q(R+1n,R)))),delta));
 if(q<84521n||q>338065n||R<=(1n<<17n)||Dmax>=(1n<<11n)||Fmax>=(1n<<24n)||S0*w<=10n*H0)throw Error('late analytic envelope');
 ls.supports++;
 const E1=w*(2n*U0*w-H0*q),Q0=S0*q*w;
 if(E1<=0n)throw Error('late lower sign');
 for(let D=2n;D<=3n;D++){
  const rem=Q0-D*H0*q;
  ls.zeroTests++;
  if(rem>=101n*D*E1&&rem%(D*E1)===0n)throw Error('zero g0 with small d');
 }
 ls.largeTailExcluded++;
 let X=1n;
 for(let c=1n;c<=99n;c++){
  const C=c+1n;if(2n*C>Fmax)break;
  ls.smallCols++;X*=q;
  const Sq=(q*X-1n)/w,Uq=C*X,Hq=(q*Uq-Sq)/w;
  const H=H0*Hq,S=S0*Sq,U=U0*Uq,E=2n*U-H;
  if(E<=0n||R0*E<=H)throw Error('last explicit slope');
  let lo=S/E+1n;if(lo<2n)lo=2n;
  const rhs=(R0+1n)*S-H-1n;
  if(rhs<0n)continue;
  let hi=rhs/(R0*E-H),cap=Fmax/C;
  if(hi>Dmax)hi=Dmax;if(hi>cap)hi=cap;
  for(let D=lo;D<=hi;D++){
   ls.interval++;
   if(ls.interval>10000000)throw Error('late short-interval workload guard');
   const d=D-1n,g=D*E-S,N=d*H+S,r=(N+g-1n)/g;
   if(r<=R0||g<=0n)throw Error('late exact interval');
   if(!(r&1n))continue;
   ls.odd++;
   if((H+S)%r)continue;
   ls.revival++;
   if(!candidateV(r,d,q,H0,S0))continue;
   ls.terminal++;
   const [Hr,Sr,Ur]=loc(r,d);
   if(H*Hr+S*Sr===2n*U*Ur)throw Error('late small-column equality '+[q,c,r,d]);
  }
 }
}
const expectedLower={"19,84520":[84519,8232,[11725619,0,0,0,237692,0,0,0,10533,0],[0,0,0,0,0,0,0,0]],"84521,115000":[114999,2632,[629187,0,0,0,537871,0,0,3592394201,29,19],[2632,2632,5264,260568,7986332,3994955,8,0]],"115001,145000":[144999,2551,[522990,0,0,0,474348,0,0,637675,18,16],[2551,2551,5102,252549,5031072,2514737,13,0]],"145001,220000":[219999,6196,[1108784,0,0,0,1040928,0,0,405205,16,15],[6196,6196,12392,613404,9630393,4814850,32,0]],"220001,285000":[284999,5225,[475376,0,0,0,453768,0,0,274471,15,15],[5225,5225,10450,517275,6607682,3302492,26,0]],"285001,338065":[338065,4197,[0,0,0,0,0,0,0,240288,0,0],[4197,4197,8394,415503,3289410,1644021,13,0]]};
let selector='';
if(mode==='core'){
 for(let p=3n;;p=nextPrime(p)){
  const qp=nextPrime(p),rp=nextPrime(qp),top=mul(alpha,L(p));
  if(sign(mul(top,mul(L(qp),L(rp))),A)<=0)break;
  byP.push(Number(p));
  if(sign(top,A)>0){
   for(let b=1n;b<100n;b++){
    const [H,,U]=loc(p,b);
    if(sign(mul(alpha,Q(H,U)),A)>=0||p===17n&&b===17n)break;
    if(b===99n)throw Error('first exponent envelope');
    row(p,b,qp,200000n);
   }
  }else for(let q=qp;sign(mul(top,mul(L(q),L(q))),A)>0;q=nextPrime(q)){
   if(heavy.has(p+','+q))continue;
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
 const selected=argv[1];
 if(selected&&!heavy.has(selected))throw Error('invalid heavy shard: use p,q');
 for(const s of heavy){
  if(selected&&s!==selected)continue;
  const [p,q]=s.split(',').map(BigInt);
  for(let b=1n;b<110n;b++)mixed(p,b,q,q);
  for(let c=1n;c<85n;c++)mixed(q,c,p,q);
  nearRows.push([Number(p),Number(q),109,84]);
  if(progress)console.log('near',s,Date.now()-started);
 }
}else{
 const lo=BigInt(argv[1]||19),hi=BigInt(argv[2]||84520);
 selector=[lo,hi].join(',');
 if(!Object.hasOwn(expectedLower,selector))throw Error('allowed lower slices: 19 84520; 84521 115000; 115001 145000; 145001 220000; 220001 285000; 285001 338065');
 row(17n,17n,lo,hi);
}
console.log(JSON.stringify({mode,byP,rows17,nearRows,uniformStats,late,ls,st,elapsedMs:Date.now()-started,solutions:0}));

if(mode==='core'){
 same(byP,[3,5,7,11,13,17,19,23,29,31,37,41,43,47]);
 same(rows17,[[11,1,4,395,72],[13,1,4,169,33],[13,2,4,8117,1015],[17,1,4,97,18],[17,2,4,159,30],[17,3,4,233,44],[17,4,4,325,59],[17,5,4,441,78],[17,6,4,591,100],[17,7,4,791,131],[17,8,4,1075,173],[17,9,4,1509,232],[17,10,4,2251,328],[17,11,4,3813,522],[17,12,4,9223,1136],[17,13,5,12187,1450],[17,14,6,37859,3996],[17,15,9,53399,5437],[17,16,17,159463,14628]]);
 same(Object.values(uniformStats),[28178710,4818828,173864,187,23221268,2353,8,5886931,10456,138]);
 same(Object.values(late),[1526209,295711,0,3,0,1151886,0]);
 same([st.nodes,st.rays,st.checked,st.maxE,st.fullSupports,st.pairRayScreens,st.analyticFixed],[883702,42934,4659,494,10128,160755343,234]);
}else if(mode==='lower'){
 const [last,n,uni,aff]=expectedLower[selector];
 same(rows17,[[17,17,278,last,n]]);
 same(Object.values(uniformStats),uni);
 same(Object.values(ls),aff);
 same(Object.values(late),[0,0,0,0,0,0,0]);
 same(st.nodes,0);
}else{
 const selected=argv[1];const pairs=selected?[selected]:[...heavy];
 same(nearRows,pairs.map(x=>[...x.split(',').map(Number),109,84]));
 same(Object.values(late),[0,0,0,0,0,0,0]);
 if(!selected){
  same(Object.values(uniformStats),[105816448,77186522,2851076,1462,28555059,2691,37,4878801,91683,259]);
  same([st.nodes,st.rays,st.checked,st.maxE,st.fullSupports,st.pairRayScreens],[38,1,0,4,0,115]);
 }else if(selected==='23,79'){
  same(Object.values(uniformStats),[3692039,1061605,18784,102,2630536,270,8,8457,506,259]);
 }else if(selected==='31,41'){
  same(Object.values(uniformStats),[13548972,10582001,142308,88,2958786,217,29,2074363,43936,212]);
 }
}
console.log(JSON.stringify({validated:mode,selector:selector||argv[1]||'',solutions:0,elapsedMs:Date.now()-started}));
