'use strict';
// A245212 exact v2=36: only candidate-free p43 q269 negative-near remainder. No terminal mode exists.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=6941, maxExponent=20000n;

const argv=process.argv.slice(2),mode=argv[0],blockNo=Number(argv[1]),packetNo=Number(argv[2]);
const ORIGIN=[{"lo":0,"hi":80,"bytes":22704,"sha":"0acef919ec3346091fd6829d08f87aaaf336450df191b4c63a38b1be327da5af","rowDigest":"42aed2c533672aa0839e5c47a7ba1bdc345d14d5a1e64d64fc19aca9199329ff"},{"lo":80,"hi":160,"bytes":23000,"sha":"d9be8715eccb1a3e69a8444d3ae718202840ed3fac95b9e080c0408cd2d27521","rowDigest":"ed6fe3f24e5cff173decf4f63f0b63157a57273796603161d984f9bbc9ab13d5"},{"lo":160,"hi":240,"bytes":23455,"sha":"c4606ca00d3dfb9a357262335f6c988154fd8d1cd8976db973d012b928397b50","rowDigest":"232fe525f1fba53c2d0b6ab923cc99eb7f89788d5078a2accba2d1c02bdc7fc7"},{"lo":240,"hi":320,"bytes":23783,"sha":"b783e5801606900d93bd24e0f0f03c72f7f47639befe62e8c559201ff39d1b0d","rowDigest":"5949491f1397755037a89b351ae96af8273c1abe68747a9b0297c579f056e67a"},{"lo":320,"hi":400,"bytes":23956,"sha":"4b37c369a9562e8266d7e80a9e31c318e64a3ee82d92fdb3d6af4262446542d4","rowDigest":"3c155ab0b978897c6fa2928f1f7dbe11b0cdae74ed61200c32c6578d3662e130"},{"lo":400,"hi":480,"bytes":23974,"sha":"f76cfe197558c0780e4cc44ecdf562406c0b894d5529400f50efefa99099471d","rowDigest":"9b1c85f4909040cbf4df2ad587bec607025a846ea89dbc01e12a7dbd224a4bdc"},{"lo":480,"hi":560,"bytes":23904,"sha":"0facfa00cc6b9f75a72dd65c49b687332711c603c99821c82e11a348f183785e","rowDigest":"cbd908aea36fd3ca9bd50d6c3462fe416023bd0c41eda343ae1c11590c85ec23"},{"lo":560,"hi":640,"bytes":23770,"sha":"faca9cb7739e96c9d548a2f65434506eead89ef076c7973dada9ed0692fa5eea","rowDigest":"6766ddb7007eb4ec14e99b55d2bdf3d1836dde92040590895330ba4d2a54645a"},{"lo":640,"hi":720,"bytes":23690,"sha":"1439b4ad73486247e552dd68b563057c8a43e219f2fd0fbff89739512c803ff2","rowDigest":"f7b044f50acd1aa7492fa0a34a6bdab6428330daaad23911d2e12dda653037f4"},{"lo":720,"hi":800,"bytes":23534,"sha":"cef24f23535827701a6c9b1dd0eab11f4c58ec682faaf0f8e888caf06b504aaf","rowDigest":"10ef8d942231b6ec5d17a37fd9d026d98cdebe5d998d36738e32b4d36d5595af"},{"lo":800,"hi":833,"bytes":9634,"sha":"af0c15ea37dd1a51e52507930ec5ee2358a687b49bf0068621fc8b6a75147255","rowDigest":"dc639c26ba2d3817a75b1a6ae4173582b4a74f194067bcea07f28db83d714928"}];
const PILOT=766, MAX_ROWS=80, MAX_WINDOWS=3000, MAX_SLOTS=55000;
const PRE_MODEL_SHA=["617c5affbc421306c68e732dabe2b6b02d8dc6dcb5f94d1fe2c4b072d567a1e8","06a729fd80fe5a88ed8d562281ca4b8283327ce070556f57ae2c328c5e4b0762","0336a3f674579a046ce7cc1e40020ad39ec31269ed74d74454aaee3450510442","1c56a4fdcf62bd825c6bbaf8fd128a89d8f12785e4d66d4bb195a1192315b35b","f5d707d4ba7e8cb681f9c9955698d130ccdfe4ae078fd3ea8e28ac30cd514d33","cb477609bc74d89d0dcc0819bd655f0bfe191bdd863521387505f92802b88744","0b813b59629d30396d04f98a41e6552eb42762aec503813935c969c7548293c9","81577ce973a894f6745c7fde1b19ea0850ba64c2679dabfafcf763ed4b8b7616","67d2b094f964389837fac747822786dd112f70d964734199517f4484f3352f61","cd23e105c4fe54a5c57f24df80846939ad4da5670fd7c523fd563066b3dd382a","f56e26d2b82561539ea4cc13f4c67a39acd5a92407c50702cf0c625d1c9697ad"];
if(!/^(?:[1-9]|1[01])$/.test(argv[1]??'')||!(mode==='model'&&argv.length===2||
 mode==='owners'&&argv.length===3&&/^[1-9][0-9]?$/.test(argv[2]??'')))throw Error('scoped q269 candidate-free block model or owner export only');
