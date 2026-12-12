'use strict';
// A245212 v2=36: exact two prefixes only, positive-near pair (67,79).
// Owner u=79, e=15 or e=71, other exponent f>=74.
const A=37n,t=1n<<A,G=36n*t+1n,J=t-1n,p=67n,q=79n,rMin=83n;
const start=Date.now(),crypto=require('node:crypto');
const argv=process.argv.slice(2),selector=argv[0];
ckArg();
function ckArg(){if(argv.length!==1||!['79,15','79,71'].includes(selector))throw Error('only two authorized (67,79) prefixes');}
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
ck(doubleSign(74n,72n),'immutable disjoint prefix ownership');
const frozenRows=[{"u":79,"e":15,"v":67,"minF":74,"sign":-1,"par":45,"Fraw":0,"F":79,"R":2360,"k":30,"Dcap":56,"rawColumns":6,"rawSlots":174,"columns":6,"slots":174,"peakF":79,"peakD":29,"peakRbits":12,"peakPowerBits":348,"tail":0},{"u":79,"e":71,"v":67,"minF":74,"sign":1,"par":45,"Fraw":74,"F":74,"R":0,"k":0,"Dcap":159,"rawColumns":1,"rawSlots":158,"columns":1,"slots":157,"peakF":74,"peakD":158,"peakRbits":29,"peakPowerBits":4582,"tail":255}];
const Bd=frozenRows.find(row=>'79,'+row.e===selector);
ck(!!Bd,'missing authorized immutable prefix');
const outRows=[],jobs=[],columnHash=crypto.createHash('sha256');
const u=79n,v=67n,minF=74n,e=BigInt(Bd.e);
{
 ck(e===15n||e===71n,'unauthorized prefix before any local arithmetic');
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
  columnHash.update(owner.join(',')+'\n');jobs.push({owner,f,lo,hi,P,Q,Wp:W*uv,eta,rbits,powBits:rbits*d,R});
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
 outRows.push(Object.fromEntries(Object.entries({u,e,v,minF,sign:g>0n?1:-1,par,Fraw,F,R,k,Dcap,rawColumns,rawSlots,columns,slots,peakF,peakD,peakRbits,peakPowerBits,tail}).map(([key,value])=>[key,typeof value==='bigint'?n(value):value])));
}

ck(outRows.length===1&&JSON.stringify(outRows[0])===JSON.stringify(Bd),'immutable exact arithmetic row mismatch');
const ownerDigest=columnHash.digest('hex'),owners=jobs.map(j=>j.owner);
ck(jobs.length===Bd.columns,'immutable exact column count');

