'use strict';
// A245212 positive-near complement: authenticated, bounded single-packet worker.
// Parent scope requires explicit authorization before any exact mode is run.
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
let powMax=0n;
function pow(v,e){ck(0n<=e&&e<20000n,'strict materialized exponent cap');powMax=max(powMax,e);return v**e;}
function loc(v,e){
 ck(e>=1n&&e+1n<20000n,'local range');
 const X=pow(v,e),U=(e+1n)*X,S=(v*X-1n)/(v-1n);
 powMax=max(powMax,e+1n);
 return [(v*U-S)/(v-1n),S,U];
}

const ROOT='5652901040a513d8ac07c69bd8b03a13359a92b705897c175c462d3f32152ed6',COUNT=625;
const args=process.argv.slice(2),mode=args[0],which=Number(args[1]);
ck(args.length===2&&(mode==='model'||mode==='exact')&&/^[1-9][0-9]{0,3}$/.test(args[1])&&which<=COUNT,'one exact numeric selector');
const shab=x=>crypto.createHash('sha256').update(x).digest();
const sha=x=>shab(x).toString('hex');
let used=0,step=0;
const blob=Buffer.alloc(162001);
while((step=fs.readSync(0,blob,used,blob.length-used,null))>0){
 used+=step;ck(used<blob.length,'hard packet byte cap');guard();
}
const i=blob.indexOf(10,0);
ck(i>0&&i<2000&&i<used,'strict authentication header');
const data=blob.subarray(i+1,used),{row:plan,proof}=JSON.parse(blob.toString('ascii',0,i));
ck(plan.selector===which&&Array.isArray(proof)&&proof.every(x=>typeof x==='string'&&/^[a-f0-9]{64}$/.test(x)),'selector and hash-path format');
let root=shab(Buffer.from('leaf\0'+JSON.stringify(plan)+'\n')),s0=which-1,nn=COUNT,k=0;
while(nn>1){
 ck(k<proof.length,'incomplete selector path');
 const side=Buffer.from(proof[k++],'hex');
 if(s0%2===0&&s0+1===nn)ck(root.equals(side),'odd-node path canonical duplication');
 root=shab(Buffer.concat([Buffer.from('node\0'),...(s0%2===0?[root,side]:[side,root])]));
 s0=Math.floor(s0/2);nn=Math.ceil(nn/2);
}
ck(k===proof.length&&s0===0&&root.toString('hex')===ROOT,'pinned selector Merkle root');
ck(data.length===plan.bytes&&data.length<=160000&&sha(data)===plan.packetDigest,'full authenticated owner packet');
ck(plan.columns>0&&plan.columns<=2200&&plan.range[1]-plan.range[0]===plan.columns&&plan.slots>0&&plan.slots<=150000&&
 plan.maxd<=517&&plan.maxf<=1479&&plan.maxRbits<=41&&plan.maxPowerBits<=11517&&plan.maxActualFixedExponent<=1480,'recorded resource bounds');
const prefixMap=new Map(),jobs=[],ownerHash=crypto.createHash('sha256');
const top={maxf:0,maxd:0,maxRbits:0,maxPowerBits:0,maxZBits:0,maxUPowerBits:0,maxVPowerBits:0,maxActualFixedExponent:0};
let previous=null,last=null,seenSlots=0,prefData=null,modelMaximumRuns=0;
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