const origin=ORIGIN[blockNo-1],budget={"first":56024,"honly":309,"highFloors":4789,"retiredWindows":974,"retiredSlots":84815,"windows":67102,"slots":3205449,"zeroFirst":10,"zeroSlots":66,"maxZBits":7234,"maxPowerBits":94029,"maxPerSupportSlots":9669,"maxPerSupportWindows":176,"maxPairCap":327,"maxSecondCap":1112,"maxAxisFloor":47230};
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
 check(p===43n&&q===269n&&p<q&&q<r&&r<=6941n&&V.every(v=>v>2n&&sieve[num(v)]===0),'exact authorized ordered primes');
 const B=A*w,delta=p-A,D=delta*q-B,N=B*(q-1n);
 check(delta>=4n&&D>0n&&p*(B+1n)<delta*t,'negative mixed nominal condition');
 check(delta*q<2n*(B+1n)&&B*(2n*q-1n)>=delta*q*q,'nominal ordered second bound');
 const theH=G*p*q, norm=A*t*w*(q-1n),d=t*D-p*q,R=(N-1n)/D;
 check(theH<norm&&theH*q>norm*(q-1n)&&theH*r>norm*(r-1n),'raw three strict support tests');
 check(d>0n&&d===norm-theH&&(N+1n)*p*q<t*D&&(N*t-1n)/d===N/D,'nominal last floor');
 const slack=N-D*r;
 check(R<=6941n&&R===6941n&&r<=R&&slack>0n&&vertexGaps(V).every(x=>x>0n),'fixed scope and four strict vertices');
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
   check(blockNo===10&&bounds.V.join(',')==='43,269,6329'&&bounds.windows===1&&bounds.slots===1,'immutable omitted pilot row');
   continue; // never plan(), rawNominalBound(), or terminal arithmetic on it
  }
  check(bounds.V[0]===43&&bounds.V[1]===269&&bounds.V[2]!==6329&&bounds.V[2]<=6941,'exact q269 remainder coordinates');
  indexed.push({ordinal,bounds});
 }
 check(indexed.length===origin.hi-origin.lo-(blockNo===10?1:0),'exact source rows and one omission');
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
function packet(entries,k){
 const lo=entries[0].ordinal,hi=entries.at(-1).ordinal+1;
 const m=metrics(entries);
 check(entries.length<=MAX_ROWS&&m.counts.windows<=MAX_WINDOWS&&m.counts.slots<=MAX_SLOTS,'immutable packet limits');
 const plans=[];
 let maxRetainedD=0,maxRetainedPowerBits=0,maxLocalLastPowerBits=0,maxThetaBits=0,maxScaledResidualBits=0;
 for(const {ordinal,bounds} of entries){
  check(ordinal!==PILOT,'prior pilot cannot own a model');
  const l=plan(rawNominalBound(bounds.V.map(BigInt)),bounds);
  const forecasts=[];
  for(const [j,a] of l.owners.entries()){
   const [,,,,,,,v,,u,oldPow]=a;
   const zUB=BigInt(u),vB=BigInt(v),w=vB-1n;
   const {H,Den,Q,j:second,hi}=l.records[j],uB=Q[second],fMax=hi-1n;
   check(a[3]===num(uB)&&a[5]===num(hi)&&fMax>=1n,'signed forecast owner alignment');
   const kV=bits(BigInt(v))-1n,d=(BigInt(u)-1n)/kV;
   const p=d*(kV+1n),lp=(d+1n)*(kV+1n);
   // The difference of the positive terms forming Theta is bounded by their max.
   const th=bits(max(A*Den*w,2n*vB*H)*(fMax+1n))+fMax*bits(uB);
   const res=1n+max(lp+zUB,bits(w*(d+1n))+p+th);
   check(d+1n<maxExponent&&p<=BigInt(oldPow)&&res<40000n,'guarded candidate-free last-power and signed bounds');
   maxThetaBits=Math.max(maxThetaBits,num(th));maxScaledResidualBits=Math.max(maxScaledResidualBits,num(res));
   forecasts.push([d,p,lp,th,res].map(num));
   maxRetainedD=Math.max(maxRetainedD,num(d));maxRetainedPowerBits=Math.max(maxRetainedPowerBits,num(p));
   maxLocalLastPowerBits=Math.max(maxLocalLastPowerBits,num(lp));
  }
  plans.push({ordinal,V:bounds.V,owners:l.owners,forecasts});
 }
 const ownerSHA=hashRows(plans.map(({ordinal,V,owners})=>({ordinal,V,owners})));
 const signedForecastSHA=hashRows(plans.map(({ordinal,V,forecasts})=>({ordinal,V,forecasts})));
 const rec={k,lo,hi,skip:lo<=PILOT&&PILOT<hi?[PILOT]:[],supports:entries.length,first:entries[0].bounds.V,last:entries.at(-1).bounds.V,
   ...m,maxRetainedD,maxRetainedPowerBits,maxLocalLastPowerBits,maxThetaBits,maxScaledResidualBits,rowsSHA:hashRows(entries),ownerSHA,signedForecastSHA};
 check(hi-lo===entries.length+rec.skip.length,'packet absolute ordinal span exact');
 return {rec,plans};
}
const fs=require('node:fs');
const cap=origin.bytes+26000;
const buf=Buffer.alloc(cap+1);let used=0,sz;
while((sz=fs.readSync(0,buf,used,buf.length-used,null))>0){used+=sz;check(used<=cap,'bounded authenticated inputs');guard();}
const original=buf.subarray(0,origin.bytes);
check(used>=origin.bytes&&cryptoHash(original)===origin.sha,'byte-authenticated original complete q269 block');
const block=JSON.parse(original);
check(block.selector==='negative269'&&block.block===blockNo&&block.item.lo===origin.lo&&block.item.hi===origin.hi&&
 block.rows.length===origin.hi-origin.lo&&block.item.rowDigest===origin.rowDigest&&hashRows(block.rows)===origin.rowDigest,'frozen ordered arithmetic block');
