'use strict';
// Exact replay for v2(n)=1 and exactly three odd primes in A245212.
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
 if(J[0]<3n||J[1]<=J[0]||J[1]>10000n)throw Error('pair prime machine envelope');
 const [q,r]=J, U0=H+S;

 if(box(H,S,U,J,1n))return;
 const il=x=>BigInt(x.toString(2).length);
 const K=3n+il(2n*U0*(q+r+1n))+il(r);
 const adequate=k=>q**k>U0*r*r*((K+1n)*(k+1n)+2n*r+1n);
 let top=1n,bot=1n;
 while(!adequate(top))top*=2n;
 while(bot<top){const mid=(bot+top)/2n;if(adequate(mid))top=mid;else bot=mid+1n;}
 let k=top;
 if((H&1n)===0n){const kk=1n+S*(r-1n)/H;if(kk>k)k=kk;}
 for(let E=2n;E<k;E*=2n)if(box(H,S,U,J,E)){k=E;break;}
 if(k>20000n)throw Error('unexpected pair cutoff '+[String(q),String(r),String(k),String(H),String(S)].join(','));
 s.maxE=Math.max(s.maxE,Number(k));

 for(const [p,v] of [[q,r],[r,q]]){
  const lowerB=floors.get(p)||1n,nu=floors.get(v)||1n;
  if(k<=lowerB)continue;
  const lim=Number(k),lower=Number(lowerB);
  let mod=v;
  for(let j=1n;j<nu&&mod*v<=1000000n;j++)mod*=v;
  if(mod<3n||mod>1000000n)throw Error('modular machine envelope');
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
  for(let i=0;i<2;i++){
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
   const a=ordered[i],b=ordered[i+1],s0=signs(a);
   if(s0[0]*s0[1]>0)continue;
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
const alpha=Q(5n,4n),beta=Q(3n,4n);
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
 const H=5n*H1*H2,S=3n*S1*S2,U=4n*U1*U2,delta=2n*U-H;
 term.set(key,[H,S,U,v]);
 if(delta<=0n)return;
 const rm=1n+2n*H/delta,dm=4n*S/delta;
 if(rm>maxRR)maxRR=rm;
 if(dm>maxDD)maxDD=dm;
}
for(let p=3n;sign(mul(alpha,mul(L(p),mul(L(p),L(p)))),two)>0;p+=2n){
 if(!vp(p))continue;
 for(let q=p+2n;sign(mul(alpha,mul(L(p),mul(L(q),L(q)))),two)>0;q+=2n){
  if(!vp(q))continue;
  const gg=mul(alpha,mul(L(p),L(q)));
  if(sign(gg,two)<0){
   let rs=[];for(let r=q+2n;sign(mul(gg,L(r)),two)>0;r+=2n){if(vp(r))rs.push(r);}
   for(const r of rs){
    st.fullSupports++;
    if(progress) console.log('begin support',String(p),String(q),String(r));
    visit(5n,3n,4n,[p,q,r],st);
    if(progress) console.log('completed',String(r),Date.now()-started);
   }continue;
  }
  let E=1n;
  while(sign(mul(alpha,mul(localH(p,E),localH(q,E))),two)<=0)E*=2n;
  const pairSt=[Number(p),Number(q),Number(E),0,0];
  for(const [u,v] of [[p,q],[q,p]])for(let e=1n;e<E;e++){
    const [H,S,U]=loc(u,e),base=mul(alpha,Q(H,U)),gamma=mul(base,L(v));
    if(sign(gamma,two)===0)throw Error('mixed gamma zero');
    if(sign(gamma,two)>0){
     let cap=1n;while(sign(mul(base,localH(v,cap)),two)<=0)cap*=2n;
     if(cap>BigInt(pairSt[3]))pairSt[3]=Number(cap);
     for(let f=1n;f<cap;f++)terminal(u,e,v,f);
    }else{
     const delta=sub(two,gamma),B=mul(beta,Q(S,U));
     const R=1n+floor(dv(mul(two,gamma),delta));
     const F=floor(dv(mul(Q(4n),B),delta));
     if(R>BigInt(pairSt[4]))pairSt[4]=Number(R);
     if(F>100000n)throw Error('huge f');
     for(let f=1n;f<F;f++)terminal(u,e,v,f);
     if(R>10000n)throw Error('unexpected r bound');
     for(let r=q+2n;r<=R;r+=2n)if(vp(r)){
      st.partialSupports++;
      visit(5n*H,3n*S,4n*U,[v,r],st);
     }
    }
  }
  console.log('pair',pairSt);
 }
}

if(maxRR<0n||maxRR>40000000n||maxDD<0n||maxDD>1000000n)
 throw Error('sieve and exponent machine envelope');
console.log(JSON.stringify({interim:st,terms:term.size,maxRR:Number(maxRR),maxDD:Number(maxDD)}));
const max=Number(maxRR),comp=new Uint8Array(max+1),ps=[];
if(!Number.isSafeInteger(max*max)||!Number.isSafeInteger(2*max+1))throw Error('sieve arithmetic');
for(let p=3;p<=max;p+=2)if(!comp[p]){
 ps.push([p,BigInt(p)]);
 if(p*p<=max)for(let j=p*p;j<=max;j+=2*p)comp[j]=1;
}
for(const [H,S,U,q] of term.values()){
 const delta=2n*U-H;if(delta<=0n)continue;
 const bound=1n+2n*H/delta;
 if(q<3n||q>10000n||bound<1n||bound>maxRR)throw Error('bound machine envelope');
 const QN=Number(q),W=H+S,rm=Number(bound),dm=4n*S/delta;
 for(const [num,r] of ps){
  if(num>rm)break;
  if(num<=QN)continue;
  st.smallPrimeCandidates++;
  if(W%r)continue;
  st.terminalRays++;
  checkRay(H,S,U,r);
 }
 for(let d=1n;d<dm;d++){
  const g=(d+1n)*delta-S;
  if(g<=0n)continue;
  const r=(d*H+S+g-1n)/g;
  if(r<=q||!(r&1n)||r<=BigInt(rm))continue;
  st.largeRecovered++;
  if(W%r)continue;
  st.terminalRays++;
  checkRay(H,S,U,r);
 }
}
const actual=[st.nodes,st.rays,st.checked,st.maxE,st.fullSupports,st.partialSupports,
 st.smallPrimeCandidates,st.largeRecovered,st.terminalRays,st.terminalChecks,st.pairRayScreens,
 term.size,Number(maxRR),Number(maxDD)];
if(!actual.every(Number.isSafeInteger)||JSON.stringify(actual)!==
   JSON.stringify([60311,9609,7,15178,71,3920,4864759,1647,3499,3563,48131709,7729,35684351,3744]))
 throw Error('coverage counters');
console.log(JSON.stringify({final:st,terms:term.size,maxRR:Number(maxRR),maxDD:Number(maxDD),elapsedMs:Date.now()-started,solutions:0}));
