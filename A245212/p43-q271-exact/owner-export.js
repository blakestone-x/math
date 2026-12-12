'use strict';
// A245212 exact v2=36, p43 q271 negative-near remainder only; pilot ordinal 649 excluded.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=16964, maxExponent=20000n;

const argv=process.argv.slice(2),mode=argv[0],blockNo=Number(argv[1]),packetNo=Number(argv[2]);
const ORIGIN=[{"lo":0,"hi":80,"bytes":22711,"sha":"d49fa79d1665d384ca2f89978e159656f3fbc3f2a0d059fb67a1666ac39b5b68","rowDigest":"a57767dae0e863bc49ac830b9d5abc3a0a78f46753def2f63db40098e4c7f2a8"},{"lo":80,"hi":160,"bytes":23038,"sha":"e08d06b7f368570c1257ea9fef7ac1a9663a3229aa0165ce5206f85b3e400329","rowDigest":"fdce5c07e1f718d95173ad13138a0cfdf90b1b9836127370e640422ffba72659"},{"lo":160,"hi":240,"bytes":23507,"sha":"682340e02808fb98d44c20fc3f936e1f6d993053be602415180040470a686571","rowDigest":"b043f9f738613936e1c4a276f9ef16dd26e443e9cc49b8588d3adf8852bb172e"},{"lo":240,"hi":320,"bytes":23824,"sha":"4839358ed5e168660d0bfa63117d48d1f68316a06b9d964091e9cff1ba1a04f9","rowDigest":"b2f770a12a67c5e99b1a96460bbd44db2d657fb606328e76218f436ef14b4bb2"},{"lo":320,"hi":400,"bytes":23970,"sha":"02ce969d25b306719a5c87dadcff1484ff699cf9e76c0f97baa0d9dc924c1406","rowDigest":"f0ccf5f6f7ef52fffc75f3e1496024d26833a5618954fa9bcef703cef95c13e9"},{"lo":400,"hi":480,"bytes":23918,"sha":"4af83cc3a292f37a6a8f07611b28c6edaa43790514d121ddb9f88fdab3727fac","rowDigest":"e52c26fa611435d57ec9361bb6728af675cc6d1ac7b650ecc3895400f19452e0"},{"lo":480,"hi":560,"bytes":23790,"sha":"d6921dfb1603a02f0bc17317883a9105314d1aea7e293bf2d850a6b393dce5c5","rowDigest":"1704738f81490d264eb72779330e14ff2d427eec26bb981c5275085e2558a611"},{"lo":560,"hi":640,"bytes":23708,"sha":"08aa39a83d247ef8baff7ea3878b3560bf372082c5cb76f218f2dc95d9096ef2","rowDigest":"a77c5ba32172e4d608a84e2b0b99495d4bf4c39709424df7bf01694ce4284a9f"},{"lo":640,"hi":707,"bytes":19455,"sha":"51c20efc7ed23c1d91c310c76edec52149ec959ac4305644ad34076ac6503b9c","rowDigest":"735142286ae24c91274b3d6aa6eced4ccea1a3e5906c16f98b164bd0af248df6"}];
const PILOT=649, MAX_ROWS=80, MAX_WINDOWS=3000, MAX_SLOTS=55000;
const PRE_MODEL_SHA=["a1cc4e82d9bc68dc0d0c562b69abdb775409ba60e35465e52ac693dcb3dbef2d","2ae488bf680646d79b6b7f2c381e8ffd24696b9c71b6deacb94e562767d42b77","8073e657edeca7e77a8ff671f9e8d9ea443f1966b4e7cbc0b0c91dd9bb22745b","aef8d2c1883294f215755578ca232ab72e3f115ed28769260532b809121a4714","c6d90bd656c98ce44cbbe83e81e37e5d820026ec4b2a28d60281e29a00fb332e","216bbeb40c6ba98a04aab43cb85196961f988723111749b64922a17637a52e70","5651c3c161be38a8fcbb71cf6e9df5ad25d1877ac549fbec917a9af20cda444c","f2486f8a725416ca0904e564557ae0296a12810272646613d79bad4cdd02df48","753fdd435e0b67911c763bb1287baac5566f6088df30179c6159b408575d7de4"];
if(!/^[1-9]$/.test(argv[1]??'')||!(mode==='model'&&argv.length===2||
 mode==='exact'&&argv.length===3&&/^[1-9][0-9]?$/.test(argv[2]??'')))throw Error('scoped q271 block model or one authenticated exact remainder packet');
