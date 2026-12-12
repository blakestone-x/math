'use strict';
// A245212 v2=36, (59,97) positive-near: bounded grouped terminal stage.
// The only arithmetic replay mode is 'plan'; terminal requires 'exact' and a pinned selector.
// The previously closed prefix (59,1) is never entered by this source.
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

const SELECTORS=[[2,5],[6,9],[10,14]];
const PINS=[
  {
    "selector": 1,
    "u": 59,
    "e": [
      2,
      5
    ],
    "prefixes": 4,
    "columns": 110,
    "slots": 1698,
    "maximumRuns": 1599,
    "rowDigest": "d7650dde5bc7ba9247b7c3ad10844ec8c2c6ceb3b61c6d3c1de1f0e5f6caba34",
    "ownerDigest": "272d950f6313b5a8c2bb92bc6428ec4490cceedd02a8796b684ae3db22039241",
    "maxPowerBits": 234,
    "maxRbits": 9,
    "maxOwnerSlots": 26,
    "maxf": 32,
    "maxd": 26,
    "maxZEnvelope": 291,
    "preflightExponent": 33
  },
  {
    "selector": 2,
    "u": 59,
    "e": [
      6,
      9
    ],
    "prefixes": 4,
    "columns": 156,
    "slots": 3034,
    "maximumRuns": 2942,
    "rowDigest": "3ed0719be03ecd2fd67bbc2211c7bcc5e8a51c1a0d93309cdf03eb63f6a8b1bb",
    "ownerDigest": "db6a42e7b02f75de5b46a0ecf30b452f5ced8372367cc6f18fd345ac7c02ff6c",
    "maxPowerBits": 320,
    "maxRbits": 10,
    "maxOwnerSlots": 32,
    "maxf": 43,
    "maxd": 32,
    "maxZEnvelope": 388,
    "preflightExponent": 44
  },
  {
    "selector": 3,
    "u": 59,
    "e": [
      10,
      14
    ],
    "prefixes": 5,
    "columns": 257,
    "slots": 6101,
    "maximumRuns": 5943,
    "rowDigest": "60531409d4dc6776205ef1efa41405f305ae97a215d090ad4bce5ce6701558e2",
    "ownerDigest": "34fa9381267f0ab3ec5b23beeefe0307a4eeccafc508a166e7092be784726cb7",
    "maxPowerBits": 360,
    "maxRbits": 10,
    "maxOwnerSlots": 36,
    "maxf": 57,
    "maxd": 36,
    "maxZEnvelope": 511,
    "preflightExponent": 58
  }
];
const args=process.argv.slice(2);
const mode=args[0],which=Number(args[1])-1;
ck(args.length===2&&(mode==='plan'||mode==='exact')&&/^[123]$/.test(args[1]),'only plan or exact, selector 1..3');
ck(mode!=='exact'||PINS!==null,'terminal ledger has no calibrated bounds');
const [first,last]=SELECTORS[which];
ck(first>=2&&last>=first&&last<=14,'explicitly authorized prefix set; never include 59,1');
const outRows=[],jobs=[],columnHash=crypto.createHash('sha256');
const u=59n,v=97n,minF=1n;
for(let e=BigInt(first);e<=BigInt(last);e++){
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
  columnHash.update(owner.join(',')+'\n');jobs.push({owner,u,e,v,f,lo,hi,P,Q,Wp:W*uv,eta,rbits,powBits:rbits*d,R});
  ck(jobs.length<=4500,'selector column quota');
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

const sum=k=>outRows.reduce((a,b)=>a+b[k],0), mx=k=>Math.max(...outRows.map(a=>a[k]));
const sha=s=>crypto.createHash('sha256').update(s).digest('hex');
// No r recovery. Choose the minimum-cost split into a scalar prefix and
// a monotone suffix, bounding the latter by one plus its exact ratio variation.
function runBound(j){
 const {P,Q,eta,lo,hi}=j,dd=P*eta-(P+eta)*Q,det=dd<0n?-dd:dd;
 const gap=D=>D*eta-Q;
 ck(gap(lo)>0n,'positive exact variation denominator');
 let a=lo,b=hi;
 while(a<b){
  const k=(a+b)>>1n;
  if(gap(k)*gap(k+1n)>=det)b=k;else a=k+1n;
 }
 return n(a-lo+1n+ceil(det*(hi-a),gap(a)*gap(hi)));
}
const plan={
 selector:which+1,u:59,e:[first,last],prefixes:outRows.length,columns:jobs.length,
 slots:sum('slots'),maximumRuns:jobs.reduce((a,j)=>{j.runCap=runBound(j);return a+j.runCap;},0),rowDigest:sha(outRows.map(x=>JSON.stringify(x)+'\n').join('')),
 ownerDigest:columnHash.digest('hex'),maxPowerBits:mx('peakPowerBits'),maxRbits:mx('peakRbits'),
 maxOwnerSlots:Math.max(...jobs.map(x=>n(x.hi-x.lo+1n))),maxf:mx('peakF'),maxd:mx('peakD'),
 maxZEnvelope:n(jobs.reduce((m,j)=>max(m,max(bits(j.P),j.rbits+bits(j.Q))),0n)),
 preflightExponent:n(powMax)
};
ck(plan.prefixes===last-first+1&&plan.columns===sum('columns')&&plan.columns<=4500&&
 plan.slots<=55000&&plan.maxRbits<=41&&plan.maxPowerBits<=11517&&
 plan.maxd<=517&&plan.maxf<=1479,'bounded candidate-free selector envelope');
if(PINS!==null)ck(JSON.stringify(plan)===JSON.stringify(PINS[which]),'exact immutable per-selector row and owner pin');
guard();
if(mode==='plan'){
 console.log(JSON.stringify({plan,rows:outRows,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start}));
 process.exit(0);
}

// START generic exact group primitives (also used by the synthetic test harness).
// At D0, a=rg-N >=0 and b=N-(r-1)g >0. Their steps are -s and s+eta.
function runEnd(D0,hi,P,eta,g,N,r){
 const room=hi-D0,a=r*g-N,b=g-a,s=P-r*eta,sp=s+eta;
 ck(room>=0n&&eta>0n&&a>=0n&&b>0n,'valid exact left owner');
 if(room===0n)return D0;
 let slack=0n,cost=0n;
 if(s>0n){slack=a;cost=s;}
 else if(sp<0n){slack=b-1n;cost=-sp;}
 else return hi;
 // Hybrid: in a rapidly changing (often high-r) column, avoid dividing for
 // a singleton. Do the same for a constant remainder. Interior runs use one quotient.
 if(slack<cost)return D0;
 if(slack>=room*cost)return hi;
 return D0+slack/cost;
}
function truncatedValuation(x,r,cap){
 ck(x!==0n&&r>1n&&cap>=1n&&x%r===0n,'valuation starts on a nonzero multiple');
 let k=1n,z=x/r;
 while(k<cap&&z%r===0n){z/=r;k++;}
 return k;
}
// END generic exact group primitives.
const names=['composite','notDivisibleByR','zeroCoefficient','valuationBit','aboveExactValuation','nonzeroResidual'];
const count=()=>Object.fromEntries(names.map(x=>[x,0]));
const hex=()=>crypto.createHash('sha256');
const ix=type=>fs.writeSync(1,JSON.stringify(type)+'\n');
const fs=require('node:fs'),runsHash=hex(),resHash=hex(),colReceiptsHash=hex(),gates=count(),prefixReceipts=[];
let numRuns=0,numSlots=0,numSingletonRuns=0,numComparisons=0,maxZBits=0n,maxYBits=0n,priorKey=null,pref=null;
function closePrefix(){
 if(pref===null)return;
 const e0=pref.e,check=outRows[e0-first];
 ck(check.columns===pref.columns&&check.slots===pref.slots&&
 Object.values(pref.gates).reduce((a,b)=>a+b,0)===pref.slots,'per-prefix exact accounting');
 prefixReceipts.push({...pref,runDigest:pref.runDigest.digest('hex')});
}
for(const job of jobs){
 guard();
 const {u,e,v,f,lo,hi,P,Q,Wp,eta,rbits,powBits,R}=job;
 const ei=n(e),fi=n(f);
 ck(u===59n&&v===97n&&ei>=first&&ei<=last&&(priorKey===null||
   (priorKey[0]===ei?priorKey[1]<fi:priorKey[0]<ei)),'strict canonical owner order');
 ck(lo>=2n&&hi>=lo&&hi-1n<=BigInt(plan.maxd)&&rbits<=BigInt(plan.maxRbits)&&
   powBits<=BigInt(plan.maxPowerBits)&&f<=BigInt(plan.maxf),'immutable owner exponent and bit caps');
 priorKey=[ei,fi];
 if(pref===null||pref.e!==ei){closePrefix();pref={e:ei,columns:0,slots:0,runs:0,gates:count(),runDigest:hex()};}
 pref.columns++;
 const colHash=hex(),T=P+Q;
 let columnSlots=0,columnRuns=0,previousR=0n;
 const ok=(D,r)=>{const g=D*eta-Q,N=(D-1n)*P+Q;return g>0n&&(r-1n)*g<N&&N<=r*g;};
 for(let D=lo;D<=hi;){
  guard();
  const g=D*eta-Q,N=(D-1n)*P+Q;
  ck(g>0n&&N>100n*g&&(!R||N<=R*g),'exact affine ownership range');
  const r=ceil(N,g),rb=bits(r);
  ck(r>=rMin&&r>v&&r>u&&(!R||r<=R)&&rb<=rbits&&r!==previousR,'ordered in-range new quotient');
  const end=runEnd(D,hi,P,eta,g,N,r);
  ck(D<=end&&end<=hi&&ok(D,r)&&ok(end,r)&&(end===hi||!ok(end+1n,r)),'maximal integer owner run');
  ck(rb*(end-1n)<=powBits,'immutable owner last-power bit cap');
  previousR=r;
  const width=n(end-D+1n),gg=count();
  numRuns++;columnRuns++;pref.runs++;
  ck(numRuns<=plan.maximumRuns&&columnRuns<=job.runCap,'live arithmetic quotient-run bound');
  numSlots+=width;columnSlots+=width;pref.slots+=width;
  ck(numSlots<=plan.slots&&pref.slots<=outRows[ei-first].slots&&columnSlots<=plan.maxOwnerSlots,'live exact slot quota');
  if(width===1)numSingletonRuns++;
  let divisor=0n,residue=null,Z=null,zb=0n,bitHi=null,valuation=null,reachHi=null;
  for(const l of [2n,3n,5n,7n,11n])if(r%l===0n){divisor=l;break;}
  if(divisor){
   ck(1n<divisor&&divisor<r&&r%divisor===0n,'proper divisor for entire constant-r run');
   gg.composite=width;
  }else if((residue=T%r)!==0n){
   gg.notDivisibleByR=width;
  }else{
   const w=r-1n;Z=w*Q-P;
   ck(Z%r===0n,'column invariant Z = -T modulo r');
   if(Z===0n){
    // The frozen proof excludes Z=0 at a solution with prime r even when
    // r divides the frozen target; a composite integer is not a support.
    gg.zeroCoefficient=width;
   }else{
    zb=bits(Z<0n?-Z:Z);maxZBits=max(maxZBits,zb);
    ck(zb<=BigInt(plan.maxZEnvelope)&&zb<=max(bits(P),rbits+bits(Q)),'actual nonzero Z bit cap');
    bitHi=max(D-1n,min(end,1n+(zb-1n)/(rb-1n)));
    gg.valuationBit=n(end-bitHi);
    if(D<=bitHi){
     valuation=truncatedValuation(Z,r,bitHi-1n);
     reachHi=max(D-1n,min(bitHi,valuation+1n));
     gg.aboveExactValuation=n(bitHi-reachHi);
     if(D<=reachHi){
      ck(reachHi<20000n&&reachHi<=BigInt(plan.maxd)+1n,'strict materialized last exponent cap');
      let Y=pow(r,D-1n);
      const Theta=Wp*w-r*P;
      for(let E=D;E<=reachHi;E++){
       guard();
       const yb=bits(Y);
       ck(yb<=powBits&&Z%Y===0n,'independent exactly-dividing last-power check');
       maxYBits=max(maxYBits,yb);
       const [hr,sr,ur]=loc(r,E-1n);
       const direct=P*hr+Q*sr-Wp*ur;
       const scaled=(r*Y-1n)*Z-w*E*Y*Theta;
       const exact=[n(u),ei,n(v),fi,n(r),n(E-1n),String(direct),String(scaled),n(yb)];
       resHash.update(JSON.stringify(exact)+'\n');numComparisons++;
       ix({residual:exact});
       ck(scaled===w*w*direct,'signed residual mismatch '+JSON.stringify(exact));
       ck(direct!==0n,'potential exact equality (primality not claimed): '+JSON.stringify(exact));
       gg.nonzeroResidual++;
       if(E<reachHi)Y*=r;
      }
     }
    }
   }
  }
  ck(Object.values(gg).reduce((a,b)=>a+b,0)===width,'exact disjoint run accounting');
  for(const key of names){gates[key]+=gg[key];pref.gates[key]+=gg[key];}
  const line=[n(u),ei,n(v),fi,n(D),n(end),n(r),n(divisor),residue,Z,zb,bitHi,valuation,reachHi,...names.map(x=>gg[x])].join(',')+'\n';
  runsHash.update(line);pref.runDigest.update(line);colHash.update(line);
  D=end+1n;
 }
 ck(columnSlots===n(hi-lo+1n),'complete exact column width');
 colReceiptsHash.update([...job.owner,columnSlots,columnRuns,colHash.digest('hex')].join(',')+'\n');
}
closePrefix();
ck(numSlots===plan.slots&&numRuns<=numSlots&&numSingletonRuns<=numRuns&&
 Object.values(gates).reduce((a,b)=>a+b,0)===numSlots&&numComparisons===gates.nonzeroResidual&&
 prefixReceipts.length===plan.prefixes,'selector exhaustive ordered slot and gate accounting');
const result={plan,gateOrder:names,gates,numRuns,numSlots,numSingletonRuns,numComparisons,
 maxZBits:n(maxZBits),maxYBits:n(maxYBits),actualExponent:n(powMax),prefixReceipts,
 runDigest:runsHash.digest('hex'),columnReceiptDigest:colReceiptsHash.digest('hex'),
 exactResidualDigest:resHash.digest('hex')};
const receiptDigest=sha(JSON.stringify(result)+'\n');
guard();
ix({...result,receiptDigest,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start});
