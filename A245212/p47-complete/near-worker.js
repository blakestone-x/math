'use strict';
// P47 positive-near complementary selectors. No pilot is authorized by this worker.
const fs=require('node:fs'),crypto=require('node:crypto');
const start=Date.now(),[mode,q0,id0,manifestFile,md0]=process.argv.slice(2),q=Number(q0),id=Number(id0);
const SPECS={"163":{"count":22,"manifestBytes":8056,"manifestSHA":"744aaff418f9041e785325d6529b3f0ae5d838b65bee608906915c3c856faa2c","cols":16663,"pilot":{"q":163,"id":1,"pilot":true,"range":[0,6],"first":[47,3,163,11],"last":[47,3,163,21],"columns":6,"slots":11,"runs":10,"bytes":139,"maxf":21,"maxd":20,"maxRbits":8,"maxPowerBits":160,"maxZBits":220,"maxUPowerBits":17,"maxVPowerBits":155,"maxFixedExponent":22,"packetSHA":"fd4f28656a5e6fda26746f3222dbc974b669cd8d6361da86bd1c6fe73f73256e"},"cap":[123,71],"minR":167,"max":{"columns":1877,"slots":54998,"runs":54987,"bytes":46349,"maxf":279,"maxd":156,"maxRbits":34,"maxPowerBits":2730,"maxZBits":2563,"maxFixedExponent":280}},"167":{"count":209,"manifestBytes":77845,"manifestSHA":"a0e4d72328cc7c4fbb2597cdf70528aa8bedeab1759199b84f65badb5b5ff149","cols":81406,"pilot":{"q":167,"id":1,"pilot":true,"range":[81405,81406],"first":[167,161,47,284],"last":[167,161,47,284],"columns":1,"slots":127,"runs":127,"bytes":29,"maxf":284,"maxd":128,"maxRbits":27,"maxPowerBits":3456,"maxZBits":2831,"maxUPowerBits":1189,"maxVPowerBits":1578,"maxFixedExponent":285,"packetSHA":"9f923fc8084b3019f816ddfec3db225ccbc945f87826dbe0495ebed17d6348bf"},"cap":[284,162],"minR":173,"max":{"columns":1859,"slots":55000,"runs":54993,"bytes":45874,"maxf":595,"maxd":314,"maxRbits":40,"maxPowerBits":6734,"maxZBits":5508,"maxFixedExponent":596}}};
const check=(b,m)=>{if(!b)throw Error(m);};
const guard=()=>{check(Date.now()-start<44000,'wall');check(process.resourceUsage().maxRSS<=150*1024,'RSS');};
const sha=x=>crypto.createHash('sha256').update(x).digest('hex');
check(['163','167'].includes(q0)&&/^[1-9]\d{0,2}$/.test(id0)&&id>=2&&((mode==='model'&&process.argv.length===6)||
      (mode==='exact'&&process.argv.length===7&&/^[a-f0-9]{64}$/.test(md0||''))),'exact authorized complement selector only');
const spec=SPECS[q];
check(id<=spec.count&&fs.statSync(manifestFile).size===spec.manifestBytes,'exact immutable manifest size');
const manifest=fs.readFileSync(manifestFile);
check(manifest.length===spec.manifestBytes&&sha(manifest)===spec.manifestSHA,'authenticated complete selector manifest');
const all=manifest.toString('ascii').trimEnd().split('\n').map(JSON.parse),plan=all[id-1];
check(all.length===spec.count&&plan.q===q&&plan.id===id&&!plan.pilot&&plan.slots>0&&plan.slots<=55000&&
 plan.columns>0&&plan.columns<=2200&&plan.range[1]-plan.range[0]===plan.columns&&plan.bytes>0&&plan.bytes<=60000,
 'exact whole authorized packet quotas');
