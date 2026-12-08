'use strict';
// A245212 v2=36: exact terminal continuation of fixed p=97 only.
// The frozen arithmetic plan is unchanged. This separate source has no other selector.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=4999, maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0];
if(argv.length!==1||selector!=='89-remainder')throw Error('scope is exactly p89-remainder');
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
const PILOT_Q=101n,PILOT_R=157n;
function supports(p){
 check(p===89n,'only p89 remainder');
 const w=p-1n,B=A*w,delta=p-A;
 const qm=primes.findIndex(q=>q>p&&delta*q>B);
 check(qm>=0&&qm+1<primes.length&&vertexGaps([p,primes[qm],primes[qm+1]]).every(z=>z>0n),'conditional vertices');
 const out=[];let last=0n;
 for(const q of primes){
  if(q<=p)continue;
  const h=G*p*q,Nstar=A*t*w*(q-1n);
  if(h*q<=Nstar*(q-1n))break;
  last=q;
  const D=delta*q-B,N=B*(q-1n);
  check(h<Nstar&&D>0n&&delta*q<2n*(B+1n)&&B*(2n*q-1n)>=delta*q*q,'strict negative raw and nominal conditions');
  const d=Nstar-h,R0=(N-1n)/D,Rraw=(Nstar-1n)/d;
  check(d===t*D-p*q&&Rraw<5000n&&(N+1n)*p*q<t*D&&Rraw===N/D,'strict last floor; no near pair');
  // Exclude the already proved support before the loop. Neither a synthetic
  // row nor any r-specific calculation for that support is ever performed.
  const eligible=primes.filter(r=>r>q&&r<=Rraw&&(q!==PILOT_Q||r!==PILOT_R));
  for(const r of eligible){
   const slack=N-D*r;
   check(r<=R0&&slack>0n&&h*r>Nstar*(r-1n),'raw retained support and strict nominal gap');
   out.push({V:[p,q,r],D,N,R:R0,slack});
  }
 }
 check(last===113n,'historical exact mixed second-prime cap');
 return out;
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

const frozenRows=[{"V":[89,97,101],"nominal":[1788,312576,174,131988],"gap":"18140292591734269","m":[2,2,2],"F":[2,2,2],"T":45,"caps":[10,7,5],"first":16,"honly":0,"windows":26,"slots":134,"zMax":224,"powerBits":1561,"pairMax":38,"secondMax":24},{"V":[89,97,103],"nominal":[1788,312576,174,128412],"gap":"17648810894135663","m":[2,2,2],"F":[2,2,2],"T":45,"caps":[8,7,7],"first":16,"honly":1,"windows":26,"slots":136,"zMax":224,"powerBits":1561,"pairMax":34,"secondMax":24},{"V":[89,97,107],"nominal":[1788,312576,174,121260],"gap":"16665847498938451","m":[3,2,2],"F":[3,2,2],"T":45,"caps":[9,8,7],"first":17,"honly":1,"windows":28,"slots":154,"zMax":238,"powerBits":1659,"pairMax":36,"secondMax":25},{"V":[89,97,109],"nominal":[1788,312576,174,117684],"gap":"16174365801339845","m":[3,2,2],"F":[3,2,2],"T":45,"caps":[9,8,7],"first":17,"honly":0,"windows":28,"slots":172,"zMax":266,"powerBits":1855,"pairMax":36,"secondMax":29},{"V":[89,97,113],"nominal":[1788,312576,174,110532],"gap":"15191402406142633","m":[3,3,2],"F":[3,3,2],"T":45,"caps":[10,9,8],"first":19,"honly":0,"windows":31,"slots":190,"zMax":245,"powerBits":1708,"pairMax":38,"secondMax":26},{"V":[89,97,127],"nominal":[1788,312576,174,85500],"gap":"11751030522952391","m":[5,4,3],"F":[5,4,3],"T":46,"caps":[15,14,10],"first":27,"honly":0,"windows":46,"slots":354,"zMax":307,"powerBits":2142,"pairMax":48,"secondMax":32},{"V":[89,97,131],"nominal":[1788,312576,174,78348],"gap":"10768067127755179","m":[5,5,3],"F":[5,5,3],"T":46,"caps":[17,16,11],"first":31,"honly":0,"windows":48,"slots":419,"zMax":361,"powerBits":2736,"pairMax":52,"secondMax":36},{"V":[89,97,137],"nominal":[1788,312576,174,67620],"gap":"9293622034959361","m":[7,6,4],"F":[7,6,4],"T":46,"caps":[21,19,13],"first":36,"honly":0,"windows":58,"slots":571,"zMax":407,"powerBits":2952,"pairMax":60,"secondMax":38},{"V":[89,97,139],"nominal":[1788,312576,174,64044],"gap":"8802140337360755","m":[7,7,4],"F":[7,7,4],"T":46,"caps":[22,21,14],"first":39,"honly":0,"windows":63,"slots":638,"zMax":416,"powerBits":3168,"pairMax":62,"secondMax":41},{"V":[89,97,149],"nominal":[1788,312576,174,46164],"gap":"6344731849367725","m":[11,10,6],"F":[11,10,6],"T":46,"caps":[34,31,20],"first":58,"honly":1,"windows":89,"slots":1230,"zMax":552,"powerBits":4408,"pairMax":86,"secondMax":58},{"V":[89,97,151],"nominal":[1788,312576,174,42588],"gap":"5853250151769119","m":[12,11,7],"F":[12,11,7],"T":46,"caps":[37,34,22],"first":63,"honly":1,"windows":95,"slots":1434,"zMax":588,"powerBits":4680,"pairMax":92,"secondMax":61},{"V":[89,97,157],"nominal":[1788,312576,174,31860],"gap":"4378805058973301","m":[17,15,9],"F":[17,15,9],"T":46,"caps":[41,47,39],"first":86,"honly":1,"windows":130,"slots":2493,"zMax":773,"powerBits":6176,"pairMax":116,"secondMax":80},{"V":[89,97,163],"nominal":[1788,312576,174,21132],"gap":"2904359966177483","m":[27,24,14],"F":[27,24,14],"T":46,"caps":[46,46,46],"first":73,"honly":0,"windows":96,"slots":3421,"zMax":1153,"powerBits":9216,"pairMax":123,"secondMax":119},{"V":[89,97,167],"nominal":[1788,312576,174,13980],"gap":"1921396570980271","m":[42,38,22],"F":[42,38,22],"T":46,"caps":[46,46,46],"first":36,"honly":0,"windows":19,"slots":514,"zMax":1249,"powerBits":8736,"pairMax":124,"secondMax":124},{"V":[89,97,173],"nominal":[1788,312576,174,3252],"gap":"446951478184453","m":[187,172,96],"F":[187,172,96],"T":46,"caps":[46,46,46],"first":0,"honly":0,"windows":0,"slots":0,"zMax":0,"powerBits":0,"pairMax":0,"secondMax":0},{"V":[89,101,103],"nominal":[1996,325600,163,120012],"gap":"16494323685007531","m":[3,2,2],"F":[3,2,2],"T":45,"caps":[9,8,8],"first":18,"honly":1,"windows":26,"slots":155,"zMax":238,"powerBits":1659,"pairMax":35,"secondMax":25},{"V":[89,101,107],"nominal":[1996,325600,163,112028],"gap":"15397011080523039","m":[3,3,2],"F":[3,3,2],"T":45,"caps":[10,9,8],"first":19,"honly":1,"windows":30,"slots":186,"zMax":245,"powerBits":1708,"pairMax":37,"secondMax":26},{"V":[89,101,109],"nominal":[1996,325600,163,108036],"gap":"14848354778280793","m":[3,3,3],"F":[3,3,3],"T":45,"caps":[11,9,9],"first":20,"honly":1,"windows":32,"slots":209,"zMax":266,"powerBits":1855,"pairMax":40,"secondMax":28},{"V":[89,101,113],"nominal":[1996,325600,163,100052],"gap":"13751042173796301","m":[4,3,3],"F":[4,3,3],"T":45,"caps":[12,10,9],"first":21,"honly":0,"windows":37,"slots":246,"zMax":281,"powerBits":1960,"pairMax":42,"secondMax":30},{"V":[89,101,127],"nominal":[1996,325600,163,72108],"gap":"9910448058100579","m":[6,5,4],"F":[6,5,4],"T":46,"caps":[19,17,13],"first":34,"honly":1,"windows":55,"slots":499,"zMax":349,"powerBits":2436,"pairMax":56,"secondMax":36},{"V":[89,101,131],"nominal":[1996,325600,163,64124],"gap":"8813135453616087","m":[7,6,5],"F":[7,6,5],"T":46,"caps":[22,19,15],"first":38,"honly":1,"windows":62,"slots":623,"zMax":413,"powerBits":3296,"pairMax":61,"secondMax":44},{"V":[89,101,137],"nominal":[1996,325600,163,52148],"gap":"7167166546889349","m":[9,8,6],"F":[9,8,6],"T":46,"caps":[28,25,18],"first":48,"honly":0,"windows":77,"slots":936,"zMax":497,"powerBits":3744,"pairMax":73,"secondMax":49},{"V":[89,101,139],"nominal":[1996,325600,163,48156],"gap":"6618510244647103","m":[10,9,6],"F":[10,9,6],"T":46,"caps":[31,28,20],"first":54,"honly":1,"windows":82,"slots":1094,"zMax":520,"powerBits":3960,"pairMax":79,"secondMax":50},{"V":[89,101,149],"nominal":[1996,325600,163,28196],"gap":"3875228733435873","m":[19,17,11],"F":[19,17,11],"T":46,"caps":[46,46,46],"first":91,"honly":0,"windows":144,"slots":3041,"zMax":851,"powerBits":6568,"pairMax":122,"secondMax":84},{"V":[89,101,151],"nominal":[1996,325600,163,24204],"gap":"3326572431193627","m":[22,20,13],"F":[22,20,13],"T":46,"caps":[46,46,46],"first":83,"honly":0,"windows":127,"slots":3598,"zMax":986,"powerBits":7736,"pairMax":122,"secondMax":100},{"V":[89,101,163],"nominal":[1996,325600,163,252],"gap":"34634617740151","m":[2378,2093,1292],"F":[2378,2093,1292],"T":46,"caps":[46,46,46],"first":0,"honly":0,"windows":0,"slots":0,"zMax":0,"powerBits":0,"pairMax":0,"secondMax":0},{"V":[89,103,107],"nominal":[2100,332112,158,107412],"gap":"14762592871315333","m":[3,3,3],"F":[3,3,3],"T":45,"caps":[11,9,9],"first":20,"honly":1,"windows":33,"slots":215,"zMax":246,"powerBits":1715,"pairMax":39,"secondMax":26},{"V":[89,103,109],"nominal":[2100,332112,158,103212],"gap":"14185349266751267","m":[3,3,3],"F":[3,3,3],"T":45,"caps":[11,10,9],"first":21,"honly":1,"windows":35,"slots":223,"zMax":259,"powerBits":1806,"pairMax":39,"secondMax":27},{"V":[89,103,113],"nominal":[2100,332112,158,94812],"gap":"13030862057623135","m":[4,3,3],"F":[4,3,3],"T":45,"caps":[13,11,10],"first":24,"honly":1,"windows":37,"slots":272,"zMax":287,"powerBits":2002,"pairMax":43,"secondMax":30},{"V":[89,103,127],"nominal":[2100,332112,158,65412],"gap":"8990156825674673","m":[7,6,5],"F":[7,6,5],"T":46,"caps":[21,18,15],"first":36,"honly":0,"windows":63,"slots":596,"zMax":362,"powerBits":2527,"pairMax":59,"secondMax":37},{"V":[89,103,131],"nominal":[2100,332112,158,57012],"gap":"7835669616546541","m":[8,7,5],"F":[8,7,5],"T":46,"caps":[25,22,17],"first":44,"honly":1,"windows":68,"slots":779,"zMax":444,"powerBits":3464,"pairMax":67,"secondMax":45},{"V":[89,103,137],"nominal":[2100,332112,158,44412],"gap":"6103938802854343","m":[11,9,7],"F":[11,9,7],"T":46,"caps":[34,29,22],"first":58,"honly":0,"windows":90,"slots":1256,"zMax":557,"powerBits":4328,"pairMax":85,"secondMax":55},{"V":[89,103,139],"nominal":[2100,332112,158,40212],"gap":"5526695198290277","m":[12,11,8],"F":[12,11,8],"T":46,"caps":[38,33,24],"first":64,"honly":0,"windows":99,"slots":1524,"zMax":611,"powerBits":4880,"pairMax":93,"secondMax":63},{"V":[89,103,149],"nominal":[2100,332112,158,19212],"gap":"2640477175469947","m":[29,25,17],"F":[29,25,17],"T":46,"caps":[46,46,46],"first":67,"honly":0,"windows":82,"slots":3006,"zMax":1203,"powerBits":9408,"pairMax":122,"secondMax":120},{"V":[89,103,151],"nominal":[2100,332112,158,15012],"gap":"2063233570905881","m":[37,32,22],"F":[37,32,22],"T":46,"caps":[46,46,46],"first":47,"honly":0,"windows":29,"slots":885,"zMax":1269,"powerBits":8876,"pairMax":122,"secondMax":122},{"V":[89,103,157],"nominal":[2100,332112,158,2412],"gap":"331502757213683","m":[244,210,137],"F":[244,210,137],"T":46,"caps":[46,46,46],"first":0,"honly":0,"windows":0,"slots":0,"zMax":0,"powerBits":0,"pairMax":0,"secondMax":0},{"V":[89,107,109],"nominal":[2308,345136,149,93564],"gap":"12859338243692215","m":[4,3,3],"F":[4,3,3],"T":45,"caps":[13,11,11],"first":25,"honly":1,"windows":41,"slots":287,"zMax":280,"powerBits":1953,"pairMax":43,"secondMax":29},{"V":[89,107,113],"nominal":[2308,345136,149,84332],"gap":"11590501825276803","m":[5,4,4],"F":[5,4,4],"T":45,"caps":[15,13,12],"first":27,"honly":1,"windows":46,"slots":349,"zMax":302,"powerBits":2107,"pairMax":47,"secondMax":32},{"V":[89,107,127],"nominal":[2308,345136,149,52020],"gap":"7149574360822861","m":[9,7,6],"F":[9,7,6],"T":46,"caps":[28,23,19],"first":48,"honly":0,"windows":77,"slots":921,"zMax":463,"powerBits":3234,"pairMax":72,"secondMax":48},{"V":[89,107,131],"nominal":[2308,345136,149,42788],"gap":"5880737942407449","m":[11,9,8],"F":[11,9,8],"T":46,"caps":[35,29,24],"first":60,"honly":1,"windows":91,"slots":1332,"zMax":563,"powerBits":4496,"pairMax":86,"secondMax":58},{"V":[89,107,137],"nominal":[2308,345136,149,28940],"gap":"3977483314784331","m":[18,15,11],"F":[18,15,11],"T":46,"caps":[55,45,35],"first":91,"honly":0,"windows":139,"slots":2793,"zMax":820,"powerBits":6304,"pairMax":125,"secondMax":79},{"V":[89,107,139],"nominal":[2308,345136,149,24324],"gap":"3343065105576625","m":[22,18,14],"F":[22,18,14],"T":46,"caps":[46,46,46],"first":84,"honly":0,"windows":130,"slots":3556,"zMax":955,"powerBits":7568,"pairMax":120,"secondMax":96},{"V":[89,107,149],"nominal":[2308,345136,149,1244],"gap":"170974059538095","m":[466,387,277],"F":[466,387,277],"T":46,"caps":[46,46,46],"first":0,"honly":0,"windows":0,"slots":0,"zMax":0,"powerBits":0,"pairMax":0,"secondMax":0},{"V":[89,109,113],"nominal":[2412,351648,145,79092],"gap":"10870321709103637","m":[5,4,4],"F":[5,4,4],"T":45,"caps":[17,13,13],"first":30,"honly":1,"windows":47,"slots":398,"zMax":307,"powerBits":2142,"pairMax":51,"secondMax":31},{"V":[89,109,127],"nominal":[2412,351648,145,45324],"gap":"6229283128396955","m":[11,9,7],"F":[11,9,7],"T":46,"caps":[33,27,23],"first":56,"honly":1,"windows":87,"slots":1180,"zMax":514,"powerBits":3591,"pairMax":82,"secondMax":52},{"V":[89,109,131],"nominal":[2412,351648,145,35676],"gap":"4903272105337903","m":[14,11,9],"F":[14,11,9],"T":46,"caps":[43,35,29],"first":73,"honly":0,"windows":113,"slots":1869,"zMax":662,"powerBits":5096,"pairMax":101,"secondMax":64},{"V":[89,109,137],"nominal":[2412,351648,145,21204],"gap":"2914255570749325","m":[25,20,16],"F":[25,20,16],"T":46,"caps":[46,46,46],"first":77,"honly":0,"windows":106,"slots":3607,"zMax":1083,"powerBits":8496,"pairMax":120,"secondMax":107},{"V":[89,109,139],"nominal":[2412,351648,145,16380],"gap":"2251250059219799","m":[33,27,21],"F":[33,27,21],"T":46,"caps":[46,46,46],"first":57,"honly":0,"windows":50,"slots":1644,"zMax":1281,"powerBits":9320,"pairMax":120,"secondMax":128},{"V":[89,113,127],"nominal":[2620,364672,139,31932],"gap":"4388700663545143","m":[16,12,11],"F":[16,12,11],"T":46,"caps":[49,38,34],"first":82,"honly":1,"windows":125,"slots":2277,"zMax":692,"powerBits":4837,"pairMax":112,"secondMax":71},{"V":[89,113,131],"nominal":[2620,364672,139,21452],"gap":"2948340431198811","m":[25,19,17],"F":[25,19,17],"T":46,"caps":[46,46,46],"first":77,"honly":0,"windows":110,"slots":3639,"zMax":1060,"powerBits":8112,"pairMax":119,"secondMax":101},{"V":[89,113,137],"nominal":[2620,364672,139,5732],"gap":"787800082679313","m":[98,77,63],"F":[98,77,63],"T":46,"caps":[46,46,46],"first":0,"honly":0,"windows":0,"slots":0,"zMax":0,"powerBits":0,"pairMax":0,"secondMax":0},{"V":[89,113,139],"nominal":[2620,364672,139,492],"gap":"67619966506147","m":[1162,913,741],"F":[1162,913,741],"T":46,"caps":[46,46,46],"first":0,"honly":0,"windows":0,"slots":0,"zMax":0,"powerBits":0,"pairMax":0,"secondMax":0}];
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
 check(row.V[0]===89n&&(row.V[1]!==PILOT_Q||row.V[2]!==PILOT_R),'physical pilot omission');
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

check(10n*G<361n*t&&361n*89n**3n<400n*88n**3n&&89n**3n<2n*88n**3n,'fresh A=37 coefficient bounds');
const expected=frozenRows,sel=supports(89n);
check(sel.length===expected.length&&sel.length===52,'frozen p support cardinality');
const receipts=sel.map((row,i)=>{
 check(row.V.join(',')===expected[i].V.join(','),'frozen exact support discrepancy');
 return plan(row,expected[i]);
});
const budget=55055;
const catalogTotals=Object.fromEntries(['first','honly','windows','slots'].map(k=>[k,receipts.reduce((n,r)=>n+r.bounds[k],0)]));
check(JSON.stringify(catalogTotals)==='{"first":2128,"honly":21,"windows":3153,"slots":55055}','exact pilot-subtracted arithmetic totals');
const sums=Object.fromEntries(GATES.map(k=>[k,receipts.reduce((n,r)=>n+r.stats.counts[k],0)]));
const aggregate={entered:receipts.reduce((n,r)=>n+r.stats.entered,0),gates:sums};
for(const k of ['comparisonOriginal','comparisonScaled','confirmed'])aggregate[k]=receipts.reduce((n,r)=>n+r.stats[k],0);
for(const k of ['largestZ','largestTestExponent','largestTestPowerBits'])aggregate[k]=Math.max(...receipts.map(r=>r.stats[k]));
check(aggregate.entered===budget&&GATES.reduce((n,k)=>n+sums[k],0)===budget&&aggregate.confirmed===0,'selector gate/enumeration discrepancy');
const digest=crypto.createHash('sha256').update(receipts.map(r=>JSON.stringify(r)+'\n').join('')).digest('hex');
const supportDigest=crypto.createHash('sha256').update(receipts.map(r=>r.V.join(',')+'\n').join('')).digest('hex');
const out={selector,receipts,catalogTotals,aggregate,digest,supportDigest,powerMax:num(powerMax)};
const pinned={"catalogTotals":{"first":2128,"honly":21,"windows":3153,"slots":55055},"aggregate":{"entered":55055,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":498,"valuationBit":5103,"notDivisible":49454,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1199,"largestTestExponent":1093,"largestTestPowerBits":7080},"digest":"dd90911dd3f7b0feced401013bc37526f8fb109b3a4c69ec205fb25535e44fb2","supportDigest":"451ea4f8ac6e98cc3c6bbdb66f4f943d44ee80c0c84f310078869c12514cf720","powerMax":1093,"perSupport":[[[89,97,101],"fb9f89910561c93db93a2adc48cdd12581a8a9824409f7e2f1d6f813f9646f54"],[[89,97,103],"be69ffaf750904c5389136006c8e02af07f820b3743216c2d7b61b6dd427039d"],[[89,97,107],"a58b786bce0ace225e1a1ae8a75211d7bb59b3a373225f3ed925a65201077000"],[[89,97,109],"a4506b4620e66a0eb2beb569350bac1ded46ba7b5f25adc321e569f4f2e7ce79"],[[89,97,113],"a8468b93990c5b216d338e59ffb898ad7e87ec83c6bbee940cfc62bb65c6fa83"],[[89,97,127],"da41df1f1502fe69eb366802e6c2c1926fc50365cf65bf70bd69be261b5882eb"],[[89,97,131],"8cd68bb52c199025d229a46fde6b2b6981e01da4f350b6d6a0329bd21b079cf0"],[[89,97,137],"d56c5a08fb859d97d5edef48ba3d99f8c2a798e90376076ecbd45823b3f35e21"],[[89,97,139],"33bc71e79b72a2ce3fb04a8f69511ef1e5f543af53301ec449d88bbdd92f09e1"],[[89,97,149],"5bdce74367cdbc9f8287210522de32952efe9ec2d4454719f5d136ba08a5d1f8"],[[89,97,151],"9c35de19ddd5c7d7995dc6b9fef1c8a811f3338a76b3820fb07191c1b4bd4533"],[[89,97,157],"e0117a4bbb11c07cd0b9bb62dc55dba47070c49273f680c62a08c0728fe20fb7"],[[89,97,163],"deafe16c8a84ba4489596f4da68e1d727f5cb0ef8ffa9ad794e17acaf289a6e6"],[[89,97,167],"a1b94593769dd3f7273fee435dfc33d4e279ce021498f185e8e546f36fcd96a3"],[[89,97,173],"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"],[[89,101,103],"25416f75a61a7c4595287d83fa9d5c3a19fcbd49b2331faa9f4008b13d14217f"],[[89,101,107],"e97ec256b1eefa21d60b256b9a6c64817ae8465e881e399142fa7193555a87de"],[[89,101,109],"dd253fbc5b1ab09341f3ad416ac0d5d1aed42642c466956c95705b85cb291d22"],[[89,101,113],"54603adc4032132d0b2ecc220fbe90b0e075921a05004e51c2a1d838504ea21b"],[[89,101,127],"0991163de4ff2fe8a8c8c4ea57019967ce449ab511049d2b9d21400c0e2841ab"],[[89,101,131],"87f32d2817d7bea11ebe6683870970c5e44460a18e69ef6d8d8ff204fea794ff"],[[89,101,137],"34eceb3d7546e24ae9cb9d9cf1ceaab8b0e51017e0416088b67de506d167d6fa"],[[89,101,139],"a0766d7d4cdce8122c81cc630dcbbf4ce9d47055ba92ca0cfaf22c8960bf3e3a"],[[89,101,149],"1b9f01aa120c099bcf29bc748cc881e83c3c73a6c4e5724fbfb6e660f6606b1b"],[[89,101,151],"612125eb1c60fe31659220ca423af7b80ae1f1dc67efed5f501e3eca4d968128"],[[89,101,163],"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"],[[89,103,107],"c814f006a1bab8c81581eb1c063a536753f49e223c0e3042d50fa1a1e181f0ec"],[[89,103,109],"84e32a9866213865ed1717a564146e7006da58e69f41307dc6d90cdeb8e5e94e"],[[89,103,113],"0fb105d477d78fc66a28ead54d7fc403728ded7f42c72595eef89075a6b9091b"],[[89,103,127],"6d05df7c1bbc4abfda39a31a40b2b07f63c4abb05e95d9f8ff300f05c6abbc73"],[[89,103,131],"8943bfc27374a37c8cfe99b2121e953410613602f439312b8b34f4f6365928c7"],[[89,103,137],"6f2acdeb5e3753296cf599bce1c5836d13fd040204018e37f1d1c5b440acbb1c"],[[89,103,139],"1d1a299892e4c205faff3196e73e8901880031cd40163de40f589123eb7b3378"],[[89,103,149],"1846dafc7458f5cd2200f135320837b3c4a506396b09d3a498143a10152523d5"],[[89,103,151],"031d4b70abb7bc11da82f1a943460b5efda49fd657e5d21b618f9b98bb05a358"],[[89,103,157],"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"],[[89,107,109],"6840a8bc79960d98b24f034b441354dcb4726183203423db27bb1d5d12b30e95"],[[89,107,113],"abdcc2509f231d43d5f59fc78fa47c5730e44abfc40cf62c9646e4efa9ccf11b"],[[89,107,127],"bdbbb11cd8d63295f2d2279e1c6cb90d9011cd6122067bdac979f259239fff51"],[[89,107,131],"db54d7beadeaa3040ab6ee4aa6c27da14c9de9dd75e465984b617892bb7e9a2f"],[[89,107,137],"d2075c9860ef99de04e3e2e3762a6146a2c4dd47caabec099cbce54710a7578b"],[[89,107,139],"2b91f4906fce43d49d2542c2591d846da4f5d7ac397be1df4a30e8ec3a7ecf46"],[[89,107,149],"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"],[[89,109,113],"aef2bd0a452cd579aaac56bf20c17724c61957ab854e8b8552ec3d285e01369e"],[[89,109,127],"c6f5c2ef375c65bf4bc8152a4d89748b0d6f64c130d291ca0955c203ec4690d1"],[[89,109,131],"63646b11eedb1a6d148ae75223f700960309cbe7ad5ca5abe47dc4055450f57b"],[[89,109,137],"4b0b7d0211412acd6c94fd7df50edd155b8f101c082fc3e4f1e2245dfed40e12"],[[89,109,139],"4db0af3f97584fed3cc2ccb86bc08bafb03654a884e166dd29c94824ff61482f"],[[89,113,127],"bd9e25c6d3fa4d4941fe5d993a2ef9f79390cf57bd54c00974abf806d5ad7d8a"],[[89,113,131],"7009eda02fcafe45916b2a8bb795f9b1727c09e11a26df8495e8c2cefa83528a"],[[89,113,137],"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"],[[89,113,139],"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"]]};
const observed={catalogTotals,aggregate,digest,supportDigest,powerMax:num(powerMax),perSupport:receipts.map(x=>[x.V,x.rayDigest])};
check(JSON.stringify(observed)===JSON.stringify(pinned),'immutable terminal receipt mismatch');
guard();
console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
