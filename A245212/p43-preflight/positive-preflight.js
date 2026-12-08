'use strict';
// A245212 v2=36 p43 positive-mixed candidate-free envelopes; no terminal recovery.
const A=37n,t=1n<<A,G=36n*t+1n,J=t-1n,p=43n;
const start=Date.now(),crypto=require('node:crypto');
const planQ=[[47,2],[53,2],[59,4],[61,4],[67,4],[71,4],[73,4],[79,4],[83,4],[89,4],[97,8],[101,8],[103,8],[107,8],[109,8],[113,8],[127,8],[131,8],[137,16],[139,16],[149,16],[151,16],[157,16],[163,16],[167,16],[173,16],[179,16],[181,32],[191,32],[193,32],[197,32],[199,32],[211,32],[223,64],[227,64],[229,64],[233,128],[239,128],[241,128],[251,256],[257,1024]];
const PIN={"47":"93aeaa3118e0fd43d4a4aeb9d3eb1d2300af9558301de6c5137d38580b48a4bd","53":"e6566ed764256feb52a266aa0c520eb559acdcd49940ac235bbc22d0e8880307","59":"2380ed68ada3e8557b0a7a514f4c86c26042ac9cc63ad47e658f00dbe531d8fb","61":"4ea7165e37c019f15209924565bbc6f86103cf5d23ea79fc5fb10122be4fad76","67":"7c3fe950fd379df200687b12e74568a7bb2a189c6c71279810bfe706519f14cb","71":"29fc42aec8102ff5822554767369caa6a090290a9c6817409c391324f2d33644","73":"2cbe7709336dc8b1e07533bc6419c3d7da2502de1fd8e4d8fd79047428896156","79":"701dc8952b8f7eaf1d257dacfa96f273e8a094921a6ee268e82e2b04b10a76be","83":"8e97bea72c503f60bb8be377598bfc676a66055316a6551e58f9a92390a41172","89":"b84146e0178461dc5b7e85af1358f14d656abd6e2fe61f5b5557e65a621bed10","97":"64af9e53e73cd2a73da56604f109d27b1014c1f6ede4cef54dee13a7a838af2f","101":"6800c1bea5c5bbf5d225ac40f50b9341cb319e1b37abcb7a25e805ac056b3036","103":"f3721ad826e734a486e040dcd93545f9aa029b79f46e6e1e85d0ac4dd67317d8","107":"04f68dd5ac9b8297bf134617bab552d9ac374d96c6009697dfe5f1acd5801b76","109":"34bc8338eac80d1f433da811c525859e554236d240b7714ddaacd1f92d95ed26","113":"27990f65b54c201aca86e31eca25734a40b435c6a10905ccb7501ead0dcf5a1e","127":"802d7a3bc21f6850dbc0f289241f6d4bb84a0af443507b27f66b437a16c3570f","131":"60c6bad21a449b1f2bad8f6a125915db1bcaef953a0eb0d778026bd3e65f8247","137":"23bbd3aff316305ebb3550d4cf9f2bbc64d0c62339c24111e7e9da5882a3e0b5","139":"b2c80310edd7b2953374b31430b540bf819f10a68ebf39d11a5114446768a326","149":"fff616842fb99efa730f6181c483f5dda0419460ed4c66b610acc2f8f7cdee3c","151":"047fb14894d09f2e5e50440628378b9d6012d83fe7bdd5b6b953656a078e8283","157":"661d81966877069351b45dd000faed072ec8d1c488af220b6d77162edb9a979a","163":"3217db6a92cf6428f53dfb540b94aae8df59cfca15f2934993d4532a6ad5fddd","167":"fa47ca585e61c934e1cdab8f501764e83f49019aec9133c8cabd715ff63446f6","173":"c9433886417c41ae7becc7c6b8e39fecc18ab4603484022c00342bd234e86bdd","179":"e2e7dcf80b04a75fb589334e4040a957361db01da8bd3642954d36b2a8476766","181":"bbcee428151635c2d1711ee323841b0e0fcf24a1d5c631e49f27f5f2cded5533","191":"a8c1dc747ac96b9350f6ee392bba0eac62d07bb045eff3896728f08184f59177","193":"d17c82b2c342b6015a564f1dbd9c90f8a4296490e52e81fc298bf2d00940a578","197":"ee58285b0613bcd5af36c03bf2e5b2e1d7958a5c30315b82cf79b11398e49134","199":"ecc33397028648e86a24da9c299d6f5319d0070d3e08afcd9b6b9d5017dacc3b","211":"23df4cbe781093dfa009bee195f05816d491a8f8f5087df73e9e73b7e11ce05a","223":"cbc1bd2d200c4eae79ec0b279d1501d09441da6672ef49d73e30ffe55e7244e9","227":"3f0bfc17a64b9a49cbe49daa8982ea91a4ffb2f9ac3b5319b1d1b35e1527eaa8","229":"840164f36abe125a284ce02c7c8e946b770278df0cb8df84163f365328820501","233":"879eba4f714c4c3bb3d90f14eed0d2e751038a060ef0d13c72460cc277ecbbec","239":"4de422f68b73c122c4d36e4dd59e075f748e2e7dded9ec4d29cd6953527dd6a6","241":"ac2372f79071364148f3efc5c0c9f5fa09ae92bb359e125fea29609aa04a6658","251":"d105f10ed561b9555c593978c168b1f07f29d063a76876e48e0dc36bcee93ab3","257":"918931239112315a7cd63b3b4a748b5083359985b186ed6ed6899789907b28d8","envelope":"f7f6633a5796b2bc330228d3a593d35ca7557bfc40aa565f37f4695227c61b3a","ordinary":"4e2f6430673bfa8c257736424f0da7cb95e5af42d4899671841f141c8823c3b5","near-small":"fed7f1d59044c0586eeb110ba8c1da8a0dec7b79235093c878bd168ec3646529","detail257b1":"e173704e47a377456ede29b004bc0d71f2fafe6c469598b65d741df676736e97","detail257b2":"32c73535453ba0749c8d6e3560d6ad09747c9db6664a5177c7da93d040b29f01","detail257b3":"07daa33be56b657f2cc1dc6084475237e53018e8c3d94a1912ad93c326ae97c3","detail257b4":"eac14965945c0dfa08880fe89155fb90cf0bcb69e428f73d6a15b458c53778a8","detail257b5":"d15dd371c95a602f948d46aac53f9f06fbbf2b2cf368e5ab6f3e7308e310d167","detail257b6":"5d97e808abe5ad442b5ea7af627afb5e4c3ccd04a2b623dc7a7086b9d34982d0","detail257b7":"8f38562f92fed2021310988c370b7558f56d02c6870aa07ac0cb4c4cc89d2fb0","detail257b8":"02e55fbcacd2d2e4fe974b8a7ff2668e2edae9547398163f4c8cf103948a14b7"};
const argv=process.argv.slice(2);
const ck=(ok,m)=>{if(!ok)throw Error(m);};
const guard=()=>{ck(Date.now()-start<44000,'wall');ck(process.resourceUsage().maxRSS<=150*1024,'RSS');};
const max=(a,b)=>a>b?a:b,min=(a,b)=>a<b?a:b;
const ceil=(a,b)=>(a+b-1n)/b;
function floorSigned(a,b){ck(b>0n,'signed division denominator');return a>=0n?a/b:-ceil(-a,b);}
const bits=x=>{ck(x>0n,'bit length');const h=x.toString(16),lead=parseInt(h[0],16);return BigInt(4*(h.length-1)+32-Math.clz32(lead));};
function n(x){const h=Number(x);ck(Number.isSafeInteger(h)&&BigInt(h)===x,'exact arithmetic counters');return h;}
let powMax=0n,prodMax=0n,bitPassMax=0n;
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

