'use strict';
// A245212 exact v2=36, q269: isolated block 6 / packet 13, ordinal 479 only.
const fs=require('node:fs'),crypto=require('node:crypto');
const PIN={"block":6,"packet":13,"ordinal":479,"V":[43,269,3877],"originalSHA":"f76cfe197558c0780e4cc44ecdf562406c0b894d5529400f50efefa99099471d","originalBytes":23974,"originalRowsSHA":"9b1c85f4909040cbf4df2ad587bec607025a846ea89dbc01e12a7dbd224a4bdc","modelSHA":"cb477609bc74d89d0dcc0819bd655f0bfe191bdd863521387505f92802b88744","modelBytes":8700,"ownersBytes":8320,"ownersRawSHA":"5c44373f29b7cf88c5fe900134a0da97a7cd5eb12ea4c5564ce338cec78874b9","packetRecord":{"k":13,"lo":479,"hi":480,"skip":[],"supports":1,"first":[43,269,3877],"last":[43,269,3877],"counts":{"first":94,"honly":0,"highFloors":0,"retiredWindows":3,"retiredSlots":268,"windows":122,"slots":9004},"zeroSlots":0,"maxZ":5152,"maxPower":61812,"maxAxisFloor":209,"maxRetainedD":489,"maxRetainedPowerBits":5616,"maxLocalLastPowerBits":5628,"maxThetaBits":5164,"maxScaledResidualBits":10802,"rowsSHA":"061adbff6622dfb7553038149361bd08caca7fe775b2de0856c40ca2d86d4bc4","ownerSHA":"6df41234970d555bf036d9ab54ed0e4fdd71dfb5332c8f7637af76b90b6c3483","signedForecastSHA":"fe6823660fb41b31a04c68de4240e2cbbdba93386fac7a2d44bcaab317b37ea0"}};
const a=process.argv.slice(2),mode=a[0],start=Date.now(),CAP=20000n,A=37n,t=1n<<A,G=36n*t+1n,J=t-1n;
const GATES=['oneZero','oppositeSign','shiftTooSmall','outsideOwner','valuationBit','valuationSlope','notDivisiblePrime','notDivisible','different'];
function check(ok,why){if(!ok)throw Error(why);}
function guard(){check(Date.now()-start<44000,'strict clock guard');check(process.resourceUsage().maxRSS<=153600,'strict RSS guard');}
const Jline=x=>JSON.stringify(x)+'\n';
const hash=x=>crypto.createHash('sha256').update(x).digest('hex');
const rowHash=x=>hash(x.map(Jline).join(''));
const max=(a,b)=>a>b?a:b,abs=a=>a<0n?-a:a;
function bits(x){check(x>=0n,'nonnegative bit length required');return x===0n?0n:BigInt(x.toString(2).length);}
function num(x){const n=Number(x);check(Number.isSafeInteger(n)&&BigInt(n)===x,'exact safe conversion');return n;}
function same(a,b){return JSON.stringify(a)===JSON.stringify(b);}
function zeros(){return Object.fromEntries(GATES.map(g=>[g,0]));}
check(a.length===1&&(mode==='preflight'||mode==='exact'),'this worker accepts only preflight/exact for pinned q269 block 6 packet 13');
let powerMax=0n;
function local(v,e){
 check(v>=43n&&e>=1n&&e+1n<CAP,'strict bound before every prime power');
 powerMax=max(powerMax,e+1n);
 const y=v**e,w=v-1n,U=(e+1n)*y,S=(v*y-1n)/w;
 return [(v*U-S)/w,S,U,y];
}
function readInput(){
 const limit=PIN.originalBytes+PIN.modelBytes+PIN.ownersBytes;
 const buf=Buffer.alloc(limit+1);
 let used=0,sz;
 while((sz=fs.readSync(0,buf,used,buf.length-used,null))>0){
  used+=sz;check(used<=limit,'bounded raw input');guard();
 }
 check(used===limit,'exact three pinned immutable input lengths');
 const original=buf.subarray(0,PIN.originalBytes),model=buf.subarray(PIN.originalBytes,PIN.originalBytes+PIN.modelBytes),owners=buf.subarray(PIN.originalBytes+PIN.modelBytes,used);
 check(hash(original)===PIN.originalSHA&&hash(model)===PIN.modelSHA&&hash(owners)===PIN.ownersRawSHA,'immutable whole input digests before parse');
 return [original,model,owners].map(x=>JSON.parse(x));
}
function planOnly(){
 const [old,model,exported]=readInput();
 const p=model.packets[PIN.packet-1],b=old.rows[PIN.ordinal-old.item.lo];
 check(old.selector==='negative269'&&old.block===PIN.block&&old.item.lo===400&&old.item.hi===480&&old.item.rowDigest===PIN.originalRowsSHA&&
  rowHash(old.rows)===PIN.originalRowsSHA&&model.block===PIN.block&&model.blockSHA===PIN.originalSHA&&same(model.excluded,[])&&
  same(b.V,PIN.V)&&b.slots===9004&&b.windows===122&&PIN.ordinal!==766,'whole anchored arithmetic block and exact untested ordinal');
 check(same(p,PIN.packetRecord)&&p.lo===PIN.ordinal&&p.hi===PIN.ordinal+1&&p.supports===1&&p.skip.length===0&&p.maxZ===b.zMax&&
  p.maxPower===b.powerBits&&p.rowsSHA===rowHash([{ordinal:PIN.ordinal,bounds:b}]),'exact immutable packet and original anchor');
 check(exported.block===PIN.block&&exported.packet===PIN.packet&&!exported.analyticOnly&&exported.rowsSHA===p.rowsSHA&&
  exported.ownerSHA===p.ownerSHA&&exported.signedForecastSHA===p.signedForecastSHA&&exported.plans.length===1,'one authenticated owner packet');
 const plan=exported.plans[0],{ordinal,V,owners,forecasts}=plan;
 check(ordinal===PIN.ordinal&&same(V,PIN.V)&&owners.length===p.counts.windows&&forecasts.length===owners.length&&
   rowHash([{ordinal,V,owners}])===p.ownerSHA&&rowHash([{ordinal,V,forecasts}])===p.signedForecastSHA,'complete owner and signed forecast digests');
 const out=[],prefix=new Map(),by=new Map();let slots=0;const forecastMax=[0,0,0,0,0];
 for(const [index,owner] of owners.entries()){
  guard();
  const [i,e,j,u,lo,hi,k,v,last,Zub,oldPower]=owner;
  check(owner.length===11&&owner.every(Number.isSafeInteger)&&[i,j,k].slice().sort().join(',')==='0,1,2'&&u===V[j]&&v===V[k]&&
   1<=e&&1<=lo&&hi>lo&&BigInt(hi)<CAP&&1<=last&&last<Zub&&Zub<=p.maxZ&&oldPower<=p.maxPower,'guarded rank/owner ranges');
  const key=[i,e,j].join(','),oldEnd=by.get(key);
  check(oldEnd===undefined||oldEnd<=lo,'disjoint half-open owner intervals');by.set(key,hi);
  const fixKey=[i,e].join(',');
  if(!prefix.has(fixKey)){
   const [h,s,U]=local(BigInt(V[i]),BigInt(e));prefix.set(fixKey,[G*h,J*s,A*t*U]);
  }
  const [H,S,W]=prefix.get(fixKey), vb=BigInt(v),ub=BigInt(u),w=vb-1n,F=BigInt(hi)-1n;
  const z=bits(2n*max(w*S,H*(F+1n)))+F*bits(ub);
  const th=bits(max(W*w,2n*vb*H)*(F+1n))+F*bits(ub);
  const d=(z-1n)/(bits(vb)-1n),y=d*bits(vb),ly=(d+1n)*bits(vb);
  const res=1n+max(ly+z,bits(w*(d+1n))+y+th);
  const forecast=[d,y,ly,th,res].map(num);
  check(z===BigInt(Zub)&&(z-1n)*bits(vb)===BigInt(oldPower)&&d+1n<CAP&&same(forecast,forecasts[index]),'independently rebuilt exact immutable bit budget');
  forecast.forEach((x,i)=>{forecastMax[i]=Math.max(forecastMax[i],x);});
  slots+=hi-lo;out.push({owner,H,S,W,w,vb,ub,z,th,d,y,ly,res});
 }
 check(slots===p.counts.slots&&slots===9004&&out.length===122&&same(forecastMax,[p.maxRetainedD,p.maxRetainedPowerBits,p.maxLocalLastPowerBits,
  p.maxThetaBits,p.maxScaledResidualBits]),'full owner/slot/resource commitment before any second exponent');
 return {out,receipt:{block:PIN.block,packet:PIN.packet,ordinal:PIN.ordinal,V:PIN.V,originalSHA:PIN.originalSHA,modelSHA:PIN.modelSHA,
   ownersRawSHA:PIN.ownersRawSHA,rowsSHA:p.rowsSHA,ownerSHA:p.ownerSHA,signedForecastSHA:p.signedForecastSHA,windows:out.length,slots,forecastMax}};
}
function exactPacket(out,receipt){
 const stat={counts:zeros(),entered:0,comparisonOriginal:0,comparisonScaled:0,confirmed:0,largestZ:0,largestTheta:0,
   largestTestExponent:0,largestTestPowerBits:0,largestLocalLastPowerBits:0,largestScaledResidual:0};
 const rays=crypto.createHash('sha256'),windows=crypto.createHash('sha256'),residualRows=[];
 for(const [ix,rec] of out.entries()){
  const {owner,H,S,W,w,vb,ub,z,th,d:capD,y:capY,ly:capLY,res:capR}=rec;
  const [i,e,j,u,lo,hi,k,v,last]=owner,windowGates=zeros();
  for(let f=lo;f<hi;f++){
   guard();
   check(++stat.entered<=receipt.slots,'pinned aggregate slot limit');
   const [h2,s2,U2]=local(ub,BigInt(f)),P=H*h2,Q=S*s2,WW=W*U2;
   const Z=w*Q-P,Theta=w*WW-vb*P,zb=bits(abs(Z)),thb=bits(abs(Theta));
   check(zb<=z&&thb<=th&&(Z!==0n||Theta!==0n),'guarded signed coefficients and both-zero invariant');
   stat.largestZ=Math.max(stat.largestZ,num(zb));stat.largestTheta=Math.max(stat.largestTheta,num(thb));
   let B=0n,direct='',scaled='',gate;
   if(Z===0n||Theta===0n)gate='oneZero';
   else if((Z>0n)!==(Theta>0n))gate='oppositeSign';
   else{
    B=vb*Z/(w*Theta);
    const d=B-1n;
    if(B<2n)gate='shiftTooSmall';
    else if(d<BigInt(last))gate='outsideOwner';
    else if(d>=zb)gate='valuationBit';
    else if((bits(vb)-1n)*d>=zb)gate='valuationSlope';
    else if(Z%vb!==0n)gate='notDivisiblePrime';
    else{
     check(d<=capD&&d+1n<CAP,'strict last exponent before materialization');
     powerMax=max(powerMax,d);
     const Y=vb**d,Yb=bits(Y);
     check(Yb<=capY,'guarded last power bits');
     stat.largestTestExponent=Math.max(stat.largestTestExponent,num(d));
     stat.largestTestPowerBits=Math.max(stat.largestTestPowerBits,num(Yb));
     if(Z%Y!==0n)gate='notDivisible';
     else{
      const [h3,s3,U3,Y3]=local(vb,d);
      const lbits=bits(vb*Y3);
      check(Y===Y3&&lbits<=capLY,'guarded inclusive local last power bits');
      stat.largestLocalLastPowerBits=Math.max(stat.largestLocalLastPowerBits,num(lbits));
      const R=P*h3+Q*s3-WW*U3,U=(vb*Y-1n)*Z-w*B*Y*Theta;
      check(w*w*R===U&&bits(abs(U))<=capR,'dual signed residual agreement and bit guard');
      direct=String(R);scaled=String(U);
      stat.comparisonOriginal++;stat.comparisonScaled++;
      stat.largestScaledResidual=Math.max(stat.largestScaledResidual,num(bits(abs(U))));
      const full=[PIN.ordinal,PIN.V,ix,i,e,j,u,f,v,num(d),direct,scaled];
      residualRows.push(full);
      if(R===0n){
       fs.writeFileSync(2,Jline({verifiedEquality:full}));
       throw Error('verified equality: stop after both original and scaled zero residuals');
      }
      gate='different';
     }
    }
   }
   check(Object.hasOwn(stat.counts,gate),'complete terminal gate partition');
   stat.counts[gate]++;windowGates[gate]++;
   rays.update([ix,i,e,j,u,f,v,Z,Theta,B,gate,direct,scaled].join(',')+'\n');
  }
  check(Object.values(windowGates).reduce((a,b)=>a+b,0)===hi-lo,'per-owner full interval accounting');
  windows.update(Jline({owner,gates:windowGates}));
 }
 check(stat.entered===receipt.slots&&Object.values(stat.counts).reduce((a,b)=>a+b,0)===stat.entered&&
  stat.comparisonOriginal===stat.comparisonScaled&&stat.comparisonOriginal===stat.counts.different&&stat.counts.different===residualRows.length,
  'full terminal auditable gate count');
 Object.assign(receipt,{stat,raySHA:rays.digest('hex'),windowGateSHA:windows.digest('hex'),residualRows});
}
const {out,receipt}=planOnly();
if(mode==='exact')exactPacket(out,receipt);
else receipt.terminalTests=0;
guard();fs.writeFileSync(1,Jline({mode,receipt,digest:hash(Jline(receipt)),powerMax:num(powerMax)}));
fs.writeFileSync(2,Jline({mode,elapsedMs:Date.now()-start,rssKiB:process.resourceUsage().maxRSS}));
