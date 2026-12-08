'use strict';
// A245212 v2=36: exactly four isolated p43 fixed/negative terminal calibrations.
// Authenticated blocks supply arithmetic rows; only the selected row is terminal-tested.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=16964, maxExponent=20000n;
const argv=process.argv.slice(2),mode=argv[0],selector=argv[1];
const PINS={"43,283,2887":{"id":1248,"block":16,"lo":1200,"hi":1280,"branch":"fixed","bytes":23430,"blockSHA":"39e024683ff279e5ff521faac0222e97c787c9d27571468e9c5dec7893554b9d","rowSHA":"aab5de5a3384df5b6f6327c2db479acbe9bf48e6b238fd869add050e7314bbbc","budget":{"first":229145,"honly":1815,"highFloors":3405,"retiredWindows":2389,"retiredSlots":126389,"windows":310718,"slots":10907703,"zeroFirst":87,"zeroSlots":190,"maxZBits":6203,"maxPowerBits":74424,"maxPerSupportSlots":9328,"maxPerSupportWindows":170,"maxPairCap":304,"maxSecondCap":941,"maxAxisFloor":923562},"bounds":{"V":[43,283,2887],"nominal":[144,438228,3043,22500],"gap":"3092376488251903","m":[1338,199,19],"F":[1338,199,19],"T":63,"caps":[63,63,63],"first":44,"honly":0,"windows":1,"slots":1,"zMax":3363,"powerBits":20172,"pairMax":289,"secondMax":289,"highFloors":44,"retiredWindows":0,"retiredSlots":0}},"43,263,14173":{"id":1611,"block":21,"lo":1600,"hi":1680,"branch":"negative263","bytes":23167,"blockSHA":"8ea4f9fca351150a65575a710af38f4374387d871039993393c86e5756f7bfc9","rowSHA":"8a2e25efd7ab91b3900ba563fbd265703f395cb39bb9b5d41ad891845ada0f98","budget":{"first":131101,"honly":405,"highFloors":29631,"retiredWindows":2209,"retiredSlots":240961,"windows":130746,"slots":7906684,"zeroFirst":23,"zeroSlots":288,"maxZBits":9443,"maxPowerBits":122746,"maxPerSupportSlots":9879,"maxPerSupportWindows":180,"maxPairCap":368,"maxSecondCap":1479,"maxAxisFloor":4567312},"bounds":{"V":[43,263,14173],"nominal":[24,407148,16964,66996],"gap":"9207860287092569","m":[2050,328,6],"F":[2050,328,6],"T":67,"caps":[67,67,67],"first":61,"honly":0,"windows":1,"slots":1,"zMax":4217,"powerBits":25296,"pairMax":362,"secondMax":362,"highFloors":61,"retiredWindows":0,"retiredSlots":0}},"43,269,6329":{"id":766,"block":10,"lo":720,"hi":800,"branch":"negative269","bytes":23534,"blockSHA":"cef24f23535827701a6c9b1dd0eab11f4c58ec682faaf0f8e888caf06b504aaf","rowSHA":"10ef8d942231b6ec5d17a37fd9d026d98cdebe5d998d36738e32b4d36d5595af","budget":{"first":56024,"honly":309,"highFloors":4789,"retiredWindows":974,"retiredSlots":84815,"windows":67102,"slots":3205449,"zeroFirst":10,"zeroSlots":66,"maxZBits":7234,"maxPowerBits":94029,"maxPerSupportSlots":9669,"maxPerSupportWindows":176,"maxPairCap":327,"maxSecondCap":1112,"maxAxisFloor":47230},"bounds":{"V":[43,269,6329],"nominal":[60,416472,6941,36732],"gap":"5048407712141047","m":[1708,267,11],"F":[1708,267,11],"T":65,"caps":[65,65,65],"first":54,"honly":0,"windows":1,"slots":1,"zMax":3782,"powerBits":22686,"pairMax":325,"secondMax":325,"highFloors":54,"retiredWindows":0,"retiredSlots":0}},"43,271,5351":{"id":649,"block":9,"lo":640,"hi":707,"branch":"negative271","bytes":19455,"blockSHA":"51c20efc7ed23c1d91c310c76edec52149ec959ac4305644ad34076ac6503b9c","rowSHA":"735142286ae24c91274b3d6aa6eced4ccea1a3e5906c16f98b164bd0af248df6","budget":{"first":46996,"honly":278,"highFloors":3160,"retiredWindows":837,"retiredSlots":71362,"windows":57654,"slots":2624223,"zeroFirst":11,"zeroSlots":57,"maxZBits":6977,"maxPowerBits":83712,"maxPerSupportSlots":9598,"maxPerSupportWindows":175,"maxPairCap":321,"maxSecondCap":1069,"maxAxisFloor":1616692},"bounds":{"V":[43,271,5351],"nominal":[72,419580,5827,34308],"gap":"4715255678072579","m":[1557,242,12],"F":[1557,242,12],"T":65,"caps":[65,65,65],"first":53,"honly":0,"windows":4,"slots":50,"zMax":3713,"powerBits":22272,"pairMax":319,"secondMax":319,"highFloors":53,"retiredWindows":0,"retiredSlots":0}}};
if(argv.length!==2||!['model','exact'].includes(mode)||!Object.hasOwn(PINS,selector))throw Error('one authorized p43 support required');
const meta=PINS[selector],Bd=meta.bounds,budget=meta.budget;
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
 check(V.join(',')===selector&&p===43n&&p<q&&q<r&&r<=16964n&&V.every(v=>v>2n&&sieve[num(v)]===0),'exact authorized ordered primes');
 const B=A*w,delta=p-A,D=delta*q-B,N=B*(q-1n);
 check(delta>=4n&&D>0n&&p*(B+1n)<delta*t,'negative mixed nominal condition');
 check(delta*q<2n*(B+1n)&&B*(2n*q-1n)>=delta*q*q,'nominal ordered second bound');
 const theH=G*p*q, norm=A*t*w*(q-1n),d=t*D-p*q,R=(N-1n)/D;
 check(theH<norm&&theH*q>norm*(q-1n)&&theH*r>norm*(r-1n),'raw three strict support tests');
 check(d>0n&&d===norm-theH&&(N+1n)*p*q<t*D&&(N*t-1n)/d===N/D,'nominal last floor');
 const slack=N-D*r;
 check(R<=16964n&&(R>=5000n)===(meta.branch!=='fixed')&&(meta.branch==='fixed'||meta.branch==='negative'+q)&&r<=R&&slack>0n&&vertexGaps(V).every(x=>x>0n),'fixed scope and four strict vertices');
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
function plan(row){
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
const residualRows=[],rays=[];
const GATES=['oneZero','oppositeSign','shiftTooSmall','outsideOwner','valuationBit','notDivisible','different'];
function rayState(){
 return {hash:crypto.createHash('sha256'),counts:Object.fromEntries(GATES.map(k=>[k,0])),
  entered:0,comparisonOriginal:0,comparisonScaled:0,confirmed:0,largestZ:0,largestTestExponent:0,largestTestPowerBits:0};
}
function terminal(state,ownerIndex,i,e,j,f,Q,H,S,Den,Bd,zBound,powerBound,lastFloor,globalSecond){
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
  rays.push([ownerIndex,num(f),g,String(B),num(zBits)]);
 }
 check(z!==0n||theta!==0n,'both terminal coefficients vanished: unexpected candidate state');
 if(!z||!theta)return rec('oneZero');
 if((z>0n)!==(theta>0n))return rec('oppositeSign');
 B=(v*z)/(w*theta);
 if(B<2n)return rec('shiftTooSmall');
 if(B-1n<lastFloor)return rec('outsideOwner');
 if(B-1n>=zBits)return rec('valuationBit');
 check(B<maxExponent&&B<=zBound&&B<=BigInt(Bd.zMax),'strict last exponent limit');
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
 residualRows.push([Bd.V,ownerIndex,i,num(e),globalSecond,num(u),num(f),num(v),num(B-1n),String(direct),String(scaled)]);
 if(direct===0n){
  state.confirmed++;rec('witness',direct,scaled);
  throw Error('verified witness: '+JSON.stringify(residualRows.at(-1)));
 }
 return rec('different',direct,scaled);
}


