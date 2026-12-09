'use strict';
// Exact v2=36: only q263 block 21 / packet 1, prior ordinal 1611 physically omitted.
const fs=require('node:fs'),crypto=require('node:crypto');
const PIN={"block":21,"packet":1,"lo":1600,"hi":1680,"omit":1611,"nOrig":23167,"shaOrig":"8ea4f9fca351150a65575a710af38f4374387d871039993393c86e5756f7bfc9","rowOrig":"8a2e25efd7ab91b3900ba563fbd265703f395cb39bb9b5d41ad891845ada0f98","nModel":1054,"shaModel":"e623b291e82f4b30bce1e58b99dc45ea09eafb56dcb1063c1aefd5dfa9c6433f","nOwners":7156,"shaOwners":"469f479e39200dca264162eba90905873c029e0d89b1c46a527a803611cfe82f","supports":79,"windows":28,"slots":259,"emptySupports":68,"secondCap":362,"actualPowerCap":844};
const a=process.argv.slice(2),mode=a[0],block=PIN.block,packet=PIN.packet,
 start=Date.now(),CAP=20000n,A=37n,t=1n<<A,G=36n*t+1n,J=t-1n;
const GATES=['oneZero','oppositeSign','shiftTooSmall','outsideOwner','valuationBit','valuationSlope','notDivisiblePrime','notDivisible','different'];
let phase={kind:'initial'},powerMax=0n;
function fail(code,why,detail){const e=Error(why);e.code=code;e.detail=detail;throw e;}
function check(ok,why){if(!ok)fail('invariant',why);}
function guard(){if(Date.now()-start>=44000||process.resourceUsage().maxRSS>153600)fail('resourceGuard','strict clock or RSS guard');}
const Jline=x=>JSON.stringify(x)+'\n';
const hash=x=>crypto.createHash('sha256').update(x).digest('hex');
const rowHash=x=>hash(x.map(Jline).join(''));
const max=(a,b)=>a>b?a:b,abs=a=>a<0n?-a:a;
function bits(x){check(x>=0n,'nonnegative bit length required');return x===0n?0n:BigInt(x.toString(2).length);}
function num(x){const n=Number(x);check(Number.isSafeInteger(n)&&BigInt(n)===x,'exact safe conversion');return n;}
function same(a,b){return JSON.stringify(a)===JSON.stringify(b);}
function zeros(){return Object.fromEntries(GATES.map(g=>[g,0]));}
function local(v,e){
 check(v>=43n&&e>=1n&&e+1n<CAP&&e+1n<=BigInt(PIN.actualPowerCap),'guard before every actual prime power');
 powerMax=max(powerMax,e+1n);
 const y=v**e,w=v-1n,U=(e+1n)*y,S=(v*y-1n)/w;
 return [(v*U-S)/w,S,U,y];
}
function inputs(){
 check(a.length===1&&(mode==='preflight'||mode==='exact'),'only q263 block21/1 with immutable owner input');
 const {lo,hi,nOrig:oldBytes,shaOrig:oldSHA,rowOrig:oldRows,nModel:modelBytes,shaModel:modelSHA,nOwners:ownerBytes,shaOwners:ownerRawSHA}=PIN;
 const limit=oldBytes+modelBytes+ownerBytes;
 const buf=Buffer.alloc(limit+1);let used=0,sz;
 while((sz=fs.readSync(0,buf,used,buf.length-used,null))>0){
  used+=sz;check(used<=limit,'bounded raw input bytes');guard();
 }
 check(used===limit,'exact three pinned immutable input lengths');
 const old=buf.subarray(0,oldBytes),model=buf.subarray(oldBytes,oldBytes+modelBytes),owners=buf.subarray(oldBytes+modelBytes,used);
 check(hash(old)===oldSHA&&hash(model)===modelSHA&&hash(owners)===ownerRawSHA,'whole immutable input bytes before parsing');
 return {old:JSON.parse(old),model:JSON.parse(model),owners:JSON.parse(owners),lo,hi,oldSHA,oldRows,modelSHA,ownerRawSHA};
}
function planOnly(){
 phase={kind:'ownerPreflight'};
 const x=inputs(),{old,model,owners,lo,hi,oldSHA,oldRows,modelSHA,ownerRawSHA}=x;
 const p=model.packets[packet-1];
 check(old.selector==='negative263'&&old.block===block&&old.item.lo===lo&&old.item.hi===hi&&old.item.rowDigest===oldRows&&
  rowHash(old.rows)===oldRows&&model.block===block&&model.blockSHA===oldSHA&&model.packets.length===1&&
  p&&p.k===packet&&p.lo===lo&&p.hi===hi&&p.counts.slots===PIN.slots&&p.counts.windows===PIN.windows&&p.supports===PIN.supports&&
  p.zeroSlots===PIN.emptySupports&&same(p.skip,[PIN.omit]),'only the frozen q263 smallest original anchor scope');
 const entries=[];
 for(let i=p.lo;i<p.hi;i++){
  const b=old.rows[i-lo];
  if(i===PIN.omit){
   check(same(b.V,[43,263,14173])&&b.windows===1&&b.slots===1&&b.first===61&&b.highFloors===61,
    'physical omission of the exact prior ordinal before owner arithmetic');
   continue;
  }
  check(b.V[0]===43&&b.V[1]===263&&b.V[2]>263&&b.V[2]<=16964&&b.V[2]!==14173,'only retained exact q263 original rows');
  entries.push({ordinal:i,bounds:b});
 }
 check(rowHash(entries)===p.rowsSHA&&entries.length===p.supports&&owners.block===block&&owners.packet===packet&&
  !owners.analyticOnly&&owners.rowsSHA===p.rowsSHA&&owners.ownerSHA===p.ownerSHA&&owners.signedForecastSHA===p.signedForecastSHA&&
  owners.plans.length===entries.length,'full original packet and owner registration');
 check(rowHash(owners.plans.map(({ordinal,V,owners})=>({ordinal,V,owners})))===p.ownerSHA&&
  rowHash(owners.plans.map(({ordinal,V,forecasts})=>({ordinal,V,forecasts})))===p.signedForecastSHA,'complete owner/forecast row digests');
 const plans=[],arithmetic=[];let slots=0,windows=0,emptySupports=0;const allMax=[0,0,0,0,0];
 for(const [index,entry] of entries.entries()){
  const {ordinal,bounds:b}=entry,pl=owners.plans[index],{V,owners:ows,forecasts}=pl;
  phase={kind:'ownerPreflight',ordinal};
  check(ordinal===pl.ordinal&&same(V,b.V)&&ows.length===b.windows&&forecasts.length===ows.length,'exact owned coordinates and extent');
  const out=[],prefix=new Map(),by=new Map(),forecastMax=[0,0,0,0,0];let n=0;
  for(const [k0,owner] of ows.entries()){
   guard();
   const [i,e,j,u,lo,hi,k,v,last,Zub,oldPower]=owner;
   check(owner.length===11&&owner.every(Number.isSafeInteger)&&[i,j,k].slice().sort().join(',')==='0,1,2'&&
    u===V[j]&&v===V[k]&&1<=e&&1<=lo&&lo<hi&&hi<=PIN.secondCap&&1<=last&&last<Zub&&Zub<=b.zMax&&oldPower<=b.powerBits,'guarded owner ranges');
   const key=[i,e,j].join(','),end=by.get(key);
   check(end===undefined||end<=lo,'disjoint half-open interval');by.set(key,hi);
   const fk=[i,e].join(',');
   if(!prefix.has(fk)){
    const [h,s,U]=local(BigInt(V[i]),BigInt(e));prefix.set(fk,[G*h,J*s,A*t*U]);
   }
   const [H,S,W]=prefix.get(fk),vb=BigInt(v),ub=BigInt(u),w=vb-1n,F=BigInt(hi)-1n;
   const z=bits(2n*max(w*S,H*(F+1n)))+F*bits(ub),th=bits(max(W*w,2n*vb*H)*(F+1n))+F*bits(ub);
   const d=(z-1n)/(bits(vb)-1n),y=d*bits(vb),ly=(d+1n)*bits(vb),res=1n+max(ly+z,bits(w*(d+1n))+y+th);
   const f=[d,y,ly,th,res].map(num);
   check(z===BigInt(Zub)&&(z-1n)*bits(vb)===BigInt(oldPower)&&d+1n<CAP&&d+1n<=BigInt(PIN.actualPowerCap)&&same(f,forecasts[k0]),'all fixed signed bound forecasts rebuilt before terminal');
   f.forEach((v,i)=>{forecastMax[i]=Math.max(forecastMax[i],v);allMax[i]=Math.max(allMax[i],v);});
   n+=hi-lo;out.push({owner,H,S,W,w,vb,ub,z,th,d,y,ly,res});
  }
  check(n===b.slots,'authenticated per-support window widths');
  const modelRow={ordinal,V,windows:out.length,slots:n,forecastMax};
  arithmetic.push(modelRow);plans.push({out,modelRow});slots+=n;windows+=out.length;emptySupports+=+(n===0);
 }
 check(slots===PIN.slots&&slots===259&&windows===PIN.windows&&emptySupports===PIN.emptySupports&&
  same(allMax,[p.maxRetainedD,p.maxRetainedPowerBits,p.maxLocalLastPowerBits,p.maxThetaBits,p.maxScaledResidualBits]),'complete packet owner/slot/signed commitments');
 return {plans,model:{block,packet,lo:p.lo,hi:p.hi,skip:p.skip,supports:p.supports,emptySupports,windows,slots,
  originalSHA:oldSHA,modelSHA,ownersRawSHA:ownerRawSHA,rowsSHA:p.rowsSHA,ownerSHA:p.ownerSHA,signedForecastSHA:p.signedForecastSHA,
  forecastMax:allMax,arithmeticSHA:rowHash(arithmetic)},arithmetic};
}
function exactSupport(out,receipt){
 const stat={counts:zeros(),entered:0,comparisonOriginal:0,comparisonScaled:0,confirmed:0,largestZ:0,largestTheta:0,
   largestTestExponent:0,largestTestPowerBits:0,largestLocalLastPowerBits:0,largestScaledResidual:0};
 const rays=crypto.createHash('sha256'),windows=crypto.createHash('sha256'),residualRows=[];
 for(const [ix,rec] of out.entries()){
  const {owner,H,S,W,w,vb,ub,z,th,d:capD,y:capY,ly:capLY,res:capR}=rec;
  const [i,e,j,u,lo,hi,k,v,last]=owner,windowGates=zeros();
  for(let f=lo;f<hi;f++){
   phase={kind:'terminal',ordinal:receipt.ordinal,owner:ix,f};guard();
   check(++stat.entered<=receipt.slots,'pinned aggregate slot limit');
   const [h2,s2,U2]=local(ub,BigInt(f)),P=H*h2,Q=S*s2,WW=W*U2;
   const Z=w*Q-P,Theta=w*WW-vb*P,zb=bits(abs(Z)),thb=bits(abs(Theta));
   if(zb>z||thb>th||(Z===0n&&Theta===0n)) fail('signedCoefficients','guarded coefficients or both-zero invariant',{
     ordinal:receipt.ordinal,V:receipt.V,ix,i,e,j,u,f,v,Z:String(Z),Theta:String(Theta),ZBound:num(z),thetaBound:num(th)});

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
     check(d<=capD&&d+1n<CAP&&d+1n<=BigInt(PIN.actualPowerCap),'strict last exponent before materialization');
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
      direct=String(R);scaled=String(U);
      const full=[receipt.ordinal,receipt.V,ix,i,e,j,u,f,v,num(d),direct,scaled];
      const exponentVector=[0,0,0];exponentVector[i]=e;exponentVector[j]=f;exponentVector[k]=num(d);
      if(w*w*R!==U||bits(abs(U))>capR)fail('signedResidualDisagreement','dual signed residual or bit guard',{
        row:full,exponentVector,original:direct,scaled,scaledBound:num(capR)});

      stat.comparisonOriginal++;stat.comparisonScaled++;
      stat.largestScaledResidual=Math.max(stat.largestScaledResidual,num(bits(abs(U))));
      residualRows.push(full);
      if(R===0n)fail('verifiedEquality','both original and scaled zero; stop',{
        row:full,exponentVector,original:direct,scaled});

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
 return {stat,raySHA:rays.digest('hex'),windowGateSHA:windows.digest('hex'),residualRows};
}

function main(){
 const {plans,model,arithmetic}=planOnly();let receipt={...model};
 if(mode==='preflight') Object.assign(receipt,{terminalTests:0,arithmetic});
 else{
  const totals=zeros(),perSupport=[],residualRows=[];let entered=0;
  for(const {out,modelRow} of plans){
   const {stat,raySHA,windowGateSHA,residualRows:rs}=exactSupport(out,modelRow);
   for(const g of GATES)totals[g]+=stat.counts[g];
   entered+=stat.entered;
   check(entered<=model.slots,'immutable packet total while advancing');
   residualRows.push(...rs);
   perSupport.push({...modelRow,stat,raySHA,windowGateSHA});
  }
  check(entered===model.slots&&entered===Object.values(totals).reduce((a,b)=>a+b,0)&&totals.different===residualRows.length,'complete exact packet counts');
  Object.assign(receipt,{entered,gates:totals,signedRows:residualRows.length,residualRows,perSupportSHA:rowHash(perSupport),perSupport});
 }
 phase={kind:'result'};guard();
 fs.writeFileSync(1,Jline({mode,receipt,digest:hash(Jline(receipt)),powerMax:num(powerMax)}));
 fs.writeFileSync(2,Jline({mode,block,packet,elapsedMs:Date.now()-start,rssKiB:process.resourceUsage().maxRSS}));
}
try{main();}
catch(e){
 fs.writeFileSync(2,Jline({kind:'stopped',mode,block,packet,phase,reason:e.code??'malformed',error:String(e.message??e),detail:e.detail??null}));
 process.exitCode=1;
}
