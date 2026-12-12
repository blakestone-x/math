'use strict';
// A245212 v2=36: exact terminal continuation of two disjoint, single-support pilots.
// Exactly (83,89,241) or (89,101,157); no larger selector.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=4999, maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0];
if(argv.length!==1||!['83,89,241','89,101,157'].includes(selector))throw Error('scope is exactly one authorized support');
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
 const vPower=pow(v,e),U=(e+1n)*vPower,S=(v*vPower-1n)/(v-1n);
 check(e+1n<maxExponent,'inclusive local prime-power cap');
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
 check(V.join(',')===selector&&p<q&&q<r&&r<=4999n&&V.every(v=>v>2n&&sieve[num(v)]===0),'exact authorized ordered primes');
 const B=A*w,delta=p-A,D=delta*q-B,N=B*(q-1n);
 check(delta>=4n&&D>0n&&p*(B+1n)<delta*t,'negative mixed nominal condition');
 check(delta*q<2n*(B+1n)&&B*(2n*q-1n)>=delta*q*q,'nominal ordered second bound');
 const theH=G*p*q, norm=A*t*w*(q-1n),d=t*D-p*q,R=(N-1n)/D;
 check(theH<norm&&theH*q>norm*(q-1n)&&theH*r>norm*(r-1n),'raw three strict support tests');
 check(d>0n&&d===norm-theH&&(N+1n)*p*q<t*D&&(N*t-1n)/d===N/D,'nominal last floor');
 const slack=N-D*r;
 check(R<5000n&&r<=R&&slack>0n&&vertexGaps(V).every(x=>x>0n),'fixed scope and four strict vertices');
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
  if(width(c)<bestSize){check(accepts(c),'invalid harmonic cut');best=c;bestSize=width(c);}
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

const frozenRows=[{"V":[83,89,241],"nominal":[1060,266992,251,11532],"gap":"1584946013219371","m":[67,63,23],"F":[67,63,23],"T":47,"caps":[47,47,47],"first":24,"honly":0,"windows":4,"slots":22,"zMax":1365,"powerBits":9548,"pairMax":136,"secondMax":136},{"V":[89,101,157],"nominal":[1996,325600,163,12228],"gap":"1680603524466889","m":[47,41,26],"F":[47,41,26],"T":46,"caps":[46,46,46],"first":25,"honly":0,"windows":7,"slots":83,"zMax":1238,"powerBits":8659,"pairMax":123,"secondMax":123}];
const GATES=['oneZero','oppositeSign','shiftTooSmall','outsideOwner','valuationBit','notDivisible','different'];
function rayState(){
 return {hash:crypto.createHash('sha256'),counts:Object.fromEntries(GATES.map(k=>[k,0])),
  entered:0,comparisonOriginal:0,comparisonScaled:0,confirmed:0,largestZ:0,largestTestExponent:0,largestTestPowerBits:0};
}
function terminal(state,i,e,j,f,Q,H,S,Den,Bd,zBound,powerBound,lastFloor){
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
  state.hash.update([i,e,j,u,f,v,z,theta,B,g,original,scaled].join(',')+'\n');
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
 if(direct===0n){
  state.confirmed++;rec('witness',direct,scaled);
  throw Error('verified witness: '+[Bd.V.join('/'),i,e,u,f,v,B-1n].join(','));
 }
 return rec('different',direct,scaled);
}