const origin=ORIGIN[blockNo-1],budget={"first":46996,"honly":278,"highFloors":3160,"retiredWindows":837,"retiredSlots":71362,"windows":57654,"slots":2624223,"zeroFirst":11,"zeroSlots":57,"maxZBits":6977,"maxPowerBits":83712,"maxPerSupportSlots":9598,"maxPerSupportWindows":175,"maxPairCap":321,"maxSecondCap":1069,"maxAxisFloor":1616692};
const started=Date.now(),crypto=require('node:crypto');
const check=(ok,why)=>{if(!ok)throw Error(why);};
const guard=()=>{check(Date.now()-started<44000,'wall guard');check(process.resourceUsage().maxRSS<=150*1024,'RSS guard');};
const ceil=(a,b)=>(a+b-1n)/b;
const min=(a,b)=>a<b?a:b;
const max=(a,b)=>a>b?a:b;
const num=z=>{const n=Number(z);check(Number.isSafeInteger(n)&&BigInt(n)===z,'arithmetic count conversion');return n;};
const bits=x=>{check(x>0n,'positive bit length');return BigInt(x.toString(2).length);};
let powerMax=0n;
function pow(x,e){
 check(e>=0n&&e<maxExponent,'materialized exponent cap');
 powerMax=max(powerMax,e);
 return x**e;
}
function loc(v,e){
 check(e>=1n,'local exponent');
 check(e+1n<maxExponent,'inclusive local prime-power cap before multiplication');
 const vPower=pow(v,e),U=(e+1n)*vPower,S=(v*vPower-1n)/(v-1n);
 powerMax=max(powerMax,e+1n);
 return [(v*U-S)/(v-1n),S,U];
}
const sieve=new Uint8Array(LIMIT+1),primes=[];
for(let p=2;p<=LIMIT;p++)if(!sieve[p]){
 primes.push(BigInt(p));for(let k=p*p;k<=LIMIT;k+=p)sieve[k]=1;
}
function vertexGaps(V){
 return [-1,0,1,2].map(i=>{
  let hn=G,sn=J,d=t;
  for(let j=0;j<3;j++){
   const v=V[j];
   if(i===j){hn*=v;sn=0n;d*=v-1n;}
   else{hn*=2n*v+1n;sn*=v+1n;d*=2n*v;}
  }
  return A*d-hn-sn;
 });
}
function rawNominalBound(V){
 const [p,q,r]=V,w=p-1n;
 check(p===43n&&q===271n&&p<q&&q<r&&r<=16964n&&V.every(v=>v>2n&&sieve[num(v)]===0),'exact authorized ordered primes');
 const B=A*w,delta=p-A,D=delta*q-B,N=B*(q-1n);
 check(delta>=4n&&D>0n&&p*(B+1n)<delta*t,'negative mixed nominal condition');
 check(delta*q<2n*(B+1n)&&B*(2n*q-1n)>=delta*q*q,'nominal ordered second bound');
 const theH=G*p*q, norm=A*t*w*(q-1n),d=t*D-p*q,R=(N-1n)/D;
 check(theH<norm&&theH*q>norm*(q-1n)&&theH*r>norm*(r-1n),'raw three strict support tests');
 check(d>0n&&d===norm-theH&&(N+1n)*p*q<t*D&&(N*t-1n)/d===N/D,'nominal last floor');
 const slack=N-D*r;
 check(R<=16964n&&R===5827n&&r<=R&&slack>0n&&vertexGaps(V).every(x=>x>0n),'fixed scope and four strict vertices');
 return {V,D,N,R,slack};
}
function axis(v,N,g,odd=false){
 const m=N/((v-1n)*g);let F=max(1n,m-1n);
 if(m>=2n){
  const bracket=N-(v-1n)*g*m;
  check(bracket>=0n&&(!odd||(bracket&1n)===1n),'axis integer bracket');
  if(bracket>0n&&(m>=bits(N)||pow(v,m)*bracket>=N))F=m;
 }
 return [m,F];
}
function prefixTop(V){
 const [p,,r]=V,w=p-1n,W=V.reduce((x,v)=>x*(v-1n),1n);
 const D1=t*W*(r-1n),D2=D1*(r-1n),D3=t*W*W;
 const K1=ceil(160n*D1,w),K2=ceil(80n*D2*K1,w);
 check(D3*K1*K2>=max(D1,D2*K1),'top constants dominate');
 for(let a=1n;a<=80n;a++)
  if(G*a*a>J*(r-1n)&&pow(p,a+1n)>16n*D3*K1*K2*(a+1n)**3n)return a;
 throw Error('top cut outside uniform v2=36 envelope');
}
function pairCut(Q,H,S,Den){
 const [q,r]=Q,W=(q-1n)*(r-1n),N=H*q*r,D=Den*W,g=N-A*D;
 check(g>0n,'one-axis necessary condition');
 const M1=D*(r-1n),M2=D*W,K=ceil(80n*M1,q-1n);
 check(M2*K>=M1,'pair constants dominate');
 let b=1n+2n*S*(r-1n)/H;
 for(const v of Q){
  const den=g*(v-1n);
  if(N%den===0n)b=max(b,N/den);
 }
 check(b<maxExponent,'symbolic pair starting cap');
 for(;b+1n<maxExponent;b++)if(pow(q,b+1n)>16n*M2*K*(b+1n))return b;
 throw Error('pair cap exceeds materialization guard');
}
function pickCut(W,N,g,floors,base,den){
 let best=W.map(()=>base);
 const width=a=>a.reduce((n,v,i)=>n+max(0n,v-floors[i]),0n);
 let bestSize=width(best);
 const accepts=c=>{
  let left=0n;
  const prod=c.reduce((s,v,i)=>s*W[i]*(v+1n),1n);
  for(let i=0;i<c.length;i++)left+=prod/(W[i]*(c[i]+1n));
  return N*left<=g*prod;
 };
 function offer(c){
  if(width(c)<bestSize&&c.every((e,i)=>e<=floors[i]||e<maxExponent)){check(accepts(c),'invalid harmonic cut');best=c;bestSize=width(c);}
 }
 function shares(weights,anchor=-1){
  const caps=weights.map((w,i)=>i===anchor?floors[i]:max(1n,ceil(den*N,g*W[i]*w)-1n));
  offer(caps);
 }
 if(W.length===3){
  for(let i=1n;i<den-1n;i++)for(let j=1n;i+j<den;j++)shares([i,j,den-i-j]);
 }else{
  for(let i=1n;i<den;i++)shares([i,den-i]);
  for(const i of [0,1]){
   const k=1-i,area=W[i]*(floors[i]+1n),remain=g*area-N;
   if(remain<=0n)continue;
   const a=floors.slice();
   a[k]=max(1n,ceil(N*area,remain*W[k])-1n);
   offer(a);
  }
 }
 return best;
}
function plan(row,Bd){
 const owners=[],records=[];
 const {V,N:N0,D:D0,R,slack}=row;
 const W=V.map(v=>v-1n),N=G*V.reduce((x,v)=>x*v,1n),g=t*slack+V.reduce((x,v)=>x*v,1n);
 check(g===N-A*t*W.reduce((x,v)=>x*v,1n),'native and symbolic gap');
 const axes=V.map(v=>axis(v,N,g,true)),F=axes.map(x=>x[1]),T=prefixTop(V);
 check(F.every(f=>f<=BigInt(budget.maxAxisFloor)),'frozen band symbolic-floor guard');
 const caps=pickCut(W,N,g,F,T,12n);
 let first=0n,honly=0n,windows=0n,slots=0n,zMax=0n,powerBits=0n,pairMax=0n,secondMax=0n,highFloors=0n,retiredWindows=0n,retiredSlots=0n;
 for(let i=0;i<3;i++){
  const ji=[0,1,2].filter(j=>j!==i),Q=ji.map(j=>V[j]);
  const minSecond=ji.map(j=>j<i?max(F[j],caps[j]):F[j]);
  for(let e=F[i];e<caps[i];e++){
   guard();first++;
   check(first<=240n,'per-support arithmetic first-slice guard');
   const [h,s,u]=loc(V[i],e),H=G*h,S=J*s,Den=t*u;
   function lowerAt(v,e0){
    if(e0<1024n)return loc(v,e0);
    highFloors++;
    // A strict rational lower bound for h_v(e0), with no v^e0.
    const C=e0+1n,w=v-1n;
    return [v*(w*C-1n),null,w*w*C];
   }
   const [h0,s0,u0]=lowerAt(Q[0],minSecond[0]),[h1,s1,u1]=lowerAt(Q[1],minSecond[1]);
   if(H*h0*h1>=A*Den*u0*u1){honly++;continue;}
   const ww=Q.map(q=>q-1n),N2=H*Q[0]*Q[1],gap=N2-A*Den*ww[0]*ww[1];
   check(gap>0n,'first-axis necessary condition on retained window');
   const base=pairCut(Q,H,S,Den);pairMax=max(pairMax,base);
   check(pairMax<=BigInt(budget.maxPairCap),'frozen band pair cap');
   const pairFloors=Q.map((v,j)=>{
    const sj=[s0,s1][j],hj=[h0,h1][j],l=minSecond[j];
    const slopes= sj===null? H*l>=S*ww[1-j] : H*hj>S*sj*ww[1-j];
    return slopes?max(l,axis(v,N2,gap)[1]):l;
   });
   const pairCaps=pickCut(ww,N2,gap,pairFloors,base,16n);
   for(let j=0;j<2;j++){
    const count=max(0n,pairCaps[j]-pairFloors[j]);
    if(count===0n)continue;
    const k=1-j,end=pairCaps[j]-1n;
    const qp=bits(Q[j]),upper=bits(2n*max(ww[k]*S,H*(end+1n)))+end*qp;
    const lastFloor=k<j?max(pairFloors[k],pairCaps[k]):pairFloors[k];
    if(lastFloor>=upper){retiredWindows++;retiredSlots+=count;continue;}
    check(end+1n<maxExponent,'strict prospective second-exponent guard');
    windows++;slots+=count;secondMax=max(secondMax,pairCaps[j]);
    zMax=max(zMax,upper);powerBits=max(powerBits,(upper-1n)*bits(Q[k]));
    const powerBound=(upper-1n)*bits(Q[k]);
    const owner=[i,e,ji[j],Q[j],pairFloors[j],pairCaps[j],ji[k],Q[k],lastFloor,upper,powerBound].map(BigInt).map(num);
    owners.push(owner);records.push({i,e,j,Q,H,S,Den,upper,powerBound,lastFloor,lo:pairFloors[j],hi:pairCaps[j]});
    check(windows<=BigInt(budget.maxPerSupportWindows)&&slots<=BigInt(budget.maxPerSupportSlots)&&zMax<=BigInt(budget.maxZBits)&&powerBits<=BigInt(budget.maxPowerBits)&&secondMax<=BigInt(budget.maxSecondCap),'frozen band per-support and window guards');
   }
  }
 }
 const bounds={V:V.map(num),nominal:[D0,N0,R,slack].map(num),gap:String(g),m:axes.map(x=>num(x[0])),F:F.map(num),T:num(T),caps:caps.map(num),
  first:num(first),honly:num(honly),windows:num(windows),slots:num(slots),zMax:num(zMax),powerBits:num(powerBits),pairMax:num(pairMax),secondMax:num(secondMax),highFloors:num(highFloors),retiredWindows:num(retiredWindows),retiredSlots:num(retiredSlots)};
 check(JSON.stringify(bounds)===JSON.stringify(Bd)&&owners.length===Bd.windows,'immutable selected arithmetic row and owner count');
 return {bounds,owners,records};
}