const OWNER_PINS={"43,283,2887":"ff17a933e1cff424d9e8728cddd314ba8d66fe66d8aa3a9f82eba88a548acaae","43,263,14173":"1306bad57386832b07ce55690745e3d1ff127de910f503f7f37dbf69a73c1eec","43,269,6329":"c6fc25a63c8ff3d4b3e7d6509c2c853655cd65e10c0f9e8c6a4b2b85f24f549b","43,271,5351":"a7b77eec6d16af1172a1ca74e985206802e9e1b3075f9167e294ff4e3f261f35"}; // four independently hash-locked candidate-free owner models
function digest(s){return crypto.createHash('sha256').update(s).digest('hex');}
check(10n*G<361n*t&&361n*43n**3n<400n*42n**3n&&43n**3n<2n*42n**3n,'fresh A=37 coefficient bounds');
const fs=require('node:fs'),input=Buffer.alloc(meta.bytes+1);let used=0,sz;
while((sz=fs.readSync(0,input,used,input.length-used,null))>0){used+=sz;check(used<=meta.bytes,'immutable block input cap');guard();}
const bytes=input.subarray(0,used);
check(used===meta.bytes&&digest(bytes)===meta.blockSHA,'immutable original complete arithmetic block');
const block=JSON.parse(bytes);
check(block.block===meta.block&&block.selector===meta.branch&&block.item.lo===meta.lo&&block.item.hi===meta.hi&&
  block.item.rowDigest===meta.rowSHA&&digest(block.rows.map(x=>JSON.stringify(x)+'\n').join(''))===meta.rowSHA&&
  meta.lo<=meta.id&&meta.id<meta.hi&&JSON.stringify(block.rows[meta.id-meta.lo])===JSON.stringify(Bd),
  'authenticated ordered arithmetic row and exact selected ordinal');