const select=argv[0],mode=argv[1]||'summary',isQ=planQ.some(p=>String(p[0])===select),coarse=select==='envelope';
const detail=/^detail257b([1-8])$/.exec(select),detailBlock=detail?Number(detail[1]):0;
ck((argv.length===1&&(['envelope','ordinary','near-small'].includes(select)||detailBlock||isQ))||(isQ&&mode==='rows'&&argv.length===2)||(isQ&&select!=='257'&&mode==='columns'&&argv.length===4&&argv.slice(2).every(s=>/^(?:0|[1-9][0-9]{0,3})$/.test(s))),'only all, one ordinary q, or q rows / q columns lo hi');
const results=[],selectedRows=[],selectedColumns=[];
function nextPrime(v){
 for(let r=v+2n;r<=v+32n;r+=2n){
  let ok=true;for(let s=3n;s*s<=r;s+=2n)if(r%s===0n){ok=false;break;}
  if(ok)return r;
 }
 throw Error('ordered minimal third-prime baseline');
}
for(const [q0,Epin] of planQ){
 if(!(coarse||select==='ordinary'&&Epin<=64||select==='near-small'&&Epin>64&&q0!==257||detailBlock&&q0===257||select===String(q0)))continue;
 const cheap=coarse||q0===257&&!detailBlock;
 const q=BigInt(q0),rMin=nextPrime(q),rMinBits=bits(rMin);
 let maxZbits=0n,cornerCount=0,exceptionCount=0;
 const cornerPrefixes=[];
 function doubleSign(b,c){
  const [hp,,up]=loc(p,b),[hq,,uq]=loc(q,c);
  return G*hp*hq>A*t*up*uq;
 }
 ck(G*p*q>A*t*(p-1n)*(q-1n),'exact positive mixed support');
 let E=1n;while(E<=1024n&&!doubleSign(E,E))E*=2n;
 ck(E===BigInt(Epin),'exact first doubled cutoff, ordinary/near class');
 let bCap=0n,cCap=0n,c=2n*E,best=2n*E+1n,imb=2n*E;
 const gap0=x=>x<0n?-x:x;
 for(let b=1n;b<2n*E;b++){
  if(b%64n===0n)guard();
  // The least passing c never increases with b. E+E is a certified cap pair.
  while(c>1n&&doubleSign(b,c-1n))c--;
  if(c>=2n*E||!doubleSign(b,c))continue;
  if(b+c<best||b+c===best&&gap0(b-c)<imb){bCap=b;cCap=c;best=b+c;imb=gap0(b-c);}
 }
 ck(bCap>0n&&cCap>0n&&doubleSign(bCap,cCap),'thin disjoint minimum cap');
 const totalCalls=n(bCap+cCap-2n);
 const prefixLo=detailBlock?200*(detailBlock-1):0,prefixHi=detailBlock?Math.min(totalCalls,200*detailBlock):totalCalls;
 if(detailBlock)ck(q===257n&&bCap===1094n&&cCap===463n&&prefixLo<prefixHi,'absolute q257 prefix-domain pin');
 let ordinal=0;
 const outRows=[],columnHash=crypto.createHash('sha256');
 for(const [u,v,minF,eCap] of [[p,q,1n,bCap],[q,p,bCap,cCap]])for(let e=1n;e<eCap;e++){
 const thisOrdinal=ordinal++;
 if(thisOrdinal<prefixLo||thisOrdinal>=prefixHi)continue;
 guard();
 const [hu,su,uu]=loc(u,e),H=G*hu,S=J*su,W=A*t*uu,M=H+S,w=v-1n;
 const numer=H*v,target=W*w,g=numer-target;
 ck(A<rMin&&u<rMin&&v<rMin&&G>J&&hu>e*su,'generic and exceptional nonvanishing hypotheses');
 if(e+1n>=rMin)exceptionCount++;
 ck(g!==0n,'mixed gap');const par=product(H,S,W);
 let Fraw=0n,F=0n,R=0n,k=0n,Dcap=0n,rawColumns=0n,rawSlots=0n,columns=0n,slots=0n,peakF=0n,peakD=0n,peakRbits=0n,peakPowerBits=0n,tail=0n;
 let lastF=-1n,HX=0n,SX=0n,WX=0n;
 const account=(f,hi)=>{
  ck(f<20000n&&hi<20000n,'prospective per-prefix resource guard');
  let lo=max(2n,ceil(par,f+1n));if(hi<lo)return;
  rawColumns++;rawSlots+=hi-lo+1n;
  // Advance the three scaled v-powers exactly; no repeated big-by-big product.
  ck(f+1n<20000n,'scaled local exponent ceiling');
  if(f===lastF+1n){HX*=v;SX*=v;WX*=v;}
  else {const X=pow(v,f);HX=H*X;SX=S*X;WX=W*X;}
  lastF=f;powMax=max(powMax,f+1n);
  const P=(v*(f+1n)*HX-(v*HX-H)/w)/w,Q=(v*SX-S)/w,eta=(f+1n)*WX-P;
  const pb=bits(P),qb=bits(Q);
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
  // Tighten via endpoint powers of two, not recovery of any last base.
  const gmin=lo*eta-Q;ck(gmin>0n,'positive last gap lower endpoint');
  function logFloor(D){
   const g=D*eta-Q,N=(D-1n)*P+Q;
   ck(g>0n&&N>(rMin-1n)*g,'exact affine endpoint');
   const k=bits(N)-bits(g);
   ck(k>=1n&&k<20000n,'endpoint comparison size');
   return N<(g<<k)?k-1n:k;
  }
  let rbits=0n, passes=0n;
  for(;;){
   if(hi<lo)return;
   passes++;ck(passes<=10000n,'finite decreasing bit-cut passes');
   const a0=logFloor(lo),b0=logFloor(hi),L=max(rMinBits-1n,min(a0,b0));
   rbits=max(a0,b0)+2n;
   if(R)rbits=min(rbits,bits(R));
   ck(rbits>L,'coherent power-of-two envelope');
   const Zhi=max(pb,rbits+qb),dCap=(Zhi-1n)/L;
   if(dCap+1n>=hi)break;
   hi=dCap+1n;
  }
  const d=hi-1n;maxZbits=max(maxZbits,max(pb,rbits+qb));bitPassMax=max(bitPassMax,passes);
  columns++;slots+=hi-lo+1n;peakF=max(peakF,f);peakD=max(peakD,d);
  peakRbits=max(peakRbits,rbits);peakPowerBits=max(peakPowerBits,rbits*d);
  ck(slots<=2000000n,'prospective per-prefix slot quota');
  const owner=[u,e,v,f,lo,hi,rbits,rbits*d].join(',')+'\n';
  columnHash.update(owner);
  if(isQ&&mode==='columns')selectedColumns.push(owner);
 };
 if(g>0n){
  Fraw=numer/(w*g)-1n;
  ck(Fraw>=0n&&Fraw<=1000000000000n&&H>S*w,'positive tail proof hypotheses');
  // Whole positive plane bounds C=f+1 and D=d+1, before the v-tail cut.
  const Cp=Fraw+1n,Dp=Fraw+2n+log(v,2n*M*(Fraw+1n)),Er=Dp*H+S*w;
  const Np=(Dp-1n)*H*v*w*Cp+S*v*w,Rp=2n*(Np+1n)+1n;
  const Z0=8n*(H*v*v*Cp+S*w*v*Rp);
  const cut=max(2n*Er,max(8n*Er*Rp*Rp,8n*Er*Z0));
  tail=log(v,cut,true)-1n;F=min(Fraw,tail);
  ck(F<20000n,'positive tail cap');
  if(cheap&&F>=minF){
   Dcap=F+2n+log(v,2n*M*(F+1n));
   ck(Dcap<20000n,'coarse positive d cap');
   columns=F-minF+1n;slots=columns*(Dcap-1n);
   peakF=F;peakD=Dcap-1n;
   // At a solution N/g <= N (the unscaled g is a positive integer),
   // and N <= 2 v^f (H d(f+1)+S).
   peakRbits=bits(2n*(H*peakD*(F+1n)+S))+F*bits(v);
   peakPowerBits=peakD*peakRbits;
   const pBits=bits(2n*H*(F+1n))+F*bits(v),qBits=bits(2n*S)+F*bits(v);
   maxZbits=max(maxZbits,max(pBits,peakRbits+qBits));
  }else if(!cheap)for(let f=minF;f<=F;f++){
   // Per-column bound on d itself via the mutual prime-ray divisibility.
   const Dhi=f+2n+log(v,2n*M*(f+1n));Dcap=max(Dcap,Dhi);
   account(f,Dhi);
  }
 }else{
  // S and H carry the same t*U normalization, so this is nu*v <= 2*gamma.
  if(S*v*w>2n*numer){
   // Four-vertex fallback: a finite solution needs the all-infinite corner
   // strictly above target if the all-one vertex is below it at rMin.
   const [hv,sv,uv]=loc(v,1n),[hr,sr,ur]=loc(rMin,1n);
   const margin=W*uv*ur-H*hv*hr-S*sv*sr;
   ck(margin>0n,'corner fallback is strict; no late negative branch');
   cornerCount++;cornerPrefixes.push([n(u),n(e),n(v),n(rMin),String(margin)]);
  }
  R=1n+numer/(-g);ck(R<=1000000000n,'bounded last base envelope');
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
   if(cheap&&F>=minF){
    const nf=max(0n,min(F,k-1n)-minF+1n),ng=F-minF+1n-nf;
    columns=nf+ng;slots=nf*(Dcap-1n)+ng*(k-1n);
    peakF=F;peakD=(nf?Dcap:k)-1n;peakRbits=bits(R);peakPowerBits=peakD*peakRbits;
    maxZbits=max(maxZbits,max(bits(2n*H*(F+1n)),peakRbits+bits(2n*S))+F*bits(v));
   }else if(!cheap)for(let f=minF;f<=F;f++)account(f,f<k?Dcap:k);
  }
 }
 outRows.push(Object.fromEntries(Object.entries({u,e,v,minF,sign:g>0n?1:-1,par,Fraw,F,R,k,Dcap,rawColumns,rawSlots,columns,slots,peakF,peakD,peakRbits,peakPowerBits,tail}).map(([key,value])=>[key,typeof value==='bigint'?n(value):value])));
}
 const totals=k=>outRows.reduce((a,b)=>a+b[k],0),mx=k=>Math.max(...outRows.map(r=>r[k]));
 const groups=[Number(p),Number(q)].flatMap(u=>[-1,1].map(sign=>{
  const rows=outRows.filter(r=>r.u===u&&r.sign===sign),sum=k=>rows.reduce((a,r)=>a+r[k],0),mx=(k)=>Math.max(0,...rows.map(r=>r[k]));
  return {u,sign,prefixes:rows.length,nonempty:rows.filter(r=>r.slots>0).length,columns:sum('columns'),slots:sum('slots'),maxRawF:mx('Fraw'),maxR:mx('R'),maxF:mx('peakF'),maxD:mx('peakD'),maxRbits:mx('peakRbits'),maxPowerBits:mx('peakPowerBits')};
 }));
 const rowDigest=crypto.createHash('sha256').update(outRows.map(r=>JSON.stringify(r)+'\n').join('')).digest('hex');
 ck(ordinal===totalCalls&&outRows.length===prefixHi-prefixLo,'disjoint exact prefix sum and selector ownership');
 if(isQ&&mode==='rows')selectedRows.push(...outRows);
 const suggested=outRows.filter(x=>x.slots).sort((a,b)=>a.slots-b.slots||a.u-b.u||a.e-b.e)[0];
 const candidateFree={q:q0,...(detailBlock?{prefixRange:[prefixLo,prefixHi]}:{}),E0:n(E),cap:[n(bCap),n(cCap)],thirdPrimeMinimum:n(rMin),prefixes:outRows.length,
  nonempty:outRows.filter(r=>r.slots>0).length,columns:totals('columns'),slots:totals('slots'),
  maxRawF:mx('Fraw'),maxR:mx('R'),maxF:mx('peakF'),maxD:mx('peakD'),maxRbits:mx('peakRbits'),maxZbits:n(maxZbits),
  maxPowerBits:mx('peakPowerBits'),maxPrefixSlots:mx('slots'),coarseEnvelope:cheap,cornerCount,cornerPrefixes,exceptionCount,rowDigest,columnDigest:columnHash.digest('hex'),suggested,groups};
 results.push(candidateFree);
}
const out={selector:select,leadPrime:43,ordinaryPairs:results.filter(q=>q.E0<=64).length,positiveNearPairs:results.filter(q=>q.E0>64).length,prefixes:results.reduce((a,r)=>a+r.prefixes,0),windows:results.reduce((a,r)=>a+r.columns,0),
 slots:results.reduce((a,r)=>a+r.slots,0),maxActualExponent:n(powMax),maximumParityFloor:n(prodMax),
 maximumBitClipPasses:n(bitPassMax),terminalTests:0,results};
ck(crypto.createHash('sha256').update(JSON.stringify(results)+'\n').digest('hex')===PIN[select],'frozen positive profile digest for exact selector');
guard();
if(mode==='rows')process.stdout.write(selectedRows.map(x=>JSON.stringify(x)+'\n').join(''));
else if(mode==='columns'){
 const [lo,hi]=argv.slice(2).map(Number);
 ck(0<=lo&&lo<hi&&hi<=selectedColumns.length&&hi-lo<=500,'exact half-open column fragment of at most 500 owners');
 process.stdout.write(selectedColumns.slice(lo,hi).join(''));
}else console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start}));