for(const line of data.toString('ascii').slice(0,-1).split('\n')){
 guard();
 const a=line.split(',');
 ck(a.length===11&&a[0]==='C'&&a.slice(1,-1).every(x=>/^(?:0|[1-9][0-9]{0,7})$/.test(x))&&/^(?:0|[1-9][0-9]{0,8})$/.test(a[10]),'canonical packet row');
 const [u,e,v,f,lo,hi,rbits,powBits,zCap,R]=a.slice(1).map(BigInt);
 ck(R<=294757782n,'certified maximum negative-prefix cap');
 const owner=[u,e,v,f,lo,hi,rbits,powBits].map(n);
 const key=owner.slice(0,4);
 ck((u===59n&&v===97n&&e>=15n&&e<=510n&&f>=1n)||
    (u===97n&&v===59n&&e>=1n&&e<=422n&&f>=511n),'physically outside first 14 proved prefixes');
 ck(n(u)===plan.first[0]&&(!previous||n(e)>previous[1]||(n(e)===previous[1]&&n(f)>previous[3])),'strict single-orientation owner order');
 ck(f<=1479n&&lo>=2n&&hi>=lo&&hi<=518n&&rbits>=7n&&rbits<=41n&&powBits===rbits*(hi-1n)&&powBits<=11517n,'absolute owner numeric bounds');
 if(!previous)ck(JSON.stringify(key)===JSON.stringify(plan.first),'exact first owner');
 if(!previous||previous[1]!==n(e)){
  const [hu,su,uu]=loc(u,e),H=G*hu,S=J*su,W=A*t*uu;
  const a=H*v-W*(v-1n);
  ck(a!==0n,'mixed gap');
  prefData={H,S,W,R0:a<0n?1n+H*v/(-a):0n,ub:bits(uu/(e+1n))};
  prefixMap.set(n(e),{columns:0,slots:0});
 }
 const [hv,sv,uv]=loc(v,f),P=prefData.H*hv,Q=prefData.S*sv,Wp=prefData.W*uv,eta=Wp-P;
 ck(eta>0n&&R===prefData.R0&&zCap===max(bits(P),rbits+bits(Q)),'independent frozen owner coefficients and bit bound');
 const vb=bits(uv/(f+1n));
 const item={owner,u,e,v,f,lo,hi,P,Q,Wp,eta,rbits,powBits,R};
 item.runCap=runBound(item);modelMaximumRuns+=item.runCap;
 const width=n(hi-lo+1n),q=prefixMap.get(n(e));
 q.columns++;q.slots+=width;seenSlots+=width;
 ck(jobs.length<plan.columns&&seenSlots<=plan.slots,'live owner counts');
 Object.entries({maxf:f,maxd:hi-1n,maxRbits:rbits,maxPowerBits:powBits,maxZBits:zCap,
  maxUPowerBits:prefData.ub,maxVPowerBits:vb,maxActualFixedExponent:max(e+1n,f+1n)}).forEach(([k,v])=>top[k]=Math.max(top[k],n(v)));
 ownerHash.update(owner.join(',')+'\n');jobs.push(item);previous=key;last=key;
}
ck(data[data.length-1]===10&&jobs.length===plan.columns&&seenSlots===plan.slots&&modelMaximumRuns<=seenSlots&&
 JSON.stringify(last)===JSON.stringify(plan.last)&&ownerHash.digest('hex')===plan.ownerDigest&&
 Object.entries(top).every(([k,v])=>plan[k]===v)&&n(powMax)===plan.maxActualFixedExponent,'exact owner cover and independent per-packet resource maxima');
guard();
if(mode==='model'){
 console.log(JSON.stringify({plan,modelMaximumRuns,prefixes:prefixMap.size,actualExponent:n(powMax),rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start,terminalTests:0}));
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
let stdoutBytes=0;
const ix=type=>{const s=JSON.stringify(type)+'\n';stdoutBytes+=Buffer.byteLength(s);ck(stdoutBytes<=2000000,'receipt byte cap');fs.writeSync(1,s);};
const runsHash=hex(),resHash=hex(),colReceiptsHash=hex(),gates=count(),prefixReceipts=[];
let numRuns=0,numSlots=0,numSingletonRuns=0,numComparisons=0,maxZBits=0n,maxYBits=0n,priorKey=null,pref=null;
function closePrefix(){
 if(pref===null)return;
 const check=prefixMap.get(pref.e);
 ck(check.columns===pref.columns&&check.slots===pref.slots&&
 Object.values(pref.gates).reduce((a,b)=>a+b,0)===pref.slots,'per-prefix exact accounting');
 prefixReceipts.push({...pref,runDigest:pref.runDigest.digest('hex')});
}
for(const job of jobs){
 guard();
 const {u,e,v,f,lo,hi,P,Q,Wp,eta,rbits,powBits,R}=job;
 const ei=n(e),fi=n(f);
 ck(n(u)===plan.first[0]&&n(v)===plan.first[2]&&(u!==59n||e>=15n)&&(priorKey===null||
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
  ck(numRuns<=modelMaximumRuns&&columnRuns<=job.runCap,'live arithmetic quotient-run bound');
  numSlots+=width;columnSlots+=width;pref.slots+=width;
  ck(numSlots<=plan.slots&&pref.slots<=prefixMap.get(ei).slots&&columnSlots<=n(hi-lo+1n),'live exact slot quota');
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
    ck(zb<=BigInt(plan.maxZBits)&&zb<=max(bits(P),rbits+bits(Q)),'actual nonzero Z bit cap');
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
 prefixReceipts.length===prefixMap.size,'selector exhaustive ordered slot and gate accounting');
const result={plan,gateOrder:names,gates,numRuns,numSlots,numSingletonRuns,numComparisons,
 modelMaximumRuns,maxZBits:n(maxZBits),maxYBits:n(maxYBits),actualExponent:n(powMax),prefixReceipts,
 runDigest:runsHash.digest('hex'),columnReceiptDigest:colReceiptsHash.digest('hex'),
 exactResidualDigest:resHash.digest('hex')};
const receiptDigest=sha(JSON.stringify(result)+'\n');
guard();
ix({...result,receiptDigest,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start});