const pinned={"83,89,241":{"digest":"f9f7d8caf762fa0c02f210efbdd219394d1d954942ce0898a05309b7e007537a","rayDigest":"2259b0b19c93e06b996ca9defa81033d400be64d9eb8303e1837bf0722e9138a","powerMax":276,"stats":{"counts":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":0,"valuationBit":22,"notDivisible":0,"different":0},"entered":22,"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1294,"largestTestExponent":0,"largestTestPowerBits":0},"windows":[{"owner":[2,44,1,89,130,131,0,83,139,1314,9191],"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":0,"valuationBit":1,"notDivisible":0,"different":0}},{"owner":[2,45,1,89,127,133,0,83,136,1336,9345],"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":0,"valuationBit":6,"notDivisible":0,"different":0}},{"owner":[2,46,0,83,133,136,1,89,124,1365,9548],"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":0,"valuationBit":3,"notDivisible":0,"different":0}},{"owner":[2,46,1,89,124,136,0,83,136,1365,9548],"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":0,"valuationBit":12,"notDivisible":0,"different":0}}]},"89,101,157":{"digest":"7910131da4063a2449d670f88a4419470a183f4e5f75b72d54eda19691cdc14d","rayDigest":"83b739e374ebb3151236c9dd0c3eecedf2a98f8c33ddc15764bc047ab744f89c","powerMax":1115,"stats":{"counts":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":0,"valuationBit":59,"notDivisible":24,"different":0},"entered":83,"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1196,"largestTestExponent":1115,"largestTestPowerBits":7424},"windows":[{"owner":[2,41,1,101,113,114,0,89,129,1146,8015],"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":0,"valuationBit":1,"notDivisible":0,"different":0}},{"owner":[2,42,1,101,109,116,0,89,124,1167,8162],"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":0,"valuationBit":7,"notDivisible":0,"different":0}},{"owner":[2,43,1,101,105,118,0,89,119,1189,8316],"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":0,"valuationBit":12,"notDivisible":1,"different":0}},{"owner":[2,44,0,89,115,121,1,101,101,1217,8512],"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":0,"valuationBit":6,"notDivisible":0,"different":0}},{"owner":[2,44,1,101,101,121,0,89,121,1217,8512],"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":0,"valuationBit":12,"notDivisible":8,"different":0}},{"owner":[2,45,0,89,112,123,1,101,98,1238,8659],"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":0,"valuationBit":10,"notDivisible":1,"different":0}},{"owner":[2,45,1,101,98,123,0,89,123,1238,8659],"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":0,"valuationBit":11,"notDivisible":14,"different":0}}]}};
function plan(row,Bd,windowLocks){
 const state=rayState(),windowRecords=[];
 const {V,N:N0,D:D0,R,slack}=row;
 const W=V.map(v=>v-1n),N=G*V.reduce((x,v)=>x*v,1n),g=t*slack+V.reduce((x,v)=>x*v,1n);
 check(g===N-A*t*W.reduce((x,v)=>x*v,1n),'native and symbolic gap');
 const axes=V.map(v=>axis(v,N,g,true)),F=axes.map(x=>x[1]),T=prefixTop(V);
 const caps=pickCut(W,N,g,F,T,12n);
 let first=0n,honly=0n,windows=0n,slots=0n,zMax=0n,powerBits=0n,pairMax=0n,secondMax=0n;
 for(let i=0;i<3;i++){
  const ji=[0,1,2].filter(j=>j!==i),Q=ji.map(j=>V[j]);
  const minSecond=ji.map(j=>j<i?max(F[j],caps[j]):F[j]);
  for(let e=F[i];e<caps[i];e++){
   guard();first++;
   check(first<=BigInt(Bd.first),'frozen per-support first quota');
   const [h,s,u]=loc(V[i],e),H=G*h,S=J*s,Den=t*u;
   const [h0,s0,u0]=loc(Q[0],minSecond[0]),[h1,s1,u1]=loc(Q[1],minSecond[1]);
   if(H*h0*h1>=A*Den*u0*u1){honly++;check(honly<=BigInt(Bd.honly),'frozen H-only quota');continue;}
   const ww=Q.map(q=>q-1n),N2=H*Q[0]*Q[1],gap=N2-A*Den*ww[0]*ww[1];
   check(gap>0n,'first-axis necessary condition on retained window');
   const base=pairCut(Q,H,S,Den);pairMax=max(pairMax,base);
   check(pairMax<=BigInt(Bd.pairMax),'frozen pair cap');
   const pairFloors=Q.map((v,j)=>H*[h0,h1][j]>S*[s0,s1][j]*ww[1-j]?max(minSecond[j],axis(v,N2,gap)[1]):minSecond[j]);
   const pairCaps=pickCut(ww,N2,gap,pairFloors,base,16n);
   for(let j=0;j<2;j++){
    const count=max(0n,pairCaps[j]-pairFloors[j]);
    if(count===0n)continue;
    const k=1-j,end=pairCaps[j]-1n;
    windows++;slots+=count;secondMax=max(secondMax,pairCaps[j]);
    const qp=bits(Q[j]),upper=bits(2n*max(ww[k]*S,H*(end+1n)))+end*qp;
    zMax=max(zMax,upper);powerBits=max(powerBits,(upper-1n)*bits(Q[k]));
    const powerBound=(upper-1n)*bits(Q[k]);
    check(upper-1n<maxExponent&&windows<=BigInt(Bd.windows)&&slots<=BigInt(Bd.slots)&&upper<=BigInt(Bd.zMax)&&powerBound<=BigInt(Bd.powerBits)&&pairCaps[j]<=BigInt(Bd.secondMax),'frozen window/slot/bit/exponent quota');
    const lastFloor=k<j?max(pairFloors[k],pairCaps[k]):pairFloors[k];
    const owner=[i,e,ji[j],Q[j],pairFloors[j],pairCaps[j],ji[k],Q[k],lastFloor,upper,powerBound].map(x=>num(BigInt(x)));
    const wl=windowLocks[windowRecords.length];
    check(wl&&JSON.stringify(owner)===JSON.stringify(wl.owner),'frozen per-window owner/extent/bit discrepancy');
    const before={...state.counts};
    const oldEntered=state.entered;
    for(let f=pairFloors[j];f<pairCaps[j];f++)
     terminal(state,i,e,j,f,Q,H,S,Den,Bd,upper,powerBound,lastFloor);
    const gates=Object.fromEntries(GATES.map(g=>[g,state.counts[g]-before[g]]));
    check(BigInt(state.entered-oldEntered)===count&&Object.values(gates).reduce((a,b)=>a+b,0)===num(count),'window exact gate/width accounting');
    check(JSON.stringify(gates)===JSON.stringify(wl.gates),'frozen per-window gate discrepancy');
    windowRecords.push({owner,gates});

   }
  }
 }
 check(windowRecords.length===windowLocks.length,'frozen window count');
 const bounds={V:V.map(num),nominal:[D0,N0,R,slack].map(num),gap:String(g),m:axes.map(x=>num(x[0])),F:F.map(num),T:num(T),caps:caps.map(num),
  first:num(first),honly:num(honly),windows:num(windows),slots:num(slots),zMax:num(zMax),powerBits:num(powerBits),pairMax:num(pairMax),secondMax:num(secondMax)};
 check(JSON.stringify(bounds)===JSON.stringify(Bd),'frozen exact plan row discrepancy');
 check(state.entered===Bd.slots&&GATES.reduce((n,k)=>n+state.counts[k],0)===state.entered&&state.comparisonOriginal===state.counts.different&&state.comparisonScaled===state.comparisonOriginal,'exact terminal gate accounting');
 const {hash,...stats}=state;return {V:bounds.V,bounds,windows:windowRecords,stats,rayDigest:hash.digest('hex')};
}


check(10n*G<361n*t&&361n*83n**3n<400n*82n**3n&&83n**3n<2n*82n**3n,'fresh A=37 coefficient bounds');
const Bd=frozenRows.find(r=>r.V.join(',')===selector);
check(!!Bd,'missing authorized immutable support');
const lock=pinned[selector];
const receipt=plan(rawNominalBound(Bd.V.map(BigInt)),Bd,lock.windows);
check(receipt.stats.entered===(selector==='83,89,241'?22:83),'selector exact quota');
const digest=crypto.createHash('sha256').update(JSON.stringify(receipt)+'\n').digest('hex');
const out={selector,receipt,digest,powerMax:num(powerMax)};
const got={digest,rayDigest:receipt.rayDigest,powerMax:num(powerMax),stats:receipt.stats,windows:receipt.windows};
check(JSON.stringify(got)===JSON.stringify(lock),'exact pilot receipt mismatch');
guard();
console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
