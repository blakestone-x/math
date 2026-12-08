'use strict';
// A245212 v2=36: exact terminal continuation of fixed p=97 only.
// The frozen arithmetic plan is unchanged. This separate source has no other selector.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=4999, maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0];
if(argv.length!==1||selector!=='97')throw Error('scope is exactly p97');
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
function supports(p){
 const B=A*(p-1n),delta=p-A;
 check(p>A&&delta>=4n&&p<3n*A&&p*(B+1n)<delta*t,'nonresonant strip');
 const qm=primes.findIndex(q=>q>p&&delta*q>B);
 check(qm>=0&&qm+1<primes.length&&vertexGaps([p,primes[qm],primes[qm+1]]).every(z=>z>0n),'conditional vertices');
 const ans=[];
 for(const q of primes){
  if(q<=p)continue;
  const quad=delta*q<2n*(B+1n)&&B*(2n*q-1n)>=delta*q*q;
  check(quad===(G*p*q*q>A*t*(p-1n)*(q-1n)**2n),'ordered second cutoff');
  if(!quad)break;
  const D=delta*q-B;
  check(D!==0n&&((G*p*q>A*t*(p-1n)*(q-1n))===(D<0n)),'nominal strict mixed sign');
  if(D<0n)throw Error('high-prime slice has an unexpected positive mixed support');
  const N=B*(q-1n),d=t*D-p*q,R=(N-1n)/D;
  check(d>0n&&(N+1n)*p*q<t*D&&(t*N-1n)/d===N/D,'symbolic last floor');
  check(R<5000n,'fixed support only');
  for(const r of primes){
   if(r<=q)continue;
   if(r>R)break;
   const slack=N-D*r;
   check(slack>0n,'strict nominal gap');
   ans.push({V:[p,q,r],D,N,R,slack});
  }
 }
 return ans;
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

const frozenRows=[{"V":[97,101,103],"nominal":[2508,355200,141,96876],"gap":"13314536057562563","m":[3,3,3],"F":[3,3,3],"T":44,"caps":[11,14,8],"first":24,"honly":0,"windows":41,"slots":264,"zMax":267,"powerBits":1862,"pairMax":47,"secondMax":28},{"V":[97,101,107],"nominal":[2508,355200,141,86844],"gap":"11935748476370647","m":[4,4,4],"F":[4,4,4],"T":44,"caps":[13,13,12],"first":26,"honly":1,"windows":44,"slots":318,"zMax":287,"powerBits":2002,"pairMax":45,"secondMax":30},{"V":[97,101,109],"nominal":[2508,355200,141,81828],"gap":"11246354685774689","m":[4,4,4],"F":[4,4,4],"T":44,"caps":[14,14,13],"first":29,"honly":1,"windows":43,"slots":363,"zMax":301,"powerBits":2100,"pairMax":47,"secondMax":31},{"V":[97,101,113],"nominal":[2508,355200,141,71796],"gap":"9867567104582773","m":[5,5,4],"F":[5,5,4],"T":45,"caps":[17,16,14],"first":33,"honly":0,"windows":54,"slots":473,"zMax":331,"powerBits":2310,"pairMax":52,"secondMax":34},{"V":[97,101,127],"nominal":[2508,355200,141,36684],"gap":"5041810570411067","m":[12,12,9],"F":[12,12,9],"T":45,"caps":[38,36,29],"first":70,"honly":1,"windows":108,"slots":1718,"zMax":629,"powerBits":4396,"pairMax":94,"secondMax":65},{"V":[97,101,131],"nominal":[2508,355200,141,26652],"gap":"3663022989219151","m":[18,17,13],"F":[18,17,13],"T":45,"caps":[45,45,45],"first":87,"honly":0,"windows":143,"slots":3089,"zMax":849,"powerBits":6776,"pairMax":115,"secondMax":87},{"V":[97,101,137],"nominal":[2508,355200,141,11604],"gap":"1594841617431277","m":[43,41,30],"F":[43,41,30],"T":45,"caps":[45,45,45],"first":21,"honly":0,"windows":0,"slots":0,"zMax":0,"powerBits":0,"pairMax":116,"secondMax":0},{"V":[97,101,139],"nominal":[2508,355200,141,6588],"gap":"905447826835319","m":[77,74,53],"F":[77,74,53],"T":45,"caps":[45,45,45],"first":0,"honly":0,"windows":0,"slots":0,"zMax":0,"powerBits":0,"pairMax":0,"secondMax":0},{"V":[97,103,107],"nominal":[2628,362304,137,81108],"gap":"11147398639276013","m":[4,4,4],"F":[4,4,4],"T":44,"caps":[14,13,13],"first":28,"honly":0,"windows":48,"slots":371,"zMax":301,"powerBits":2100,"pairMax":46,"secondMax":31},{"V":[97,103,109],"nominal":[2628,362304,137,75852],"gap":"10425019499847163","m":[5,5,4],"F":[5,5,4],"T":44,"caps":[16,15,14],"first":31,"honly":1,"windows":50,"slots":422,"zMax":309,"powerBits":2156,"pairMax":50,"secondMax":32},{"V":[97,103,113],"nominal":[2628,362304,137,65340],"gap":"8980261220989463","m":[6,6,5],"F":[6,6,5],"T":45,"caps":[19,18,16],"first":36,"honly":1,"windows":59,"slots":561,"zMax":351,"powerBits":2450,"pairMax":56,"secondMax":36},{"V":[97,103,127],"nominal":[2628,362304,137,28548],"gap":"3923607244987513","m":[16,15,12],"F":[16,15,12],"T":45,"caps":[45,45,45],"first":92,"honly":3,"windows":140,"slots":2728,"zMax":775,"powerBits":5418,"pairMax":110,"secondMax":79},{"V":[97,103,131],"nominal":[2628,362304,137,18036],"gap":"2478848966129813","m":[27,25,20],"F":[27,25,20],"T":45,"caps":[45,45,45],"first":63,"honly":0,"windows":71,"slots":2460,"zMax":1202,"powerBits":9008,"pairMax":115,"secondMax":112},{"V":[97,103,137],"nominal":[2628,362304,137,2268],"gap":"311711547843263","m":[226,213,159],"F":[226,213,159],"T":45,"caps":[45,45,45],"first":0,"honly":0,"windows":0,"slots":0,"zMax":0,"powerBits":0,"pairMax":0,"secondMax":0},{"V":[97,107,109],"nominal":[2868,376512,131,63900],"gap":"8782349127992111","m":[6,6,5],"F":[6,6,5],"T":45,"caps":[19,18,17],"first":37,"honly":1,"windows":59,"slots":588,"zMax":365,"powerBits":2548,"pairMax":55,"secondMax":38},{"V":[97,107,113],"nominal":[2868,376512,131,52428],"gap":"7205649453802843","m":[8,7,7],"F":[8,7,7],"T":45,"caps":[25,22,21],"first":46,"honly":1,"windows":73,"slots":859,"zMax":435,"powerBits":3038,"pairMax":67,"secondMax":45},{"V":[97,107,127],"nominal":[2868,376512,131,12276],"gap":"1687200594140405","m":[40,36,30],"F":[40,36,30],"T":45,"caps":[45,45,45],"first":29,"honly":0,"windows":0,"slots":0,"zMax":0,"powerBits":0,"pairMax":114,"secondMax":0},{"V":[97,107,131],"nominal":[2868,376512,131,804],"gap":"110500919951137","m":[634,574,468],"F":[634,574,468],"T":45,"caps":[45,45,45],"first":0,"honly":0,"windows":0,"slots":0,"zMax":0,"powerBits":0,"pairMax":0,"secondMax":0},{"V":[97,109,113],"nominal":[2988,383616,128,45972],"gap":"6318343570209533","m":[9,8,8],"F":[9,8,8],"T":45,"caps":[29,25,25],"first":54,"honly":1,"windows":84,"slots":1098,"zMax":471,"powerBits":3290,"pairMax":75,"secondMax":48},{"V":[97,109,127],"nominal":[2988,383616,128,4140],"gap":"568997268716851","m":[121,108,92],"F":[121,108,92],"T":45,"caps":[45,45,45],"first":0,"honly":0,"windows":0,"slots":0,"zMax":0,"powerBits":0,"pairMax":0,"secondMax":0}];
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

function plan(row,Bd){
 const state=rayState();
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
    for(let f=pairFloors[j];f<pairCaps[j];f++)
     terminal(state,i,e,j,f,Q,H,S,Den,Bd,upper,powerBound,lastFloor);
   }
  }
 }
 const bounds={V:V.map(num),nominal:[D0,N0,R,slack].map(num),gap:String(g),m:axes.map(x=>num(x[0])),F:F.map(num),T:num(T),caps:caps.map(num),
  first:num(first),honly:num(honly),windows:num(windows),slots:num(slots),zMax:num(zMax),powerBits:num(powerBits),pairMax:num(pairMax),secondMax:num(secondMax)};
 check(JSON.stringify(bounds)===JSON.stringify(Bd),'frozen exact plan row discrepancy');
 check(state.entered===Bd.slots&&GATES.reduce((n,k)=>n+state.counts[k],0)===state.entered&&state.comparisonOriginal===state.counts.different&&state.comparisonScaled===state.comparisonOriginal,'exact terminal gate accounting');
 const {hash,...stats}=state;return {V:bounds.V,bounds,stats,rayDigest:hash.digest('hex')};
}