check(plan.range[1]<=spec.pilot.range[0]||plan.range[0]>=spec.pilot.range[1],'physical original pilot range omission');
const input=Buffer.alloc(plan.bytes+1);let used=0,got;
while((got=fs.readSync(0,input,used,input.length-used,null))>0){used+=got;check(used<=plan.bytes,'hard input limit');guard();}
const bytes=input.subarray(0,used);
check(used===plan.bytes&&bytes[used-1]===10&&sha(bytes)===plan.packetSHA,'immutable pilot packet SHA');
const n=x=>{const a=Number(x);check(Number.isSafeInteger(a)&&BigInt(a)===x,'exact integer cast');return a;};
const max=(a,b)=>a>b?a:b,min=(a,b)=>a<b?a:b;
const bits=x=>{check(x>0n,'positive bit-length input');return BigInt(x.toString(2).length);};
const ceil=(x,y)=>(x+y-1n)/y;
const t=1n<<37n,G=36n*t+1n,J=t-1n;
let actual=0n;
function local(a,e){
 check(a>=3n&&e>=1n&&e+1n<20000n,'materialization guard');
 actual=max(actual,e+1n);
 const Y=a**e,U=(e+1n)*Y,S=(a*Y-1n)/(a-1n);
 return [(a*U-S)/(a-1n),S,U,bits(Y)];
}
const rMin=BigInt(spec.minR),[b0,c0]=spec.cap.map(BigInt);
const jobs=[],rawOwners=bytes.toString('ascii').slice(0,-1).split('\n'),maxima={};
let totalSlots=0,maxRuns=0,prev=[0,0,0];
check(rawOwners.length===plan.columns,'authenticated owner count');
for(const [i,row] of rawOwners.entries()){
 guard();
 const fields=row.split(',');check(fields.length===8&&fields.every(a=>/^[1-9][0-9]{0,4}$/.test(a)),'canonical owner row');
 const [u,e,v,f,lo,hi,rb,pb]=fields.map(BigInt);
 const owner=[u,e,v,f].map(n);
 check([n(u),n(e)].join(',')!==spec.pilot.first.slice(0,2).join(',')&&((u===47n&&v===BigInt(q)&&e<b0)||(u===BigInt(q)&&v===47n&&e<c0&&f>=b0)),'physical pilot and exact disjoint prefix ownership before arithmetic');
 check(n(u)>prev[0]||n(u)===prev[0]&&(n(e)>prev[1]||n(e)===prev[1]&&n(f)>prev[2]),'canonical owner order');
 check(lo>=2n&&hi>=lo&&hi<=BigInt(spec.max.maxd)+1n&&f<=BigInt(spec.max.maxf)&&pb===rb*(hi-1n)&&rb<=BigInt(plan.maxRbits),'owned exponent and bit guard');
 prev=[n(u),n(e),n(f)];
 if(i===0)check(owner.join(',')===plan.first.join(','),'exact first owner');
 if(i===rawOwners.length-1)check(owner.join(',')===plan.last.join(','),'exact last owner');
 const [hu,su,uu,ub]=local(u,e),[hv,sv,uv,vb]=local(v,f);
 const H=G*hu,S=J*su,W=37n*t*uu;
 const P=H*hv,Q=S*sv,Wp=W*uv,eta=Wp-P;
 const gap=H*v-W*(v-1n);
 check(gap!==0n&&eta>0n,'immutable positive near mixed prefix hypotheses');
 const R=gap<0n?1n+H*v/(-gap):0n;
 const zcap=max(bits(P),rb+bits(Q)),ll=[];
 const g=D=>D*eta-Q,N=D=>(D-1n)*P+Q;
 for(const D0 of [lo,hi]){
  const g0=g(D0),N0=N(D0);
  check(g0>0n&&N0>(rMin-1n)*g0&&(!R||N0<=R*g0),'exact affine endpoint');
  const k=bits(N0)-bits(g0);
  check(k>=1n,'log endpoint guard');
  ll.push(k-(N0<(g0<<k)?1n:0n));
 }
 const L=max(bits(rMin)-1n,min(...ll));let U=max(...ll)+2n;
 if(R)U=min(U,bits(R));
 check(U===rb&&U>L&&(hi-1n)*L<zcap,'exact owner bit interval');
 const d0=P*eta-(P+eta)*Q,delta=d0<0n?-d0:d0;
 let a=lo,b=hi;
 while(a<b){const k=(a+b)>>1n;const s=g(k);if(s*(s+eta)>=delta)b=k;else a=k+1n;}
 const runCap=n(a-lo+1n+ceil(delta*(hi-a),g(a)*g(hi)));
 const slots=n(hi-lo+1n);check(1<=runCap&&runCap<=slots,'exact arithmetic max group count');
 totalSlots+=slots;maxRuns+=runCap;
 const quota={maxf:f,maxd:hi-1n,maxRbits:rb,maxPowerBits:pb,maxZBits:zcap,maxUPowerBits:ub,maxVPowerBits:vb,maxFixedExponent:max(e+1n,f+1n)};
 for(const [k,x] of Object.entries(quota))maxima[k]=Math.max(maxima[k]??0,n(x));
 jobs.push({i,u,e,v,f,lo,hi,rb,pb,P,Q,Wp,eta,R,zcap,g,N,runCap,slots});
}
check(totalSlots===plan.slots&&maxRuns===plan.runs&&Object.entries(maxima).every(([k,v])=>v===plan[k])&&n(actual)===plan.maxFixedExponent,
 'exact provenance, all affine owners and active resource maxima');