const indexed=rangeRows(block),groups=partition(indexed);
if(mode==='model'){
 check(used===origin.bytes,'model requires exactly the original block');
 const packets=groups.map((g,i)=>packet(g,i+1).rec);
 const m={block:blockNo,blockSHA:origin.sha,lo:origin.lo,hi:origin.hi,excluded: blockNo===10?[PILOT]:[],
  supports:indexed.length,...metrics(indexed),rowsSHA:hashRows(indexed),packets};
 const canonical=jline(m);
 check(Buffer.byteLength(canonical)<=26000,'review manifest size');
 if(PRE_MODEL_SHA)check(cryptoHash(canonical)===PRE_MODEL_SHA[blockNo-1],'canonical manifest pinned');
 guard();
 fs.writeFileSync(1,canonical);
 console.error(JSON.stringify({mode,block:blockNo,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started,powerMax:num(powerMax)}));
}else{
 const man=buf.subarray(origin.bytes,used);
 check(PRE_MODEL_SHA&&used>origin.bytes&&cryptoHash(man)===PRE_MODEL_SHA[blockNo-1],'authenticated predeclared block model required before candidate-free owner export');
 const m=JSON.parse(man),pin=m.packets[packetNo-1];
 check(m.block===blockNo&&m.blockSHA===origin.sha&&m.rowsSHA===hashRows(indexed)&&m.packets.length===groups.length&&
   packetNo<=groups.length&&pin&&pin.k===packetNo,'authorized candidate-free owner packet');
 const {rec,plans}=packet(groups[packetNo-1],packetNo);
 check(JSON.stringify(rec)===JSON.stringify(pin),'complete authenticated owner/forecast replay');
 const exported={block:blockNo,packet:packetNo,analyticOnly:rec.counts.slots===0,rowsSHA:rec.rowsSHA,
   ownerSHA:rec.ownerSHA,signedForecastSHA:rec.signedForecastSHA,plans};
 guard();
 const canonical=jline(exported);
 check(Buffer.byteLength(canonical)<=1800000,'bounded synchronous owner export');
 fs.writeFileSync(1,canonical);
 console.error(JSON.stringify({mode,block:blockNo,packet:packetNo,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started,powerMax:num(powerMax)}));
}
