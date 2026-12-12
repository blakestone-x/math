'use strict';
// A245212 v2=36 (59,97) one authorized-scope terminal verifier, staged (not executed).
// No r candidate recuperation, congruence or terminal exponent equality.
const args=process.argv.slice(2);
if(args.length!==1||args[0]!=='59,1')throw Error('only the staged prefix literal 59,1 is permitted');
const fs=require('node:fs');
const A=37n,t=1n<<A,G=36n*t+1n,J=t-1n,p=59n,q=97n,rMin=101n;
const start=Date.now(),crypto=require('node:crypto');
const ck=(ok,m)=>{if(!ok)throw Error(m);};
const guard=()=>{ck(Date.now()-start<44000,'wall');ck(process.resourceUsage().maxRSS<=150*1024,'RSS');};
const max=(a,b)=>a>b?a:b,min=(a,b)=>a<b?a:b;
const ceil=(a,b)=>(a+b-1n)/b;
function floorSigned(a,b){ck(b>0n,'signed division denominator');return a>=0n?a/b:-ceil(-a,b);}
const bits=x=>{ck(x>0n,'bit length');const h=x.toString(16),lead=parseInt(h[0],16);return BigInt(4*(h.length-1)+32-Math.clz32(lead));};
function n(x){const h=Number(x);ck(Number.isSafeInteger(h)&&BigInt(h)===x,'exact arithmetic counters');return h;}
let powMax=0n,prodMax=0n,bitPassMax=0n;
function pow(v,e){ck(0n<=e&&e<20000n,'strict materialized exponent cap');powMax=max(powMax,e);return v**e;}
function loc(v,e){
 ck(e>=1n&&e+1n<20000n,'local range');
 const X=pow(v,e),U=(e+1n)*X,S=(v*X-1n)/(v-1n);
 powMax=max(powMax,e+1n);
 return [(v*U-S)/(v-1n),S,U];
}
function log(v,x,strict=false){
 let a=1n,k=0n;while(a<x||(strict&&a===x)){
  ck(k+1n<20000n,'log cutoff materialization');a*=v;k++;
 }
 powMax=max(powMax,k);return k;
}
function nu(x){ck(x>0n,'valuation input');let k=0n;while((x&1n)===0n){x>>=1n;k++;}return k;}
function product(H,S,W){
 ck(W>H,'positive prefix gap');
 const l=max(4n,S/(W-H)+1n),h0=nu(H),s0=nu(S),w0=nu(W);
 function allowed(C,D){
  const a=nu(C),b=nu(D),h=h0+a+b+nu(C+1n)+nu(D+1n)-2n,w=w0+a+b;
  if((C&1n)&&(D&1n))return h===s0?w>h:min(h,s0)===w;
  return h===w||min(h,w)>=s0+a+b;
 }
 for(let F=l;F<=4096n;F++)for(let C=2n;C*C<=F;C++)if(F%C===0n&&allowed(C,F/C)){prodMax=max(prodMax,F);return F;}
 throw Error('parity floor search cap');
}
function doubleSign(b,c){
 const [hp,,up]=loc(p,b),[hq,,uq]=loc(q,c);
 return G*hp*hq>A*t*up*uq;
}
const INPUT_BYTES=209,INPUT_SHA='8fb7bbf741027d9e0fa13be907ff31d3e7426f06e6075584779184137295d8f5';
const input=Buffer.alloc(INPUT_BYTES+1);let used=0,got;
while((got=fs.readSync(0,input,used,input.length-used,null))>0){
 used+=got;ck(used<=INPUT_BYTES,'oversized authenticated input');guard();
}
ck(used===INPUT_BYTES&&crypto.createHash('sha256').update(input.subarray(0,used)).digest('hex')===INPUT_SHA,'complete authenticated input checksum before arithmetic');
const outRows=[],jobs=[],columnHash=crypto.createHash('sha256');
const u=59n,v=97n,minF=1n,e=1n;
{
 guard();
 const [hu,su,uu]=loc(u,e),H=G*hu,S=J*su,W=A*t*uu,M=H+S,w=v-1n;
 const numer=H*v,target=W*w,g=numer-target;
 // If a true prime r divides W, it divides e+1, and H/S>e>=r-1.
 // The documented sign extension then gives I<0 and both ray brackets nonzero.
 ck(A<rMin&&u<rMin&&v<rMin&&G>J&&hu>e*su,'conditional divisibility-exception proof hypotheses');
 ck(g!==0n,'mixed gap');const par=product(H,S,W);
 let Fraw=0n,F=0n,R=0n,k=0n,Dcap=0n,rawColumns=0n,rawSlots=0n,columns=0n,slots=0n,peakF=0n,peakD=0n,peakRbits=0n,peakPowerBits=0n,tail=0n;
 const account=(f,hi)=>{
  ck(f<20000n&&hi<20000n,'prospective per-prefix resource guard');
  let lo=max(2n,ceil(par,f+1n));if(hi<lo)return;
  rawColumns++;rawSlots+=hi-lo+1n;
  const [hv,sv,uv]=loc(v,f),P=H*hv,Q=S*sv,eta=W*uv-P;
  if(eta<=0n)return;
  lo=max(lo,Q/eta+1n);
  function halfspace(a,b){
   if(a===0n){if(b>0n)hi=lo-1n;}
   else if(a>0n)lo=max(lo,-floorSigned(-b,a));
   else hi=min(hi,floorSigned(-b,-a));
  }
  // Affine endpoints only. No last base is computed.
  halfspace(P-(rMin-1n)*eta,P-rMin*Q+1n);
  if(R)halfspace(R*eta-P,(R+1n)*Q-P);
  if(hi<lo)return;
  // Tighten via endpoint powers of two, not recovery of any last base.
  const gmin=lo*eta-Q;ck(gmin>0n,'positive last gap lower endpoint');
  function logFloor(D){
   const g=D*eta-Q,N=(D-1n)*P+Q;
   ck(g>0n&&N>(rMin-1n)*g,'exact affine endpoint');
   const k=bits(N)-bits(g);
   ck(k>=1n&&k<20000n,'endpoint comparison size');
   return N<(g<<k)?k-1n:k;
  }
  let rbits=0n, passes=0n;
  for(;;){
   if(hi<lo)return;
   passes++;ck(passes<=10000n,'finite decreasing bit-cut passes');
   const a0=logFloor(lo),b0=logFloor(hi),L=max(6n,min(a0,b0));
   rbits=max(a0,b0)+2n;
   if(R)rbits=min(rbits,bits(R));
   ck(rbits>L,'coherent power-of-two envelope');
   const Zhi=max(bits(P),rbits+bits(Q)),dCap=(Zhi-1n)/L;
   if(dCap+1n>=hi)break;
   hi=dCap+1n;
  }
  const d=hi-1n;bitPassMax=max(bitPassMax,passes);
  columns++;slots+=hi-lo+1n;peakF=max(peakF,f);peakD=max(peakD,d);
  peakRbits=max(peakRbits,rbits);peakPowerBits=max(peakPowerBits,rbits*d);
  ck(slots<=2000000n,'prospective per-prefix slot quota');
  const owner=[u,e,v,f,lo,hi,rbits,rbits*d].map(n);
  columnHash.update(owner.join(',')+'\n');jobs.push({owner,f,lo,hi,P,Q,Wp:W*uv,eta,rbits,powBits:rbits*d,R});
 };
 if(g>0n){
  Fraw=numer/(w*g)-1n;
  ck(Fraw>=0n&&Fraw<=1000000n&&H>S*w,'positive tail proof hypotheses');
  // Whole positive plane bounds C=f+1 and D=d+1, before the v-tail cut.
  const Cp=Fraw+1n,Dp=Fraw+2n+log(v,2n*M*(Fraw+1n)),Er=Dp*H+S*w;
  const Np=(Dp-1n)*H*v*w*Cp+S*v*w,Rp=2n*(Np+1n)+1n;
  const Z0=8n*(H*v*v*Cp+S*w*v*Rp);
  const cut=max(2n*Er,max(8n*Er*Rp*Rp,8n*Er*Z0));
  tail=log(v,cut,true)-1n;F=min(Fraw,tail);
  ck(F<20000n,'positive tail cap');
  for(let f=minF;f<=F;f++){
   // Per-column bound on d itself via the mutual prime-ray divisibility.
   const Dhi=f+2n+log(v,2n*M*(f+1n));Dcap=max(Dcap,Dhi);
   account(f,Dhi);
  }
 }else{
  // S and H carry the same t*U normalization, so this is nu*v <= 2*gamma.
  ck(S*v*w<=2n*numer,'negative late branch forbidden by low sigma slope');
  R=1n+numer/(-g);ck(R<=1000000000n,'bounded last base envelope');
  if(R>=rMin){
   const K=3n+bits(2n*M*(v+R+1n))+bits(R);
   let power=v;k=1n;
   while(power<=M*R*R*((K+1n)*(k+1n)+2n*R+1n)){
    ck(k+1n<20000n,'logarithmic min cutoff');power*=v;k++;
   }
   powMax=max(powMax,k);
   F=log(v,2n*M*(v+k+1n)*pow(R,k-1n));
   Dcap=1n+k-1n+log(v,2n*M*(R+k+1n));
   ck(F>=k-1n&&Dcap>=k&&F<20000n&&Dcap<20000n,'bounded logarithmic axes');
   for(let f=minF;f<=F;f++)account(f,f<k?Dcap:k);
  }
 }
 outRows.push(Object.fromEntries(Object.entries({u,e,v,minF,sign:g>0n?1:-1,par,Fraw,F,R,k,Dcap,rawColumns,rawSlots,columns,slots,peakF,peakD,peakRbits,peakPowerBits,tail}).map(([key,value])=>[key,typeof value==='bigint'?n(value):value])));
}

