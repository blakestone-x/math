'use strict';
// Residual a=3, (p,q)=(5,23) exact certificate for A245212.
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

 const min=[...floors.values()].reduce((x,y)=>x<y?x:y),B0=min+1n;
 const Ku=J.map(p=>dv(C,Q(p-1n))),gaps=Ku.map(x=>dv(x,gap));
 if(B0>=3n&&gaps.every(x=>x[1]!==1n||x[0]<B0)){
  function lcm(x,y){return x/gcd(x,y)*y;}
  const L0=Ku.reduce((x,y)=>lcm(x,y[1]),gap[1]);
  const p0=J[0],r0=J[2],M=p0**min;
  if(Ku.every(x=>M*p0*x[1]>=2n*L0*x[0])){
   const il=x=>BigInt(x.toString(2).length);
   const K=64n*AA*L0,K2=il(8n*AA*t*r0)+2n+K+(1n+K)*il(r0);
   if(M>16n*t*AA*r0**6n*K*K2*B0**3n){
     s.analyticFixed=(s.analyticFixed||0)+1;
     return;
   }
  }
 }
 function caps(K){return J.map(p=>(K+p-1n)/p);}
 function above(K){
  const Es=caps(K);let HP=H,UP=U;
  for(let i=0;i<J.length;i++){const [h,,u]=loc(J[i],Es[i]);HP*=h;UP*=u;}
  return HP>2n*UP;
 }
 let top=1n,bot=1n;while(!above(top))top*=2n;
 while(bot<top){const mid=(bot+top)/2n;if(above(mid))top=mid;else bot=mid+1n;}
 const Es=caps(top);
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
 if(J[0]<3n||J[1]<=J[0]||J[1]>1600000n)throw Error('pair prime machine envelope');
 const [q,r]=J, U0=H+S;

 if(box(H,S,U,J,1n))return;
 const il=x=>BigInt(x.toString(2).length);
 const K=3n+il(2n*U0*(q+r+1n))+il(r);
 const adequate=k=>q**k>U0*r*r*((K+1n)*(k+1n)+2n*r+1n);
 let top=1n,bot=1n;
 while(!adequate(top))top*=2n;
 while(bot<top){const mid=(bot+top)/2n;if(adequate(mid))top=mid;else bot=mid+1n;}
 let k=top;
 function val2(x){let z=0n;while(!(x&1n)){z++;x>>=1n;}return z;}
 const l=val2(q-1n)+val2(r-1n), h=val2(H);
 if((h>=val2(S)+l||h>=1n+val2(U)+2n*l)&&!(H>S*(q-1n)&&U%r!==0n)){
   const kk=1n+S*(r-1n)/H;if(kk>k)k=kk;
 }
 for(let E=2n;E<k;E*=2n)if(box(H,S,U,J,E)){k=E;break;}
 if(k>20000n)throw Error('unexpected pair cutoff '+[String(q),String(r),String(k),String(H),String(S)].join(','));
 s.maxE=Math.max(s.maxE,Number(k));

 for(const [p,v] of [[q,r],[r,q]]){
  const lowerB=floors.get(p)||1n,nu=floors.get(v)||1n;
  if(k<=lowerB)continue;
  const lim=Number(k),lower=Number(lowerB);
  let mod=v;
  for(let j=1n;j<nu&&mod*v<=1000000n;j++)mod*=v;
  if(mod<3n||mod>1600000n)throw Error('modular machine envelope');
  const V=Number(mod),P=Number(p%mod),L=Number(H%mod),M=Number((v-1n)*S%mod);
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
  if(V<10000)for(let i=0;i<2;i++){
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
   if(V<10000){const s0=signs(a);if(s0[0]*s0[1]>0)continue;}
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
const aExp=3n,AA=aExp+1n,t=1n<<AA;
const dH=aExp*t+1n,dS=t-1n,dU=AA*(t/2n),alpha=Q(dH,t),beta=Q(dS,t),A=Q(AA);
const L=p=>Q(p,p-1n);
let maxRR=0n,maxDD=0n;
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

const term=new Map();
function terminal(u,e,v,f){
 if(u>v)[u,e,v,f]=[v,f,u,e];
 const key=[u,e,v,f].join(',');
 if(term.has(key))return;
 const [H1,S1,U1]=loc(u,e),[H2,S2,U2]=loc(v,f);
 const H=dH*H1*H2,S=dS*S1*S2,U=dU*U1*U2,delta=2n*U-H;
 term.set(key,[H,S,U,v]);
 if(delta<=0n)return;
 const rm=1n+2n*H/delta,dm=4n*S/delta;
 if(rm>maxRR)maxRR=rm;
 if(dm>maxDD)maxDD=dm;
}


const partialPrimes=[],prSieve=new Uint8Array(1600001);
if(!Number.isSafeInteger(1600000*500000)||!Number.isSafeInteger(1600000*20001))
 throw Error('partial sieve machine envelope');
for(let p=3;p<=1600000;p+=2)if(!prSieve[p]){
 partialPrimes.push([p,BigInt(p)]);for(let j=p*p;j<=1600000;j+=2*p)prSieve[j]=1;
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
 if(dplus>2000n||lim>100000n)throw Error('late cap');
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
let qrows=[],mixedCounts={partialRCap:0,maxf:0,p3Pairs:0,p5Fixed:0};
function mixed(u,e,v,q){
 const [H,S,U]=loc(u,e),base=mul(alpha,Q(H,U)),gamma=mul(base,L(v));
 if(sign(gamma,A)===0)throw Error('mixed gamma zero');
 if(sign(gamma,A)>0){
  const cap=floor(dv(mul(L(v),gamma),mul(Q(v),sub(gamma,A))));
  if(cap>100000n)throw Error('unexpected f '+[u,e,v,cap]);
  mixedCounts.maxf=Math.max(mixedCounts.maxf,Number(cap)-1);
  for(let f=1n;f<cap;f++)terminal(u,e,v,f);
 }else{
  const delta=sub(A,gamma),B=mul(beta,Q(S,U));
  const R=1n+floor(dv(mul(two,gamma),delta));
  const F=floor(dv(mul(Q(4n),B),delta));
  if(R>500000n||F>100000n)throw Error('unexpected mixed cap '+[String(u),String(e),String(v),String(R),String(F)]);
  mixedCounts.partialRCap=Math.max(mixedCounts.partialRCap,Number(R));
  mixedCounts.maxf=Math.max(mixedCounts.maxf,Number(F)-1);
  compressedLate(v,dH*H,dS*S,dU*U,R,gamma,delta,B);
  for(const [,r] of partialPrimes){
   if(r>R)break;
   if(r<=q)continue;
   st.partialSupports++;
   visit(dH*H,dS*S,dU*U,[v,r],st);
  }
 }
}


const p=5n,q=23n,lp=L(p),lq=L(q),threshold=1n<<224n;
function minPower(v){let e=1n,x=v;while(x<threshold){x*=v;e++;}return e;}
const pmin=minPower(p),qmin=minPower(q);
const boundsHeavy=new Map([[p,pmin],[q,qmin]]);
let E=1n;while(sign(mul(alpha,mul(localH(p,E),localH(q,E))),A)<=0)E*=2n;
if(E>1024n)throw Error('heavy first cutoff');
const hardStats={E:Number(E),pmin:Number(pmin),qmin:Number(qmin),smallSupports:0,heavySupports:0,
 heavyPairs:0,heavyPatterns:0,heavyModP:0,heavyModQ:0,heavyModR:0,heavyExact:0,maxF:0,maxR:0};
function residueGrid(p,v,n){
 const H=[],S=[];let x=1,h=1,s=1;const P=Number(p%v),V=Number(v);
 H.push(h);S.push(s);for(let e=1;e<=n;e++){
  x=x*P%V;h=(h+(e+1)*x)%V;s=(s+x)%V;H.push(h);S.push(s);
 }
 return [H,S];
}
const [Hpmodq,Spmodq]=residueGrid(p,q,100000),[Hqmodp,Sqmodp]=residueGrid(q,p,100000);
const pp=Number(p),qq=Number(q),aa=Number(dH),bb=Number(dS),uu=Number(2n*dU);
const ww=pp-1,zz=qq-1,Q00=bb*pp*qq*ww*zz;
function tableLastMod(v,maxd){
 const V=Number(v),out=[];
 for(let z=0;z<V;z++){
  const hs=[1],ss=[1];let x=1,H=1,S=1;
  for(let d=1;d<=maxd;d++){x=x*z%V;H=(H+(d+1)*x)%V;S=(S+x)%V;hs.push(H);ss.push(S);}
  out.push([hs,ss]);
 }
 return out;
}
const modPtable=tableLastMod(p,9),modQtable=tableLastMod(q,9);
function heavyCheck(b,c){
 const B=b+1,C=c+1;
 if(B*C>=2**27)throw Error('heavy BC envelope');
 const P0=aa*pp*qq*(ww*B-1)*(zz*C-1),M0=uu*B*C*ww*ww*zz*zz;
 if(![P0,M0,Q00].every(Number.isSafeInteger))throw Error('heavy product envelope');
 hardStats.heavyPatterns++;
 for(let d=1;d<=9;d++){
  const g=(d+1)*(M0-P0)-Q00,N=d*P0+Q00;
  if(g<=0)continue;
  if(![g,N,g+N].every(Number.isSafeInteger))throw Error('heavy integer envelope');
  let j=Math.floor(N/g);
  while(j*g>N)--j;
  while((j+1)*g<=N)++j;
  const rem=N-j*g;
  for(const r0 of rem?[j+1]:[j,j+1]){
   if(r0<=1000||r0%2===0)continue;
   const zp=r0%pp,zq=r0%qq;
   if(!zp||!zq)continue;
   const [hp,sp]=modPtable[zp],[hq,sq]=modQtable[zq];
   if((aa*Hqmodp[c]*hp[d]+bb*Sqmodp[c]*sp[d])%pp)continue;
   hardStats.heavyModP++;
   if((aa*Hpmodq[b]*hq[d]+bb*Spmodq[b]*sq[d])%qq)continue;
   hardStats.heavyModQ++;
   const r=BigInt(r0),X=modpow(p,BigInt(b),r),Y=modpow(q,BigInt(c),r);
   const Xh=p*(BigInt(ww*B-1))*X+1n,Yh=q*(BigInt(zz*C-1))*Y+1n;
   const Xs=p*X-1n,Ys=q*Y-1n;
   if((dH*Xh*Yh+dS*BigInt(ww*zz)*Xs*Ys)%r)continue;
   hardStats.heavyModR++;
   const [HP,SP,UP]=loc(p,BigInt(b)),[HQ,SQ,UQ]=loc(q,BigInt(c));
   const H=dH*HP*HQ,S=dS*SP*SQ,U=dU*UP*UQ,D=BigInt(d),gap=(D+1n)*(2n*U-H)-S;
   hardStats.heavyExact++;
   if(gap<=0n)continue;
   const rr=(D*H+S+gap-1n)/gap;
   if(rr!==r)continue;
   const [HR,SR,UR]=loc(r,D);
   if(H*HR+S*SR===2n*U*UR)throw Error('heavy three-prime solution');
  }
 }
}
for(const [rn,r] of partialPrimes){
 if(r>1000n)break;
 if(r<=q)continue;
 hardStats.smallSupports++;
 visit(dH,dS,dU,[p,q,r],st);
}
for(const [u,v] of [[p,q],[q,p]])for(let e=1n;e<E;e++){
 const [H,S,U]=loc(u,e),base=mul(alpha,Q(H,U)),gamma=mul(base,L(v)),B=mul(beta,Q(S,U));
 const small=e<boundsHeavy.get(u);
 if(sign(gamma,A)===0)throw Error('mixed gamma zero');
 if(sign(gamma,A)>0){
   if(small)throw Error('small gamma unexpectedly high');
   const cap=floor(dv(mul(L(v),gamma),mul(Q(v),sub(gamma,A))));
   if(cap>96256n)throw Error('heavy second cutoff');
   hardStats.maxF=Math.max(hardStats.maxF,Number(cap)-1);
   hardStats.heavyPairs++;
   for(let f=boundsHeavy.get(v);f<cap;f++){
    if(u===p)heavyCheck(Number(e),Number(f));else heavyCheck(Number(f),Number(e));
   }
 }else{
   const delta=sub(A,gamma);
   const slopeLow=sign(mul(B,Q(v)),mul(two,gamma))<=0;
   const R=1n+floor(dv(slopeLow?gamma:mul(two,gamma),delta));
   hardStats.maxR=Math.max(hardStats.maxR,Number(R));
   if(R>1600000n)throw Error('partial siege envelope');
   if(!slopeLow)compressedLate(v,dH*H,dS*S,dU*U,R,gamma,delta,B);
   for(const [,r] of partialPrimes){
    if(r>R)break;
    if(r<=1000n)continue;
    hardStats.heavySupports++;
    visit(dH*H,dS*S,dU*U,[v,r],st,small?new Map():boundsHeavy);
   }
 }
}
console.log(JSON.stringify({hardStats,late,aExp:Number(aExp),st}));


const assertSame=(a,b)=>{if(JSON.stringify(a)!==JSON.stringify(b))throw Error('scope or counter mismatch');};
assertSame(Object.values(hardStats),[1024,97,50,159,611681,1494,1052903,1327783,56938,68,68,96255,1509376]);
assertSame(Object.values(late),[0,0,0,0,0,0,0]);
assertSame([st.nodes,st.rays,st.checked,st.maxE,st.pairRayScreens],[716464,77802,77,378,222169985]);
// Exact tests of both compressed modular screens against direct geometric rows.
for(const v of [5n,7n,17n,257n])for(const r of [3n,11n,73n,263n,619n]){
 if(r<=v)continue;
 for(let j=1n;j<=20n;j++){
  const [Hr,Sr]=loc(r,j),[Hv,Sv]=loc(v,j);
  for(const [H,S] of [[1n,1n],[17n,7n],[9647n,1309n],[275n,13n]])
   if(candidateV(r,j,v,H,S)!==((H*Hr+S*Sr)%v===0n)||
      candidateR(r,j,v,H,S)!==((H*Hv+S*Sv)%r===0n))
    throw Error('compressed modular controls');
 }
}
console.log(JSON.stringify({elapsedMs:Date.now()-started,solutions:0}));