check(10n*G<361n*t&&361n*97n**3n<400n*96n**3n&&97n**3n<2n*96n**3n,'fresh A=37 coefficient bounds');
const pp=BigInt(selector),expected=frozenRows.filter(row=>row.V[0]===Number(selector)),sel=supports(pp);
check(sel.length===expected.length&&sel.length===20,'frozen p support cardinality');
const receipts=sel.map((row,i)=>{
 check(row.V.join(',')===expected[i].V.join(','),'frozen exact support discrepancy');
 return plan(row,expected[i]);
});
const budget=15312;
const sums=Object.fromEntries(GATES.map(k=>[k,receipts.reduce((n,r)=>n+r.stats.counts[k],0)]));
const aggregate={entered:receipts.reduce((n,r)=>n+r.stats.entered,0),gates:sums};
for(const k of ['comparisonOriginal','comparisonScaled','confirmed'])aggregate[k]=receipts.reduce((n,r)=>n+r.stats[k],0);
for(const k of ['largestZ','largestTestExponent','largestTestPowerBits'])aggregate[k]=Math.max(...receipts.map(r=>r.stats[k]));
check(aggregate.entered===budget&&GATES.reduce((n,k)=>n+sums[k],0)===budget&&aggregate.confirmed===0,'selector gate/enumeration discrepancy');
const digest=crypto.createHash('sha256').update(receipts.map(r=>JSON.stringify(r)+'\n').join('')).digest('hex');
const out={selector,receipts,aggregate,digest,powerMax:num(powerMax)};
const pinned={"aggregate":{"entered":15312,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":144,"valuationBit":1334,"notDivisible":13834,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1098,"largestTestExponent":851,"largestTestPowerBits":5944},"digest":"1ddf173464e0652f0f241fc65e2c0ed70ec0ad5208751745f35097d36dab0041","powerMax":851,"perSupport":[[[97,101,103],"a0304910f30a3aaa2dc5e0841b72cf32d1d9a242c6468ceaaaa446e1532b2ee2"],[[97,101,107],"0808ca183aa8e3934ddb6cf988db59834a32b1c85047ff425775bcc9e527d1c6"],[[97,101,109],"347a7504a880732e70858b48d1c2616e43680363973a6888aff3bb068db16f4e"],[[97,101,113],"52e1cc4fac64a9c5a13f3bd7669654e0955e9bbf8d61992997a6098fa4c6933e"],[[97,101,127],"cd17a374adf154a6bee1b219988f6b3d222aaad80b794371fc1cbac9443ba641"],[[97,101,131],"2b5d24e173a08c1be79e833940a9ddce9da1ce53be4007ec9e850d89dd928ad1"],[[97,101,137],"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"],[[97,101,139],"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"],[[97,103,107],"57b86e6b2c3a8a913b1c6c2c37b334b79c772e699f47922124a3647511bbf2fb"],[[97,103,109],"9c7a0a7c56224e1e0565477213650832e22f682322c1eca6b78fdeed24dffe17"],[[97,103,113],"2e7e5374980636f64352cd72669adc89ef07a69a745d75e4447eab41f5510f50"],[[97,103,127],"69fef543f6c2cf9c6f9714b8eef4b96e87cbad1563b51a1920fb506233e13a3e"],[[97,103,131],"59525cde956384557315892b919b7d29fd8ed2ada8662ebaf3b05b503f8d6872"],[[97,103,137],"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"],[[97,107,109],"0f5ddc35bae309df2a9b9cdf00e4be86198c1b08e3096069f23421d4cea1d48a"],[[97,107,113],"5c23a9e31e0c91997ec3cd8b7c85d17393d42912b1186fd1a65b2df7e453527d"],[[97,107,127],"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"],[[97,107,131],"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"],[[97,109,113],"8e5177b2e6b4e8b56d6049e7dca9e73537c6c87fbfdab18146686ef3e3697ec8"],[[97,109,127],"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"]]};
const observed={aggregate,digest,powerMax:num(powerMax),perSupport:receipts.map(x=>[x.V,x.rayDigest])};
check(JSON.stringify(observed)===JSON.stringify(pinned),'exact per-support/full terminal replay receipt discrepancy');
guard();
console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