const GATES=['oneZero','oppositeSign','shiftTooSmall','outsideOwner','valuationBit','valuationSlope','notDivisiblePrime','notDivisible','different'];
function rayState(){
 return {hash:crypto.createHash('sha256'),counts:Object.fromEntries(GATES.map(k=>[k,0])),
  entered:0,comparisonOriginal:0,comparisonScaled:0,confirmed:0,largestZ:0,largestTestExponent:0,largestTestPowerBits:0};
}
function terminal(state,ownerIndex,i,e,j,f,Q,H,S,Den,Bd,zBound,powerBound,lastFloor,globalSecond,ordinal,residualRows){
 guard();
 check(++state.entered<=Bd.slots,'frozen per-support terminal quota');
 const u=Q[j],v=Q[1-j],w=v-1n;
 const [hs,ss,us]=loc(u,f),hh=H*hs,sy=S*ss,dy=Den*us;
 const z=w*sy-hh,theta=A*dy*w-v*hh;
 const ab=z<0n?-z:z;
 const zBits=z?bits(ab):0n;
 check(zBits<=zBound&&zBits<=BigInt(Bd.zMax),'frozen per-window and support terminal coefficient size');
 state.largestZ=Math.max(state.largestZ,num(zBits));
 let B=0n;
 function rec(g,original='',scaled=''){
  if(g!=='witness')state.counts[g]++;
  state.hash.update([ownerIndex,i,e,globalSecond,u,f,v,z,theta,B,g,original,scaled].join(',')+'\n');
 }
 check(z!==0n||theta!==0n,'both terminal coefficients vanished: unexpected candidate state');
 if(!z||!theta)return rec('oneZero');
 if((z>0n)!==(theta>0n))return rec('oppositeSign');
 B=(v*z)/(w*theta);
 if(B<2n)return rec('shiftTooSmall');
 if(B-1n<lastFloor)return rec('outsideOwner');
 if(B-1n>=zBits)return rec('valuationBit');
 const a=bits(v)-1n;
 if(a*(B-1n)>=zBits)return rec('valuationSlope');
 check(B-1n<=(zBound-1n)/a,'sharper necessary last-power cap');
 check(B<maxExponent&&B<=zBound&&B<=BigInt(Bd.zMax),'strict last exponent limit');
 if(z%v!==0n)return rec('notDivisiblePrime');
 const y=pow(v,B-1n),yBits=bits(y);
 check(yBits<=powerBound&&yBits<=BigInt(Bd.powerBits),'frozen per-window and support power size');
 state.largestTestExponent=Math.max(state.largestTestExponent,num(B-1n));
 state.largestTestPowerBits=Math.max(state.largestTestPowerBits,num(yBits));
 if(z%y!==0n)return rec('notDivisible');
 // Direct divisor-function form and independent signed ray residual.
 const [ht,st,ut]=loc(v,B-1n);
 state.comparisonOriginal++;const direct=hh*ht+sy*st-A*dy*ut;
 state.comparisonScaled++;const scaled=(v*y-1n)*z-w*B*y*theta;
 check(w*w*direct===scaled,'direct and scaled terminal forms disagree');
 residualRows.push([ordinal,Bd.V,ownerIndex,i,num(e),globalSecond,num(u),num(f),num(v),num(B-1n),String(direct),String(scaled)]);
 if(direct===0n){
  state.confirmed++;rec('witness',direct,scaled);
  throw Error('verified witness: '+JSON.stringify(residualRows.at(-1)));
 }
 return rec('different',direct,scaled);
}



