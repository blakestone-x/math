'use strict';
// v2=36 A245212 arithmetic-only positive-near preflight for (61,89), no terminal mode.
// No r candidate recuperation, congruence or terminal exponent equality.
const A=37n,t=1n<<A,G=36n*t+1n,J=t-1n,p=61n,q=89n,rMin=97n;
const start=Date.now(),crypto=require('node:crypto');
if(process.argv.slice(2).length!==0)throw Error('only bounds preflight for (61,89)');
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
let E=1n;while(E<=128n&&!doubleSign(E,E))E*=2n;
ck(E===128n&&doubleSign(66n,62n),'positive-near classification and tighter disjoint split');
// A cutoff with smaller sum would extend to a pair with sum 145.
for(let b=1n;b<127n;b++)ck(!doubleSign(b,127n-b),'66+62 is minimal in total cap');
const outRows=[],columnHash=crypto.createHash('sha256'),columnBytes=[];
for(const [u,v,minF,eCap] of [[p,q,1n,66n],[q,p,66n,62n]])for(let e=1n;e<eCap;e++){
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
  ck(gmin>0n&&Nmax>96n*gmin,'affine endpoint lower prime condition');
  const broad=bits(2n*(H*d*(f+1n)+S))+f*bits(v);
  const rbits=R?min(bits(R),bits(Nmax)-bits(gmin)+2n):min(broad,bits(Nmax)-bits(gmin)+2n);
  ck(rbits>0n,'positive last-base bit bound');
  columns++;slots+=hi-lo+1n;peakF=max(peakF,f);peakD=max(peakD,d);
  peakRbits=max(peakRbits,rbits);peakPowerBits=max(peakPowerBits,rbits*d);
  ck(slots<=2000000n,'prospective per-prefix slot quota');
  const line=[u,e,v,f,lo,hi,rbits,rbits*d].join(',')+'\n';columnHash.update(line);columnBytes.push(line);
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
const groups=[61,89].flatMap(u=>[-1,1].map(sign=>{
 const rows=outRows.filter(r=>r.u===u&&r.sign===sign),sum=k=>rows.reduce((a,r)=>a+r[k],0),mx=k=>Math.max(...rows.map(r=>r[k]));
 return {u,sign,prefixes:rows.length,nonempty:rows.filter(r=>r.slots>0).length,rawColumns:sum('rawColumns'),rawSlots:sum('rawSlots'),columns:sum('columns'),slots:sum('slots'),maxRawF:mx('Fraw'),maxFCap:mx('F'),maxR:mx('R'),maxK:mx('k'),maxF:mx('peakF'),maxD:mx('peakD'),maxRbits:mx('peakRbits'),maxPowerBits:mx('peakPowerBits'),peakSlots:mx('slots')};
}));
const digest=crypto.createHash('sha256').update(outRows.map(r=>JSON.stringify(r)+'\n').join('')).digest('hex');
const receipt={orderedPair:[61,89],doubling:n(E),cap:[66,62],prefixes:outRows.length,groups,totalRawSlots:groups.reduce((a,r)=>a+r.rawSlots,0),totalSlots:groups.reduce((a,r)=>a+r.slots,0),columnDigest:columnHash.digest('hex'),rowDigest:digest,maxMaterializedExponent:n(powMax),parityFloorMax:n(prodMax),terminalTests:0};
ck(receipt.prefixes===126,'exact disjoint scope');
guard();console.log(JSON.stringify({...receipt,rows:outRows}));

ck(receipt.columnDigest==='1a434ede73feb8d0372bd2b00cd7ef2338af8de8de49ab4c6ee0ff8b067d9fb1','frozen exact columns'); require('node:fs').writeFileSync('columns.txt',columnBytes.join(''));