const OWNER={"79,15":{"ownerDigest":"065bed2d87b6b8ddce67445bd78a9535faab44435745010e9cc1b9bd4a192af9","owners":[[79,15,67,74,2,30,12,348],[79,15,67,75,2,30,12,348],[79,15,67,76,2,30,12,348],[79,15,67,77,2,30,12,348],[79,15,67,78,2,30,12,348],[79,15,67,79,2,30,12,348]]},"79,71":{"ownerDigest":"932e23de5fb215598c0905161eb3f530e0a52ade27e2d0853ed47920d3f20726","owners":[[79,71,67,74,3,159,29,4582]]}};
ck(ownerDigest===OWNER[selector].ownerDigest&&JSON.stringify(owners)===JSON.stringify(OWNER[selector].owners),'owner windows changed before terminal');
const pinned={"79,15":{"selector":"79,15","bounds":{"u":79,"e":15,"v":67,"minF":74,"sign":-1,"par":45,"Fraw":0,"F":79,"R":2360,"k":30,"Dcap":56,"rawColumns":6,"rawSlots":174,"columns":6,"slots":174,"peakF":79,"peakD":29,"peakRbits":12,"peakPowerBits":348,"tail":0},"ownerDigest":"065bed2d87b6b8ddce67445bd78a9535faab44435745010e9cc1b9bd4a192af9","owners":[[79,15,67,74,2,30,12,348],[79,15,67,75,2,30,12,348],[79,15,67,76,2,30,12,348],[79,15,67,77,2,30,12,348],[79,15,67,78,2,30,12,348],[79,15,67,79,2,30,12,348]],"windowGates":[{"composite":26,"zeroCoefficient":0,"valuationBit":0,"notDivisible":3,"different":0},{"composite":24,"zeroCoefficient":0,"valuationBit":0,"notDivisible":5,"different":0},{"composite":27,"zeroCoefficient":0,"valuationBit":0,"notDivisible":2,"different":0},{"composite":27,"zeroCoefficient":0,"valuationBit":0,"notDivisible":2,"different":0},{"composite":24,"zeroCoefficient":0,"valuationBit":0,"notDivisible":5,"different":0},{"composite":25,"zeroCoefficient":0,"valuationBit":0,"notDivisible":4,"different":0}],"gates":{"composite":153,"zeroCoefficient":0,"valuationBit":0,"notDivisible":21,"different":0},"total":174,"compOriginal":0,"compScaled":0,"witnesses":0,"maxR":1579,"maxD":29,"maxZBits":627,"maxPowerBits":309,"actualExponent":80,"rayDigest":"13aa1073eb568abf5d3c371b811a88604bb62bbd66eb5e79114daf3f193e6856","receiptDigest":"b571dc0e0cb5a0cade02f3b1fe7778da7837e59dfecc09a867f3cdc7d48a8d05"},"79,71":{"selector":"79,71","bounds":{"u":79,"e":71,"v":67,"minF":74,"sign":1,"par":45,"Fraw":74,"F":74,"R":0,"k":0,"Dcap":159,"rawColumns":1,"rawSlots":158,"columns":1,"slots":157,"peakF":74,"peakD":158,"peakRbits":29,"peakPowerBits":4582,"tail":255},"ownerDigest":"932e23de5fb215598c0905161eb3f530e0a52ade27e2d0853ed47920d3f20726","owners":[[79,71,67,74,3,159,29,4582]],"windowGates":[{"composite":148,"zeroCoefficient":0,"valuationBit":0,"notDivisible":9,"different":0}],"gates":{"composite":148,"zeroCoefficient":0,"valuationBit":0,"notDivisible":9,"different":0},"total":157,"compOriginal":0,"compScaled":0,"witnesses":0,"maxR":1403919,"maxD":158,"maxZBits":952,"maxPowerBits":2747,"actualExponent":256,"rayDigest":"acb528cbf11b3ffad448ac9e8378babac9ae722ad28213c22dc8ae02664f0ee8","receiptDigest":"076bc17e0de76aeb4ebcd21d470b8fee1fc9f78fde5af8ea13c6c5cc64b69bf8"}};
const gates={composite:0,zeroCoefficient:0,valuationBit:0,notDivisible:0,different:0};
let total=0,compOriginal=0,compScaled=0,witnesses=0,maxRecovered=0n,maxZBits=0n,maxD=0n,maxPowerBits=0n;
const rayHash=crypto.createHash('sha256'),rows=[];
function properFactor(r){
 const ceiling=1n<<15n;
 if(r%2n===0n)return 2n;
 for(let a=3n;a*a<=r;a+=2n){
  ck(a<=ceiling,'deterministic prime trial guard');
  if((a&255n)===1n)guard();
  if(r%a===0n)return a;
 }
 return 0n;
}
const windowGates=[];
for(const j of jobs){
 const {P,Q,Wp,eta,f,lo,hi,R,rbits,powBits}=j;
 const local={composite:0,zeroCoefficient:0,valuationBit:0,notDivisible:0,different:0};
 for(let D=lo;D<=hi;D++){
  guard();total++;ck(total<=Bd.slots&&D>=2n&&D<20000n&&f>=minF&&f<=BigInt(Bd.F),'frozen owner/exponent quota');
  const d=D-1n,g=D*eta-Q,N=d*P+Q;
  ck(g>0n&&N>82n*g&&(!R||N<=R*g),'affine owner range/gap excludes this request');
  const r=ceil(N,g);
  ck(r>=rMin&&r>q&&(!R||r<=R)&&bits(r)<=rbits,'last base order/numeric/bit guard');
  ck((r-1n)*g<N&&N<=r*g,'exact unique ceiling formula');
  maxRecovered=max(maxRecovered,r);maxD=max(maxD,d);
  let factor=0n,Z=0n,Theta=0n,zBits=0n,yBits=0n;
  function rec(gate,a='',b=''){
   if(gate!=='witness'){gates[gate]++;local[gate]++;}
   rayHash.update([u,e,v,f,D,g,N,r,factor,Z,Theta,zBits,yBits,gate,a,b].join(',')+'\n');
   rows.push([n(f),n(D),n(r),n(factor),gate,n(zBits),n(yBits),String(a),String(b)]);
  }
  factor=properFactor(r);
  if(factor){ck(factor>1n&&factor<r&&r%factor===0n,'proper composite factor');rec('composite');continue;}
  const w=r-1n;
  Z=w*Q-P;Theta=Wp*w-r*P;
  ck(Wp%r!==0n&&Theta!==0n,'prime rho does not divide exact target');
  if(Z===0n){rec('zeroCoefficient');continue;}
  zBits=bits(Z<0n?-Z:Z);maxZBits=max(maxZBits,zBits);
  if(d>=zBits){rec('valuationBit');continue;}
  ck(bits(r)*d<=powBits&&d+1n<20000n,'strict trial-power size and exponent guard');
  const Y=pow(r,d);yBits=bits(Y);maxPowerBits=max(maxPowerBits,yBits);
  ck(yBits<=powBits,'observed last-power size exceeds plan');
  if(Z%Y!==0n){rec('notDivisible');continue;}
  const [hr,sr,ur]=loc(r,d);
  compOriginal++;const direct=P*hr+Q*sr-Wp*ur;
  compScaled++;const scaled=(r*Y-1n)*Z-w*D*Y*Theta;
  ck(scaled===w*w*direct,'signed original and scaled residual mismatch');
  if(direct===0n){witnesses++;rec('witness',direct,scaled);throw Error('verified witness '+[v,f,u,e,r,d,direct,scaled].join(','));}
  rec('different',direct,scaled);
 }
 ck(Object.values(local).reduce((a,b)=>a+b,0)===n(hi-lo+1n),'exact window accounting');
 windowGates.push(local);
}
ck(total===Bd.slots&&Object.values(gates).reduce((a,b)=>a+b,0)===total&&compOriginal===gates.different&&compScaled===compOriginal&&!witnesses,'exact prefix terminal accounting');
const receipt={selector,bounds:Bd,ownerDigest,owners,windowGates,gates,total,compOriginal,compScaled,witnesses,maxR:n(maxRecovered),maxD:n(maxD),maxZBits:n(maxZBits),maxPowerBits:n(maxPowerBits),actualExponent:n(powMax),rayDigest:rayHash.digest('hex')};
const receiptDigest=crypto.createHash('sha256').update(JSON.stringify(receipt)+'\n').digest('hex');
ck(JSON.stringify({...receipt,receiptDigest})===JSON.stringify(pinned[selector]),'immutable exact terminal and ray receipt');
guard();
console.log(JSON.stringify({...receipt,receiptDigest,rows,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start}));
