'use strict';
// v2=36 A245212 near-pair arithmetic-only complement catalog. No terminal mode.
// No r candidate recuperation, congruence or terminal exponent equality.
const A=37n,t=1n<<A,G=36n*t+1n,J=t-1n,p=59n,q=97n,rMin=101n;
const start=Date.now(),crypto=require('node:crypto');
const argv=process.argv.slice(2);
if(argv.length!==1||argv[0]!=='catalog')throw Error('only arithmetic complement catalog');
const fs=require('node:fs');let buf='',catCols=0,catSlots=0,excCols=0,excSlots=0,catPrefixes=0;
let parentPrefixOwnerHash=crypto.createHash('sha256');
function catalog(row){
 buf+=row;
 if(buf.length>=32768){fs.writeSync(1,buf);buf='';}
}
const ck=(ok,m)=>{if(!ok)throw Error(m);};
const guard=()=>{ck(Date.now()-start<44000,'wall');ck(process.resourceUsage().maxRSS<=150*1024,`RSS ${process.resourceUsage().maxRSS}`);};
const max=(a,b)=>a>b?a:b,min=(a,b)=>a<b?a:b;
const ceil=(a,b)=>(a+b-1n)/b;
function floorSigned(a,b){ck(b>0n,'signed division denominator');return a>=0n?a/b:-ceil(-a,b);}
const bits=x=>{ck(x>0n,'bit length');const h=x.toString(16),lead=parseInt(h[0],16);return BigInt(4*(h.length-1)+32-Math.clz32(lead));};
function n(x){const h=Number(x);ck(Number.isSafeInteger(h)&&BigInt(h)===x,'exact arithmetic counters');return h;}
let powMax=0n,prodMax=0n,bitPassMax=0n;
function pow(v,e){ck(0n<=e&&e<20000n,'strict materialized exponent cap');powMax=max(powMax,e);return v**e;}
const localCache={59:[],97:[]};
function loc(v,e){
 ck(e>=1n&&e+1n<20000n&&e<1600n&&(v===59n||v===97n),'local cached exponent bound');
 const a=localCache[n(v)],i=n(e);
 if(a[i]!==undefined)return a[i];
 const X=pow(v,e),U=(e+1n)*X,S=(v*X-1n)/(v-1n);
 powMax=max(powMax,e+1n);
 return a[i]=[(v*U-S)/(v-1n),S,U];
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
let E=1n;while(E<=512n&&!doubleSign(E,E))E*=2n;
ck(E===512n&&doubleSign(511n,423n),'positive-near classification and exact disjoint split');
// A cutoff with smaller sum would extend to a pair with sum 933.
for(let b=1n;b<933n;b++)ck(!doubleSign(b,933n-b),'511+423 is minimal in total cap');
const outRows=[],columnHash=crypto.createHash('sha256');
for(const [u,v,minF,eCap] of [[p,q,1n,511n],[q,p,511n,423n]])for(let e=1n;e<eCap;e++){
 guard();
 const [hu,su,uu]=loc(u,e),H=G*hu,S=J*su,W=A*t*uu,M=H+S,w=v-1n;
 const numer=H*v,target=W*w,g=numer-target;
 // If a true prime r divides W, it divides e+1, and H/S>e>=r-1.
 // The documented sign extension then gives I<0 and both ray brackets nonzero.
 ck(A<rMin&&u<rMin&&v<rMin&&G>J&&hu>e*su,'conditional divisibility-exception proof hypotheses');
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
  // Tighten via endpoint powers of two, not recovery of any last base.
  const gmin=lo*eta-Q;ck(gmin>0n,'positive last gap lower endpoint');
  function logFloor(D){
   const g=D*eta-Q,N=(D-1n)*P+Q;
   ck(g>0n&&N>(rMin-1n)*g,'exact affine endpoint');
   const k=bits(N)-bits(g);
   ck(k>=1n&&k<20000n,'endpoint comparison size');
   return N<(g<<k)?k-1n:k;
  }
  const pb=bits(P),qb=bits(Q);
  let rbits=0n, passes=0n;
  for(;;){
   if(hi<lo)return;
   passes++;ck(passes<=10000n,'finite decreasing bit-cut passes');
   const a0=logFloor(lo),b0=logFloor(hi),L=max(6n,min(a0,b0));
   rbits=max(a0,b0)+2n;
   if(R)rbits=min(rbits,bits(R));
   ck(rbits>L,'coherent power-of-two envelope');
   const Zhi=max(pb,rbits+qb),dCap=(Zhi-1n)/L;
   if(dCap+1n>=hi)break;
   hi=dCap+1n;
  }
  const d=hi-1n;bitPassMax=max(bitPassMax,passes);
  columns++;slots+=hi-lo+1n;peakF=max(peakF,f);peakD=max(peakD,d);
  peakRbits=max(peakRbits,rbits);peakPowerBits=max(peakPowerBits,rbits*d);
  ck(slots<=2000000n,'prospective per-prefix slot quota');
  const frozenCols=[u,e,v,f,lo,hi,rbits,rbits*d].join(',')+'\n';
  columnHash.update(frozenCols);
  if(u===59n&&e<=14n){excCols++;excSlots+=n(hi-lo+1n);}
  else {
   parentPrefixOwnerHash.update(frozenCols);
   const zCap=max(pb,rbits+qb);
   catalog('C,'+[u,e,v,f,lo,hi,rbits,rbits*d,zCap,R].join(',')+'\n');
   catCols++;catSlots+=n(hi-lo+1n);
  }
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
   for(let f=minF;f<=F;f++)account(f,f<k?Dcap:k);
  }
 }
 const row=Object.fromEntries(Object.entries({u,e,v,minF,sign:g>0n?1:-1,par,Fraw,F,R,k,Dcap,rawColumns,rawSlots,columns,slots,peakF,peakD,peakRbits,peakPowerBits,tail}).map(([key,value])=>[key,typeof value==='bigint'?n(value):value]));
 outRows.push(row);
 if(u!==59n||e>14n){catalog('P,'+JSON.stringify(row)+','+parentPrefixOwnerHash.digest('hex')+'\n');catPrefixes++;parentPrefixOwnerHash=crypto.createHash('sha256');}
}
const groups=[59,97].flatMap(u=>[-1,1].map(sign=>{
 const rows=outRows.filter(r=>r.u===u&&r.sign===sign),sum=k=>rows.reduce((a,r)=>a+r[k],0),mx=k=>Math.max(...rows.map(r=>r[k]));
 return {u,sign,prefixes:rows.length,nonempty:rows.filter(r=>r.slots>0).length,rawColumns:sum('rawColumns'),rawSlots:sum('rawSlots'),columns:sum('columns'),slots:sum('slots'),maxRawF:mx('Fraw'),maxFCap:mx('F'),maxR:mx('R'),maxK:mx('k'),maxF:mx('peakF'),maxD:mx('peakD'),maxRbits:mx('peakRbits'),maxPowerBits:mx('peakPowerBits'),peakSlots:mx('slots')};
}));
const digest=crypto.createHash('sha256').update(outRows.map(r=>JSON.stringify(r)+'\n').join('')).digest('hex');
const receipt={orderedPair:[59,97],doubling:n(E),cap:[511,423],prefixes:outRows.length,groups,totalRawSlots:groups.reduce((a,r)=>a+r.rawSlots,0),totalSlots:groups.reduce((a,r)=>a+r.slots,0),columnDigest:columnHash.digest('hex'),rowDigest:digest,maxMaterializedExponent:n(powMax),parityFloorMax:n(prodMax),maximumBitClipPasses:n(bitPassMax),terminalTests:0};
ck(receipt.prefixes===932,'disjoint prefix count');
const blocks=[];
const blockData=[];
const sha=lines=>crypto.createHash('sha256').update(lines).digest('hex');
for(let i=0;i<outRows.length;i+=48){
 const rows=outRows.slice(i,i+48),sum=k=>rows.reduce((a,r)=>a+r[k],0),mx=k=>Math.max(...rows.map(r=>r[k]));
 const data=rows.map(r=>JSON.stringify(r)+'\n').join('');
 ck(Buffer.byteLength(data)<=26000,'review block too large');
 blockData.push(data);
 blocks.push({range:[i,i+rows.length],first:[rows[0].u,rows[0].e],last:[rows.at(-1).u,rows.at(-1).e],cols:sum('columns'),slots:sum('slots'),maxRbits:mx('peakRbits'),maxPowerBits:mx('peakPowerBits'),bytes:Buffer.byteLength(data),sha:sha(data)});
}
const small=outRows.filter(r=>r.slots).sort((a,b)=>a.slots-b.slots||a.u-b.u||a.e-b.e).slice(0,1);
const result={...receipt,mixedPoles:0,lateBranches:0,exceptionHandling:'uniform nonvanishing for r dividing W by strict positivity',suggested:small,blocks};
const PIN={"orderedPair":[59,97],"doubling":512,"cap":[511,423],"prefixes":932,"groups":[{"u":59,"sign":-1,"prefixes":295,"nonempty":295,"rawColumns":142343,"rawSlots":35361541,"columns":142326,"slots":26451469,"maxRawF":0,"maxFCap":1479,"maxR":294757782,"maxK":284,"maxF":1479,"maxD":297,"maxRbits":19,"maxPowerBits":5377,"peakSlots":403032},{"u":59,"sign":1,"prefixes":215,"nonempty":215,"rawColumns":148989,"rawSlots":108627830,"columns":148986,"slots":49124378,"maxRawF":54044,"maxFCap":995,"maxR":0,"maxK":0,"maxF":995,"maxD":517,"maxRbits":41,"maxPowerBits":11517,"peakSlots":350181},{"u":97,"sign":-1,"prefixes":177,"nonempty":62,"rawColumns":11389,"rawSlots":2221073,"columns":11389,"slots":2221073,"maxRawF":0,"maxFCap":1017,"maxR":3621814,"maxK":219,"maxF":1017,"maxD":218,"maxRbits":17,"maxPowerBits":3706,"peakSlots":110526},{"u":97,"sign":1,"prefixes":245,"nonempty":245,"rawColumns":44636,"rawSlots":42439284,"columns":44635,"slots":15676760,"maxRawF":339095,"maxFCap":920,"maxR":0,"maxK":0,"maxF":920,"maxD":425,"maxRbits":39,"maxPowerBits":9603,"peakSlots":149179}],"totalRawSlots":188649728,"totalSlots":93473680,"columnDigest":"3f130c4c6ef676b4e4d4bbd62e24704736d7c194df7e7c93cd88ca68c2ad672b","rowDigest":"ac2f17b6aa7f6ec6f781bf3ba652e19d2203a594e9df8208f2952c83197e68a1","maxMaterializedExponent":1480,"parityFloorMax":14,"maximumBitClipPasses":3,"terminalTests":0,"mixedPoles":0,"lateBranches":0,"exceptionHandling":"uniform nonvanishing for r dividing W by strict positivity","suggested":[{"u":59,"e":1,"v":97,"minF":1,"sign":-1,"par":9,"Fraw":0,"F":21,"R":116,"k":12,"Dcap":21,"rawColumns":21,"rawSlots":325,"columns":6,"slots":10,"peakF":21,"peakD":20,"peakRbits":7,"peakPowerBits":140,"tail":0}],"blocks":[{"range":[0,48],"first":[59,1],"last":[59,48],"cols":4081,"slots":166585,"maxRbits":12,"maxPowerBits":900,"bytes":10405,"sha":"e247b27e22376203b44b55342384368efd69a383ebb2c00d5e5cb60c0d930f5e"},{"range":[48,96],"first":[59,49],"last":[59,96],"cols":10595,"slots":845879,"maxRbits":14,"maxPowerBits":1610,"bytes":10763,"sha":"d63b5985c6ecdb62a746970dae12601c50de4184dcbba86167af3c724ba0b889"},{"range":[96,144],"first":[59,97],"last":[59,144],"cols":17539,"slots":2103392,"maxRbits":15,"maxPowerBits":2338,"bytes":10930,"sha":"8345301ffa57a2ae6b1a9deed99d07ea5de4cad80583939c0db94be365051dc3"},{"range":[144,192],"first":[59,145],"last":[59,192],"cols":25007,"slots":4003365,"maxRbits":15,"maxPowerBits":3000,"bytes":10984,"sha":"bc8d7cee2e2f22b4c7ab9eedc76610bea67d09d240ed6cfab2fbbe6f1e700fd4"},{"range":[192,240],"first":[59,193],"last":[59,240],"cols":33232,"slots":6648797,"maxRbits":17,"maxPowerBits":3893,"bytes":11040,"sha":"6edf3287748943fd3313e8cc2eecf9b4ee9db7cc410e21432786c8ea0825fc40"},{"range":[240,288],"first":[59,241],"last":[59,288],"cols":43581,"slots":10481024,"maxRbits":18,"maxPowerBits":4914,"bytes":11109,"sha":"3d06ead370bd77639104ace8cb45f5f3d48a1d70f2ccba739bd25f1c455d4910"},{"range":[288,336],"first":[59,289],"last":[59,336],"cols":44421,"slots":14575763,"maxRbits":19,"maxPowerBits":9728,"bytes":11046,"sha":"41970e4b025f87849a72f41bacd1f1dda2f8bf7878602bb8ff19a478783e006e"},{"range":[336,384],"first":[59,337],"last":[59,384],"cols":43989,"slots":15162688,"maxRbits":38,"maxPowerBits":11517,"bytes":11007,"sha":"36d8d525c413fe6c05dd2893b86e32f6df5499bb796d0618f1906a2dad83ea97"},{"range":[384,432],"first":[59,385],"last":[59,432],"cols":31249,"slots":9800113,"maxRbits":41,"maxPowerBits":9620,"bytes":10975,"sha":"356b7a14db43bcdd60da5743b4f48d37cacad05a9389c814a36bbb67b59a49f7"},{"range":[432,480],"first":[59,433],"last":[59,480],"cols":24362,"slots":7572965,"maxRbits":39,"maxPowerBits":8568,"bytes":10944,"sha":"31cd357147df7b12d56b11604eee8a00e6ce0e9c1ab0e4927b846e83bd016a66"},{"range":[480,528],"first":[59,481],"last":[97,18],"cols":13256,"slots":4215276,"maxRbits":41,"maxPowerBits":8784,"bytes":10522,"sha":"5a4a89be66d748774bd0d90538c83a87e00a5622133c6963899b467237708055"},{"range":[528,576],"first":[97,19],"last":[97,66],"cols":0,"slots":0,"maxRbits":0,"maxPowerBits":0,"bytes":9947,"sha":"5e5bd131e505b78cb87c58d06488a19691c20061c46a873f6f7d06a1f8d22615"},{"range":[576,624],"first":[97,67],"last":[97,114],"cols":0,"slots":0,"maxRbits":0,"maxPowerBits":0,"bytes":10063,"sha":"ce0994c253378945e2aa855a84b116505e7010783cbabe2e95f8325c36df346b"},{"range":[624,672],"first":[97,115],"last":[97,162],"cols":5981,"slots":1088249,"maxRbits":17,"maxPowerBits":3383,"bytes":10987,"sha":"f7c1e9639affe6003a1c56b972abd65e989c7df7570fa7d41e38c98368ed2250"},{"range":[672,720],"first":[97,163],"last":[97,210],"cols":11453,"slots":3252697,"maxRbits":18,"maxPowerBits":6984,"bytes":11060,"sha":"908fb672019a689210dba49cbb34a82a7cd08be9233343553db3b5f6f291b661"},{"range":[720,768],"first":[97,211],"last":[97,258],"cols":15266,"slots":5646339,"maxRbits":21,"maxPowerBits":8253,"bytes":11094,"sha":"734ec0416352dd405ce428ae8d2d567abdf608403ca342ba8bb394be83329644"},{"range":[768,816],"first":[97,259],"last":[97,306],"cols":14295,"slots":5010072,"maxRbits":38,"maxPowerBits":9603,"bytes":11061,"sha":"88fafbd8d450a6f509535700a26c3e1028052d73d2162326854fcc4bc5e13557"},{"range":[816,864],"first":[97,307],"last":[97,354],"cols":6438,"slots":2104068,"maxRbits":39,"maxPowerBits":9386,"bytes":11035,"sha":"c93af08c49c93bb771b98f4a336cee52a714cfa3dea280049bf590cbfe98219c"},{"range":[864,912],"first":[97,355],"last":[97,402],"cols":2381,"slots":737954,"maxRbits":37,"maxPowerBits":8155,"bytes":10870,"sha":"237fd4d0b26a9f7f58f0fdb4eb7e02ea5252cfd132f9822786e73a6a7c64e997"},{"range":[912,932],"first":[97,403],"last":[97,422],"cols":210,"slots":58454,"maxRbits":38,"maxPowerBits":8100,"bytes":4478,"sha":"c74f3b4ae28fe375c48b1ea66aed857b753e512c82ce2071d07508295ca212a6"}]};
ck(JSON.stringify(result)===JSON.stringify(PIN),'immutable compact manifest, column and every block hash');
guard();
ck(catCols===346807&&catSlots===93462837&&catPrefixes===918&&excCols===529&&excSlots===10843,'exact complement and previously closed region');
catalog('F,'+JSON.stringify({catCols,catSlots,catPrefixes,excCols,excSlots,rowDigest:result.rowDigest,columnDigest:result.columnDigest,maxMaterializedExponent:result.maxMaterializedExponent})+'\n');
if(buf)fs.writeSync(1,buf);
guard();
console.error(JSON.stringify({rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start}));