const cryptoHash=s=>crypto.createHash('sha256').update(s).digest('hex');
const jline=x=>JSON.stringify(x)+'\n';
const hashRows=rs=>cryptoHash(rs.map(jline).join(''));
const sum=(rows,k)=>rows.reduce((a,r)=>{const b=a+r[k];check(Number.isSafeInteger(b),'exact aggregate');return b;},0);
const fields=['first','honly','highFloors','retiredWindows','retiredSlots','windows','slots'];
function rangeRows(block){
 const indexed=[];
 for(const [k,bounds] of block.rows.entries()){
  const ordinal=block.item.lo+k;
  if(ordinal===PILOT){
   check(blockNo===9&&bounds.V.join(',')==='43,271,5351'&&bounds.windows===4&&bounds.slots===50,'immutable omitted pilot row');
   continue; // never plan(), rawNominalBound(), or terminal arithmetic on it
  }
  check(bounds.V[0]===43&&bounds.V[1]===271&&bounds.V[2]!==5351&&bounds.V[2]<=5827,'exact q271 remainder coordinates');
  indexed.push({ordinal,bounds});
 }
 check(indexed.length===origin.hi-origin.lo-(blockNo===9?1:0),'exact source rows and one omission');
 return indexed;
}
function partition(indexed){
 const groups=[];let cur=[],w=0,s=0;
 function flush(){if(cur.length){groups.push(cur);cur=[];w=s=0;}}
 for(const entry of indexed){
  const row=entry.bounds;check(row.windows<=MAX_WINDOWS&&row.slots<=MAX_SLOTS,'individual packet support cap');
  if(cur.length>=MAX_ROWS||w+row.windows>MAX_WINDOWS||s+row.slots>MAX_SLOTS)flush();
  cur.push(entry);w+=row.windows;s+=row.slots;
 }
 flush();return groups;
}
function metrics(entries){
 const rows=entries.map(e=>e.bounds);
 return {counts:Object.fromEntries(fields.map(k=>[k,sum(rows,k)])),
   zeroSlots:rows.filter(r=>r.slots===0).length,
   maxZ:Math.max(...rows.map(r=>r.zMax)),
   maxPower:Math.max(...rows.map(r=>r.powerBits)),
   maxAxisFloor:Math.max(...rows.flatMap(r=>r.F))};
}
function packet(entries,k,allRows){
 const lo=entries[0].ordinal,hi=entries.at(-1).ordinal+1;
 const m=metrics(entries);
 check(entries.length<=MAX_ROWS&&m.counts.windows<=MAX_WINDOWS&&m.counts.slots<=MAX_SLOTS,'immutable packet limits');
 const plans=[];
 let maxRetainedD=0,maxRetainedPowerBits=0,maxLocalLastPowerBits=0;
 for(const {ordinal,bounds} of entries){
  check(ordinal!==PILOT,'prior pilot cannot own a model');
  const l=plan(rawNominalBound(bounds.V.map(BigInt)),bounds);
  for(const a of l.owners){
   const [,,,,,,,v,,u,oldPow]=a;
   const kV=bits(BigInt(v))-1n,d=(BigInt(u)-1n)/kV;
   const p=d*(kV+1n),lp=(d+1n)*(kV+1n);
   check(d+1n<maxExponent&&p<=BigInt(oldPow),'guarded improved future last-power forecast');
   maxRetainedD=Math.max(maxRetainedD,num(d));maxRetainedPowerBits=Math.max(maxRetainedPowerBits,num(p));
   maxLocalLastPowerBits=Math.max(maxLocalLastPowerBits,num(lp));
  }
  plans.push({ordinal,bounds,owners:l.owners,records:allRows?l.records:null});
 }
 const ownerSHA=hashRows(plans.map(({ordinal,bounds,owners})=>({ordinal,V:bounds.V,owners})));
 const rec={k,lo,hi,skip:lo<=PILOT&&PILOT<hi?[PILOT]:[],supports:entries.length,first:entries[0].bounds.V,last:entries.at(-1).bounds.V,
   ...m,maxRetainedD,maxRetainedPowerBits,maxLocalLastPowerBits,rowsSHA:hashRows(entries),ownerSHA};
 check(hi-lo===entries.length+rec.skip.length,'packet absolute ordinal span exact');
 return {rec,plans};
}
const fs=require('node:fs');
const cap=origin.bytes+26000;
const buf=Buffer.alloc(cap+1);let used=0,sz;
while((sz=fs.readSync(0,buf,used,buf.length-used,null))>0){used+=sz;check(used<=cap,'bounded authenticated inputs');guard();}
const original=buf.subarray(0,origin.bytes);
check(used>=origin.bytes&&cryptoHash(original)===origin.sha,'byte-authenticated original complete q271 block');
const block=JSON.parse(original);
check(block.selector==='negative271'&&block.block===blockNo&&block.item.lo===origin.lo&&block.item.hi===origin.hi&&
 block.rows.length===origin.hi-origin.lo&&block.item.rowDigest===origin.rowDigest&&hashRows(block.rows)===origin.rowDigest,'frozen ordered arithmetic block');