const model={selector:id,q,plan,ownerSHA:sha(bytes),maxima,actualFixedExponent:n(actual),slots:totalSlots,maxRuns};
const modelDigest=sha(JSON.stringify(model)+'\n');
guard();
if(mode==='model'){
 console.log(JSON.stringify({model,modelDigest,terminalTests:0,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start}));process.exit(0);
}
check(md0===modelDigest,'must match separately executed model before candidate recovery');
const gates={properFactor:0,notDivisibleR:0,zeroZ:0,bit:0,aboveValuation:0,different:0};
const ray=crypto.createHash('sha256'),byCol=crypto.createHash('sha256'),rays=[];
let stdoutBytes=0;
function stdout(a){const row=JSON.stringify(a)+'\n';stdoutBytes+=row.length;check(stdoutBytes<=2000000,'bounded raw receipt');fs.writeSync(1,row);}
let slots=0,runs=0,peakZ=0,peakPow=0,comparisons=0;
for(const c of jobs){
 const localHash=crypto.createHash('sha256');let cc=0,ct=0,old=0n;
 for(let D=c.lo;D<=c.hi;){
  guard();
  const g=c.g(D),N=c.N(D),r=ceil(N,g),rb=bits(r);
  check(r>=rMin&&r!==old&&rb<=c.rb&&(!c.R||r<=c.R),'new exact last-base candidate');
  const a=r*g-N,b=g-a,s=c.P-r*c.eta,sp=s+c.eta;
  check(a>=0n&&b>0n,'strict ceiling slacks');
  let end=c.hi;
  if(s>0n)end=min(end,D+a/s);
  else if(sp<0n)end=min(end,D+(b-1n)/(-sp));
  const inRun=x=>(r-1n)*c.g(x)<c.N(x)&&c.N(x)<=r*c.g(x);
  check(D<=end&&end<=c.hi&&inRun(D)&&inRun(end)&&(end===c.hi||!inRun(end+1n))&&rb*(end-1n)<=c.pb,'maximal exact contiguous group');
  const width=n(end-D+1n);old=r;slots+=width;ct+=width;runs++;cc++;
  check(slots<=plan.slots&&ct<=c.slots&&cc<=c.runCap&&runs<=plan.runs,'observed exact group caps');
  const g0={properFactor:0,notDivisibleR:0,zeroZ:0,bit:0,aboveValuation:0,different:0};
  let factor=0n,Z=null,zBits=null,valuation=null;
  for(const x of [2n,3n,5n,7n,11n])if(r%x===0n){factor=x;break;}
  if(factor){check(factor<r&&r%factor===0n,'exact proper divisor');g0.properFactor=width;}
  else if((c.P+c.Q)%r!==0n)g0.notDivisibleR=width;
  else {
   const w=r-1n;Z=w*c.Q-c.P;
   if(Z===0n)g0.zeroZ=width;
   else {
    zBits=bits(Z<0n?-Z:Z);
    check(Z%r===0n&&zBits<=c.zcap,'independent coefficient bound after group congruence');
    peakZ=Math.max(peakZ,n(zBits));
    const cap=max(D-1n,min(end,1n+(zBits-1n)/(rb-1n)));g0.bit=n(end-cap);
    if(D<=cap){
     valuation=1n;let z0=Z/r;
     while(valuation<cap-1n&&z0%r===0n){z0/=r;valuation++;}
     const possible=max(D-1n,min(cap,valuation+1n));g0.aboveValuation=n(cap-possible);
     for(let B=D;B<=possible;B++){
      guard();const d=B-1n;
      check(d+1n<20000n,'strict actual trial exponent cap');
      const Y=r**d,yb=bits(Y);
      check(yb<=c.pb&&Z%Y===0n,'actual trial power guard');
      peakPow=Math.max(peakPow,n(yb));
      const [hr,sr,ur]=local(r,d),direct=c.P*hr+c.Q*sr-c.Wp*ur,scaled=(r*Y-1n)*Z-w*B*Y*(w*c.Wp-r*c.P);
      const row=[n(c.u),n(c.e),n(c.v),n(c.f),n(r),n(d),String(direct),String(scaled)];
      stdout({residual:row});
      check(scaled===w*w*direct,'dual exact residual mismatch '+JSON.stringify(row));
      check(direct!==0n,'exact potential witness '+JSON.stringify(row));rays.push(row);g0.different++;comparisons++;
     }
    }
   }
  }
  check(Object.values(g0).reduce((a,b)=>a+b,0)===width,'complete exact group accounting');
  for(const k of Object.keys(g0))gates[k]+=g0[k];
  const line=[c.i,c.u,c.e,c.v,c.f,D,end,r,factor,Z,zBits,valuation,...Object.values(g0)].join(',')+'\n';
  ray.update(line);localHash.update(line);D=end+1n;
 }
 check(ct===c.slots,'complete exact column');
 byCol.update([c.i,ct,cc,localHash.digest('hex')].join(',')+'\n');
}
check(slots===plan.slots&&Object.values(gates).reduce((a,b)=>a+b,0)===slots&&comparisons===gates.different,'complete exact pilot accounting');
const receipt={model,modelDigest,slots,runs,gates,comparisons,peakZ,peakPow,actualExponent:n(actual),rayDigest:ray.digest('hex'),
 columnDigest:byCol.digest('hex'),residualDigest:sha(rays.map(x=>JSON.stringify(x)+'\n').join(''))};
const exactDigest=sha(JSON.stringify(receipt)+'\n');
guard();stdout({...receipt,exactDigest,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start});
