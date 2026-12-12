'use strict';
// A245212 exact v2=36 positive-near (67,79) remainder, 21 authenticated selectors.
// Omitted prefixes (79,15), (79,71) never enter planning or terminal recovery.
const A=37n,t=1n<<A,G=36n*t+1n,J=t-1n,p=67n,q=79n,rMin=83n;
const start=Date.now(),crypto=require('node:crypto');
const argv=process.argv.slice(2),selector=argv[0];
if(argv.length!==1||! /^(?:[1-9]|1[0-9]|2[01])$/.test(selector))throw Error('only authorized (67,79) near-remainder selectors 1..21');
const fs=require('node:fs');
const META=[{"range":[0,24],"prefixes":24,"columns":1472,"slots":53100,"bytes":5153,"digest":"ff0e5406c37b9a1baae1f4d7f3d2f761054a4f08238e502b1ac322effc58e8af"},{"range":[24,32],"prefixes":8,"columns":958,"slots":51331,"bytes":1767,"digest":"b0d61e202800ed1993f9fa29ca0af7f87cf74a18eb5c23ff5b6f9cf0f4e45d9c"},{"range":[32,37],"prefixes":5,"columns":770,"slots":47578,"bytes":1114,"digest":"2631ff036ec652e0be8d682b0a51bfff549627a398fba502f174c00c4a8d791f"},{"range":[37,40],"prefixes":3,"columns":551,"slots":45162,"bytes":678,"digest":"4848be8bc5c94b03f3f1cef9888cadcd1aa8d264dba25fd994916f308bf7961f"},{"range":[40,42],"prefixes":2,"columns":308,"slots":39339,"bytes":448,"digest":"d03ef40a90e67dbf55594cfdcb9c515bb0f4a0f8f05ec3db021813df477a0ee5"},{"range":[42,44],"prefixes":2,"columns":319,"slots":42237,"bytes":448,"digest":"3075b3d5d664b6f800dc60ebfaa7f3c3f290846aa24afe362a701a0ab6245766"},{"range":[44,46],"prefixes":2,"columns":329,"slots":45008,"bytes":448,"digest":"8baffc2f0f1a5b9791ecc6bd8735dfe2fa5329899b6fdd933c4a92ec56d70d16"},{"range":[46,48],"prefixes":2,"columns":341,"slots":48310,"bytes":448,"digest":"28699e0317068c131c53e3e9df0a628f83e832ceecf1aa47c6dc694e13ad9c9f"},{"range":[48,50],"prefixes":2,"columns":327,"slots":45750,"bytes":448,"digest":"e63ed88ef603153522c8b923766748193b1b32f4cf847751f00e686105279f0d"},{"range":[50,53],"prefixes":3,"columns":415,"slots":53793,"bytes":672,"digest":"ecc2e830b0efcd3b404319d1b3b141284a32afc02bbff9af73ae3038a32e6184"},{"range":[53,56],"prefixes":3,"columns":355,"slots":43502,"bytes":672,"digest":"d473d94572b799de761afad293cf6ec6b4ed0245b938ea776cd3ccfe320531f0"},{"range":[56,60],"prefixes":4,"columns":410,"slots":48444,"bytes":891,"digest":"11cc9e84409dc9528e2b9d3fb8be289710369b075362b353176ce840f2890844"},{"range":[60,65],"prefixes":5,"columns":448,"slots":51885,"bytes":1093,"digest":"0ec527f0d0c1301d7ec4dcb767216143676cf36f1a358a4b258ac11ed2f235a0"},{"range":[65,71],"prefixes":6,"columns":472,"slots":54708,"bytes":1302,"digest":"55a8d321cbc5583be579e6a16302fa6435cfb5e63f503525c8a06186b6f69b98"},{"range":[71,105],"prefixes":33,"columns":950,"slots":51008,"bytes":6998,"digest":"e54682e28c385de0980a9a27f707526c99c8a80ca42e6b717e7dc4120ec69d5f"},{"range":[105,109],"prefixes":4,"columns":284,"slots":44180,"bytes":897,"digest":"fc23ac48010a436bd409c352d7d8eaf701ef3cd07f699d7732e17fc7d2d905b8"},{"range":[109,113],"prefixes":4,"columns":326,"slots":53746,"bytes":894,"digest":"66dcc39ec6e80b45592f8dcf9491bf9b5dd7bb22df013a8322e7ab8f58030661"},{"range":[113,116],"prefixes":3,"columns":276,"slots":47901,"bytes":671,"digest":"57424fd3917b71fd5ddb4150f49dbd2ffb935cc7a6e4f9005ceea0ab4fdbc7a6"},{"range":[116,120],"prefixes":4,"columns":298,"slots":50255,"bytes":894,"digest":"770d56954fec0cbb9cd085c32638e5df5a7771e1aafb452f0eb063a0b6f44d68"},{"range":[120,129],"prefixes":9,"columns":344,"slots":54298,"bytes":1990,"digest":"770f5ab85a8ed457f2204985fb477ecb981e0cde241ce5de1b211c4b95659a59"},{"range":[129,144],"prefixes":14,"columns":152,"slots":23356,"bytes":3037,"digest":"88677e0f3389d80122d96705c69496c8f182d8dac7d0e25b418fc3082fd575ba"}];
const meta=META[Number(selector)-1];
const sha=x=>crypto.createHash('sha256').update(x).digest('hex');
const ck=(ok,m)=>{if(!ok)throw Error(m);};
const guard=()=>{ck(Date.now()-start<44000,'wall');ck(process.resourceUsage().maxRSS<=150*1024,'RSS');};
const max=(a,b)=>a>b?a:b,min=(a,b)=>a<b?a:b;
const ceil=(a,b)=>(a+b-1n)/b;
function floorSigned(a,b){ck(b>0n,'signed division denominator');return a>=0n?a/b:-ceil(-a,b);}
const bits=x=>{ck(x>0n,'bit length');return BigInt(x.toString(2).length);};
function n(x){const h=Number(x);ck(Number.isSafeInteger(h)&&BigInt(h)===x,'exact arithmetic counters');return h;}
let powMax=0n,prodMax=0n;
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
function doubleSign(b,c){
 const [hp,,up]=loc(p,b),[hq,,uq]=loc(q,c);
 return G*hp*hq>A*t*up*uq;
}
ck(G*p*q>A*t*(p-1n)*(q-1n),'exact positive mixed support');
ck(doubleSign(74n,72n),'frozen disjoint owner thresholds');
function readBounds(){
 const buf=Buffer.alloc(meta.bytes+1);let used=0,m;
 while((m=fs.readSync(0,buf,used,buf.length-used,null))>0){
  used+=m;ck(used<=meta.bytes,'oversize authenticated input');guard();
 }
 const raw=buf.subarray(0,used);
 ck(used===meta.bytes&&sha(raw)===meta.digest,'wrong selector input before local/terminal arithmetic');
 const str=raw.toString();
 ck(str.endsWith('\n'),'canonical selector input newline');
 const rows=str.slice(0,-1).split('\n').map(v=>JSON.parse(v)); 
 ck(rows.length===meta.prefixes,'selector prefix count');
 ck(rows.every((r,i)=>{
  const owner=(r.u===67&&r.v===79&&r.minF===1&&r.e>=1&&r.e<74)||
    (r.u===79&&r.v===67&&r.minF===74&&r.e>=1&&r.e<72&&r.e!==15&&r.e!==71);
  return Number.isSafeInteger(r.e)&&owner&&(i===0||r.u>rows[i-1].u||(r.u===rows[i-1].u&&r.e>rows[i-1].e));
 }),'off-selector or omitted prefix before local arithmetic');
 ck(rows.reduce((s,r)=>s+r.columns,0)===meta.columns&&rows.reduce((s,r)=>s+r.slots,0)===meta.slots,'selector exact quota');
 return rows;
}
function plan(Bd){
 const {u,e,v,minF}=Object.fromEntries(['u','e','v','minF'].map(k=>[k,BigInt(Bd[k])]));
 ck(u===67n||(u===79n&&e!==15n&&e!==71n),'reject pilot before local arithmetic');
 const jobs=[];
 guard();
 const [hu,su,uu]=loc(u,e),H=G*hu,S=J*su,W=A*t*uu,M=H+S,w=v-1n;
 const numer=H*v,target=W*w,g=numer-target;
 ck(A<rMin&&e+1n<rMin&&u<rMin&&v<rMin,'exceptional r dividing target impossible');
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
  const d=hi-1n,gmin=lo*eta-Q,Nmax=d*P+Q;
  ck(gmin>0n&&Nmax>82n*gmin,'affine endpoint lower prime condition');
  const broad=bits(2n*(H*d*(f+1n)+S))+f*bits(v);
  const rbits=R?min(bits(R),bits(Nmax)-bits(gmin)+2n):min(broad,bits(Nmax)-bits(gmin)+2n);
  ck(rbits>0n,'positive last-base bit bound');
  columns++;slots+=hi-lo+1n;peakF=max(peakF,f);peakD=max(peakD,d);
  peakRbits=max(peakRbits,rbits);peakPowerBits=max(peakPowerBits,rbits*d);
  ck(slots<=2000000n,'prospective per-prefix slot quota');
  const owner=[u,e,v,f,lo,hi,rbits,rbits*d].map(n);
  jobs.push({owner,f,lo,hi,P,Q,Wp:W*uv,eta,rbits,powBits:rbits*d,R});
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
  R=1n+numer/(-g);ck(R<=2000000n,'bounded last base envelope');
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
 const bounds=Object.fromEntries(Object.entries({u,e,v,minF,sign:g>0n?1:-1,par,Fraw,F,R,k,Dcap,rawColumns,rawSlots,columns,slots,peakF,peakD,peakRbits,peakPowerBits,tail}).map(([key,value])=>[key,typeof value==='bigint'?n(value):value]));
 ck(JSON.stringify(bounds)===JSON.stringify(Bd)&&jobs.length===Bd.columns,'immutable exact prefix bounds mismatch');
 return {Bd,jobs};
}