const Bd={"u":59,"e":1,"v":97,"minF":1,"sign":-1,"par":9,"Fraw":0,"F":21,"R":116,"k":12,"Dcap":21,"rawColumns":21,"rawSlots":325,"columns":6,"slots":10,"peakF":21,"peakD":20,"peakRbits":7,"peakPowerBits":140,"tail":0};
ck(JSON.stringify(outRows[0])===JSON.stringify(Bd)&&outRows.length===1&&jobs.length===6,'frozen one-prefix exact arithmetic row');
const ownerDigest=columnHash.digest('hex'),owners=jobs.map(j=>j.owner);
guard();
console.log(JSON.stringify({bounds:Bd,ownerDigest,owners,powerMax:n(powMax),rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start}));
ck(ownerDigest==='2a95c2290387ea1cf160a212ea8c2da192e286caa960132987e5c90d88fab398'&&JSON.stringify(owners)===JSON.stringify([[59,1,97,11,19,21,7,140],[59,1,97,17,12,12,7,77],[59,1,97,18,12,12,7,77],[59,1,97,19,12,12,7,77],[59,1,97,20,11,12,7,77],[59,1,97,21,11,12,7,77]]),'exact immutable owner windows before terminal recovery');
const gates={composite:0,zeroCoefficient:0,valuationBit:0,notDivisibleByR:0,notDivisibleByPower:0,nonzeroResidual:0};
const rays=crypto.createHash('sha256'),rows=[],residuals=[];
let slots=0,compOriginal=0,compScaled=0,maxZBits=0n,maxYBits=0n;
for(const job of jobs){
 const {f,lo,hi,P,Q,Wp,eta,rbits,powBits,R}=job;
 const old=slots;
 for(let D=lo;D<=hi;D++){
  guard();slots++;
  ck(slots<=10&&f>=1n&&f<=BigInt(Bd.F)&&D>=2n&&D<20000n,'exact one-prefix owner quota');
  const d=D-1n,g=D*eta-Q,N=d*P+Q;
  ck(g>0n&&N>100n*g&&N<=R*g,'exact affine range');
  const r=ceil(N,g);
  ck(r>=101n&&r>q&&r<=116n&&r<=R&&bits(r)<=rbits&&bits(r)*d<=powBits,'exact order and immutable numeric/bit caps');
  ck((r-1n)*g<N&&N<=r*g,'exact last ceiling');
  let divisor=0n,Z=0n,Theta=0n,zb=0n,yb=0n;
  const record=(gate,a='',b='')=>{
   gates[gate]++;rays.update([u,e,v,f,D,g,N,r,divisor,Z,Theta,zb,yb,gate,a,b].join(',')+'\n');
   rows.push([n(f),n(D),n(r),n(divisor),gate,n(zb),n(yb),a,b]);
  };
  // 11^2>116, so the four tested primes prove primality of any non-composite.
  for(const p of [2n,3n,5n,7n])if(r%p===0n){divisor=p;break;}
  if(divisor){ck(divisor>1n&&divisor<r&&r%divisor===0n,'exact proper divisor proof');record('composite');continue;}
  const w=r-1n;Z=w*Q-P;Theta=Wp*w-r*P;
  ck(Wp%r!==0n&&Theta!==0n,'exact last-prime target nonresonance');
  if(Z===0n){record('zeroCoefficient');continue;}
  zb=bits(Z<0n?-Z:Z);maxZBits=max(maxZBits,zb);
  if(d>=zb){record('valuationBit');continue;}
  if(Z%r!==0n){record('notDivisibleByR');continue;}
  ck(d+1n<20000n,'strict actual power guard');
  const Y=pow(r,d);yb=bits(Y);maxYBits=max(maxYBits,yb);
  ck(yb<=powBits,'trial last power exceeds plan');
  if(Z%Y!==0n){record('notDivisibleByPower');continue;}
  const [hr,sr,ur]=loc(r,d);
  compOriginal++;const direct=P*hr+Q*sr-Wp*ur;
  compScaled++;const scaled=(r*Y-1n)*Z-w*D*Y*Theta;
  ck(scaled===w*w*direct,'signed residual mismatch');
  const exact=[n(u),n(e),n(v),n(f),n(r),n(d),String(direct),String(scaled)];
  residuals.push(exact);
  if(direct===0n)throw Error('exact prime witness: '+JSON.stringify(exact));
  record('nonzeroResidual',String(direct),String(scaled));
 }
 ck(slots-old===n(hi-lo+1n),'window width mismatch');
}
ck(slots===10&&Object.values(gates).reduce((a,b)=>a+b,0)===slots&&compOriginal===compScaled&&compOriginal===gates.nonzeroResidual,'exact ten-slot accounting');
const out={selector:'59,1',inputDigest:INPUT_SHA,bounds:Bd,owners,ownerDigest,slots,gates,compOriginal,compScaled,residuals,maxZBits:n(maxZBits),maxYBits:n(maxYBits),actualExponent:n(powMax),rayDigest:rays.digest('hex'),rows};
const exactDigest=crypto.createHash('sha256').update(JSON.stringify(out)+'\n').digest('hex');
guard();console.log(JSON.stringify({...out,exactDigest,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start}));