const {bounds,owners,records}=plan(rawNominalBound(Bd.V.map(BigInt)));
const ownerSHA=digest(JSON.stringify(owners)+'\n');
const receipt={selector,branch:meta.branch,originalIndex:meta.id,inputBlockSHA:meta.blockSHA,ownerSHA,bounds,owners};
if(mode==='model'){
 if(OWNER_PINS)check(OWNER_PINS[selector]===ownerSHA,'frozen owner digest');
 receipt.terminalTests=0;
}else{
 check(OWNER_PINS&&OWNER_PINS[selector]===ownerSHA,'exact requires prior complete matching owner plan');
 check(records.reduce((s,r)=>s+r.hi-r.lo,0n)===BigInt(Bd.slots),'exact total before terminal start');
 const state=rayState(),windowGates=[];
 for(const [ix,r] of records.entries()){
  const {i,e,j,Q,H,S,Den,upper,powerBound,lastFloor,lo,hi}=r;
  check(hi<maxExponent&&lastFloor<upper&&upper<maxExponent,'candidate-free strict retained guards');
  const before={...state.counts},old=state.entered;
  for(let f=lo;f<hi;f++)terminal(state,ix,i,e,j,f,Q,H,S,Den,Bd,upper,powerBound,lastFloor,owners[ix][2]);
  const gates=Object.fromEntries(GATES.map(g=>[g,state.counts[g]-before[g]]));
  check(BigInt(state.entered-old)===hi-lo&&Object.values(gates).reduce((a,b)=>a+b,0)===num(hi-lo),'every window exactly exhausted');
  windowGates.push(gates);
 }
 check(state.entered===Bd.slots&&rays.length===Bd.slots&&GATES.reduce((n,k)=>n+state.counts[k],0)===state.entered&&
  state.comparisonOriginal===state.counts.different&&state.comparisonScaled===state.comparisonOriginal&&
  residualRows.length===state.counts.different,'exact terminal gate accounting');
 const {hash,...stats}=state;
 Object.assign(receipt,{windowGates,stats,rayDigest:hash.digest('hex'),rays,residualRows});
}
guard();
const out={mode,receipt,digest:digest(JSON.stringify(receipt)+'\n'),powerMax:num(powerMax)};
console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