const bounds=readBounds(), plans=bounds.map(plan);
const ownerGroups=plans.map(p=>[p.Bd.u,p.Bd.e,p.jobs.map(j=>j.owner)]);
const ownerDigest=sha(ownerGroups.flatMap(x=>x[2].map(a=>a.join(',')+'\n')).join(''));
ck(plans.reduce((s,p)=>s+p.jobs.length,0)===meta.columns,'exact owner count');

const OWN={"1":"7e7337dd0896fa630aab8fafabb68f8443a18c8912c163efef1e840cca5dba66","2":"acd0c283aa7d868f000e48f157ed910a3076dd294ed3013b5d27fd67df2648f8","3":"5cc971a25c6a47db798cf1af02d687d1cd71978c6268a2e482a8f4ceb156d439","4":"04653d39802a15319988a2cdc6596576984a562af94bfdb6c2de98747cfa98a0","5":"886b4125bac203e00bf31a046206a58b259338eefb8765443d9936893b96b1a6","6":"24a096eb1db06330b29450e38afe553a49d5b8a07853792aac4374c8d6f37cdb","7":"a339db78088c7b84b714ff2dbd579c43e9e869f1092553f33d3945cb1e42d518","8":"667d70554f7a22ad01a1ebd0fe9fb769b8f03591439028e4ba8a90e93fe3f101","9":"5ad8f9f3dfb8105bad8ef9c83c2c766c74ad60d3524a99232f4baf8c8447ef9d","10":"4341a884a10c05177b5d878725ef4dcebeab942783ef252c152f05378e0a2f69","11":"ac72555693d622246250902b353e3fc6ea4616523536dbf83240808b36fe07e4","12":"d99e8140c8e42165e98d12b67cdaa5f2091c812d8dfa8aae7198590309b49402","13":"fc9dd80ac121ab737b040540765f54c9e716e6d408c082061aadf34b53d76cbf","14":"45fbf63628fd0bf614f7ab27870aeb87446c39fac1fa5a92ab9582d4eec78bb2","15":"09538eebeff92e3d85d72472e7aaf4cde1780541386391f4b32a6219535010f9","16":"3dd57c4ae86e93118ccbf1d90cf8a8db1118505210955d16a56be6d1539ea5b1","17":"4163f50b4984361be689b790b0de299751721edf82fbba2686b10f5d6a078219","18":"d81357ad3baa388f139b3244990c65577f564ba67dd297403d5f04441f412c84","19":"c6f3f138771b90df3c7a788cd7911c9e81516db81b19821c6f9e8ca86a66ee40","20":"2a1793028facea14bb056806c10d61aa503f98977c0d6446650edf35e83b871d","21":"0cf9ba8eeba46e9ceb891391c0327dbe62241d37a2858c108fd5e2cbd8153e8d"};
ck(ownerDigest===OWN[selector],'immutable owner plan mismatch before terminal arithmetic');
const SMALL=[2n,3n,5n,7n,11n,13n,17n,19n,23n,29n,31n,37n,41n,43n,47n,53n,59n,61n,67n,71n,73n,79n,83n,89n,97n,101n,103n,107n,109n,113n,127n];
const GATES=['smallComposite','zeroCoefficient','valuationBit','notDivisibleByR','notDivisibleByPower','nonzeroResidual','cofactorCompositeAfterZero'];
let selectorSlots=0,fullComp=0,exactWitnesses=0;
const residualRows=[];
const groupGate=Object.fromEntries(GATES.map(k=>[k,0]));
function fallbackFactor(r){
 ck(bits(r)<=37n,'fallback deterministic factor guard');
 for(let d=129n;d*d<=r;d+=2n){
  if((d&1023n)===1n)guard();
  if(r%d===0n)return d;
 }
 return 0n;
}
function run(plan){
 const {Bd,jobs}=plan;
 const rays=crypto.createHash('sha256'),windows=crypto.createHash('sha256');
 const counts=Object.fromEntries(GATES.map(k=>[k,0]));
 let entered=0,compOrig=0,compScaled=0,maxR=0n,maxD=0n,maxZBits=0n,maxYBits=0n;
 for(const job of jobs){
  const {owner,f,lo,hi,P,Q,Wp,eta,rbits,powBits,R}=job;
  const before=GATES.map(k=>counts[k]),old=entered;
  for(let D=lo;D<=hi;D++){
   guard();entered++;selectorSlots++;
   ck(entered<=Bd.slots&&selectorSlots<=meta.slots&&D>=2n&&D<20000n&&f>=BigInt(Bd.minF)&&f<=BigInt(Bd.F),'exact row/selector/owner quota');
   const d=D-1n,g=D*eta-Q,N=d*P+Q;
   ck(g>0n&&N>82n*g&&(!R||N<=R*g),'authenticated affine endpoint guard');
   const r=ceil(N,g);
   ck(r>=rMin&&r>q&&(!R||r<=R)&&bits(r)<=rbits&&bits(r)<=37n&&bits(r)*d<=powBits,'exact recovered base and bit guard');
   ck((r-1n)*g<N&&N<=r*g,'exact last ceiling');
   maxR=max(maxR,r);maxD=max(maxD,d);
   let factor=0n,Z=0n,Theta=0n,zBits=0n,yBits=0n;
   function record(gate,direct='',scaled=''){
    counts[gate]++;groupGate[gate]++;
    rays.update([Bd.u,Bd.e,Bd.v,f,D,g.toString(16),N.toString(16),r,factor,Z.toString(16),Theta.toString(16),zBits,yBits,gate,direct,scaled].join(',')+'\n');
   }
   for(const d of SMALL)if(d<r&&r%d===0n){factor=d;break;}
   if(factor){ck(factor>1n&&factor<r&&r%factor===0n,'proper divisor proof');record('smallComposite');continue;}
   const w=r-1n;
   Z=w*Q-P;Theta=Wp*w-r*P;
   if((Z===0n)!==(Theta===0n)){record('zeroCoefficient');continue;}
   if(Z!==0n){
    zBits=bits(Z<0n?-Z:Z);maxZBits=max(maxZBits,zBits);
    if(d>=zBits){record('valuationBit');continue;}
    if(Z%r!==0n){record('notDivisibleByR');continue;}
   }
   ck(d+1n<20000n,'strict last power exponent cap before multiplication');
   const Y=pow(r,d);yBits=bits(Y);maxYBits=max(maxYBits,yBits);
   ck(yBits<=powBits,'observed last power too wide');
   if(Z%Y!==0n){record('notDivisibleByPower');continue;}
   const [hr,sr,ur]=loc(r,d);
   compOrig++;const direct=P*hr+Q*sr-Wp*ur;
   compScaled++;const scaled=(r*Y-1n)*Z-w*D*Y*Theta;
   ck(scaled===w*w*direct,'signed dual residual mismatch');
   residualRows.push([Bd.u,Bd.e,Bd.v,n(f),n(D),n(r),String(direct),String(scaled)]);
   if(direct!==0n){record('nonzeroResidual',String(direct),String(scaled));continue;}
   // An exact integer equality is only a witness after deterministic primality.
   factor=fallbackFactor(r);
   if(factor){ck(factor>1n&&factor<r&&r%factor===0n,'proper late divisor proof');record('cofactorCompositeAfterZero','0','0');continue;}
   exactWitnesses++;
   throw Error('verified witness [u,e,v,f,r,d,direct,scaled]='+[Bd.u,Bd.e,Bd.v,f,r,d,direct,scaled].join(','));
  }
  const delta=GATES.map((k,i)=>counts[k]-before[i]);
  ck(entered-old===n(hi-lo+1n)&&delta.reduce((a,b)=>a+b,0)===n(hi-lo+1n),'per-window gate arithmetic');
  windows.update(owner.join(',')+','+delta.join(',')+'\n');
 }
 ck(entered===Bd.slots&&Object.values(counts).reduce((a,b)=>a+b,0)===entered&&compOrig===compScaled&&compOrig===counts.nonzeroResidual+counts.cofactorCompositeAfterZero,'exact per-prefix gate arithmetic');
 fullComp+=compOrig;
 return {u:Bd.u,e:Bd.e,n:entered,columns:Bd.columns,counts,compOrig,compScaled,maxR:n(maxR),maxD:n(maxD),maxZBits:n(maxZBits),maxYBits:n(maxYBits),boundsDigest:sha(JSON.stringify(Bd)+'\n'),rayDigest:rays.digest('hex'),windowDigest:windows.digest('hex')};
}
const rows=plans.map(run);
ck(selectorSlots===meta.slots&&Object.values(groupGate).reduce((a,b)=>a+b,0)===selectorSlots&&!exactWitnesses,'exact selector gate accounting');
const compact=rows.map(j=>[j.u,j.e,j.n,j.columns,GATES.map(k=>j.counts[k]),j.compOrig,j.compScaled,j.maxR,j.maxD,j.maxZBits,j.maxYBits,j.boundsDigest,j.rayDigest,j.windowDigest]);
const sums={selector,range:meta.range,authenticatedInput:meta.digest,ownerDigest,prefixes:rows.length,columns:meta.columns,slots:selectorSlots,gates:groupGate,compOrig:fullComp,compScaled:fullComp,exactWitnesses,largestR:Math.max(...rows.map(x=>x.maxR)),largestD:Math.max(...rows.map(x=>x.maxD)),largestZBits:Math.max(...rows.map(x=>x.maxZBits)),largestYBits:Math.max(...rows.map(x=>x.maxYBits)),actualExponent:n(powMax),gateDigest:sha(rows.map(r=>JSON.stringify([r.u,r.e,r.n,r.columns,r.counts,r.compOrig,r.compScaled])+'\n').join('')),rayDigest:sha(rows.map(r=>JSON.stringify([r.u,r.e,r.rayDigest])+'\n').join('')),windowDigest:sha(rows.map(r=>JSON.stringify([r.u,r.e,r.windowDigest])+'\n').join('')),receiptDigest:sha(rows.map(x=>JSON.stringify(x)+'\n').join('')),compactDigest:sha(compact.map(x=>JSON.stringify(x)+'\n').join(''))};
guard();
console.log(JSON.stringify({...sums,rows:compact,residualRows,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start}));