const indexed=rangeRows(block),groups=partition(indexed);
if(mode==='model'){
 check(used===origin.bytes,'model requires exactly the original block');
 const packets=groups.map((g,i)=>packet(g,i+1,false).rec);
 const m={block:blockNo,blockSHA:origin.sha,lo:origin.lo,hi:origin.hi,excluded: blockNo===9?[PILOT]:[],
  supports:indexed.length,...metrics(indexed),rowsSHA:hashRows(indexed),packets};
 const canonical=jline(m);
 check(Buffer.byteLength(canonical)<=26000,'review manifest size');
 if(PRE_MODEL_SHA)check(cryptoHash(canonical)===PRE_MODEL_SHA[blockNo-1],'canonical manifest pinned');
 guard();
 process.stdout.write(canonical);
 console.error(JSON.stringify({mode,block:blockNo,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started,powerMax:num(powerMax)}));
}else{
 const man=buf.subarray(origin.bytes,used);
 check(PRE_MODEL_SHA&&used>origin.bytes&&cryptoHash(man)===PRE_MODEL_SHA[blockNo-1],'authenticated predeclared block model required');
 const m=JSON.parse(man),pin=m.packets[packetNo-1];
 check(m.block===blockNo&&m.blockSHA===origin.sha&&m.rowsSHA===hashRows(indexed)&&m.packets.length===groups.length&&
  packetNo<=groups.length&&pin&&pin.k===packetNo&&pin.counts.slots>0,'only a nonempty bound remainder packet may run terminal');
 const {rec,plans}=packet(groups[packetNo-1],packetNo,true);
 check(JSON.stringify(rec)===JSON.stringify(pin),'exact predeclared owner/digest/caps before terminal loop');
 process.stdout.write(jline({block:blockNo,packet:packetNo,ownerSHA:rec.ownerSHA,plans:plans.map(({ordinal,bounds,owners})=>({ordinal,V:bounds.V,owners}))}));process.exit(0);
 const receiptGates=Object.fromEntries(GATES.map(g=>[g,0])),residualRows=[],perSupport=[];
 let entered=0,comparisons=0;
 for(const {ordinal,bounds,owners,records} of plans){
  check(ordinal!==PILOT,'unsigned prior-pilot arithmetic prohibited');
  const state=rayState(),windowGateHash=crypto.createHash('sha256');
  for(const [ix,r] of records.entries()){
   guard();
   const {i,e,j,Q,H,S,Den,upper,powerBound,lastFloor,lo,hi}=r;
   check(hi<maxExponent&&lastFloor<upper&&upper<maxExponent,'exact retained-window bounds');
   const before={...state.counts},old=state.entered;
   for(let f=lo;f<hi;f++)terminal(state,ix,i,e,j,f,Q,H,S,Den,bounds,upper,powerBound,lastFloor,owners[ix][2],ordinal,residualRows);
   const gates=Object.fromEntries(GATES.map(g=>[g,state.counts[g]-before[g]]));
   check(BigInt(state.entered-old)===hi-lo&&Object.values(gates).reduce((a,b)=>a+b,0)===num(hi-lo),'every owner slot exhausted exactly');
   windowGateHash.update(jline({owner:owners[ix],gates}));
  }
  check(state.entered===bounds.slots&&GATES.reduce((n,k)=>n+state.counts[k],0)===state.entered&&
    state.comparisonOriginal===state.counts.different&&state.comparisonScaled===state.comparisonOriginal&&state.confirmed===0,
    'exact support gate accounting');
  check(state.largestTestExponent<=rec.maxRetainedD&&state.largestTestPowerBits<=rec.maxRetainedPowerBits,'actual last powers obey pinned sharper ceilings');
  entered+=state.entered;comparisons+=state.comparisonOriginal;for(const g of GATES)receiptGates[g]+=state.counts[g];
  check(entered<=rec.counts.slots&&entered<=MAX_SLOTS&&residualRows.length===comparisons,'packet terminal gate/signed comparison caps');
  const {hash,...stats}=state;
  perSupport.push({ordinal,V:bounds.V,raySHA:hash.digest('hex'),windowGateSHA:windowGateHash.digest('hex'),stats});
 }
 check(entered===rec.counts.slots&&entered===Object.values(receiptGates).reduce((a,b)=>a+b,0),'all requested exact slots complete');
 const receipt={block:blockNo,packet:packetNo,blockSHA:origin.sha,manifestSHA:PRE_MODEL_SHA[blockNo-1],ownerSHA:rec.ownerSHA,rowsSHA:rec.rowsSHA,
  entered,receiptGates,comparisons,residualRows,perSupportSHA:hashRows(perSupport),perSupport};
 guard();
 process.stdout.write(jline({receipt,digest:cryptoHash(jline(receipt)),powerMax:num(powerMax)}));
 console.error(JSON.stringify({mode,block:blockNo,packet:packetNo,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
}
