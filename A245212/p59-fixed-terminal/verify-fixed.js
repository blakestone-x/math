'use strict';
// A245212 v2=36: fixed p=59 exact remainder, 41 authenticated disjoint selectors.
// Pilot (59,101,2477) and off-selector rows rejected before any raw support arithmetic.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0];
if(argv.length!==1||!/^59-(?:[1-9]|[1-3][0-9]|4[01])$/.test(selector))throw Error('scope is exactly one of the 41 authorized p59 remainder selectors');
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
 check(e+1n<maxExponent,'inclusive local prime-power guard before multiplication');
 const vPower=pow(v,e),U=(e+1n)*vPower,S=(v*vPower-1n)/(v-1n);
 powerMax=max(powerMax,e+1n);
 return [(v*U-S)/(v-1n),S,U];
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
const fs=require('node:fs');
const META=[{"range":[0,80],"supports":80,"first":[59,101,103],"last":[59,101,577],"counts":[1544,43,2593,17671],"ceilings":[570,5690,518],"bytes":18253,"inputDigest":"353c0d11ed55359a5fe74e20552c5542eea4530f9a4359584f57e4346002e2fa"},{"range":[80,138],"supports":58,"first":[59,101,587],"last":[59,101,971],"counts":[2704,26,4251,54663],"ceilings":[1136,11350,1541],"bytes":13550,"inputDigest":"8b5956358da1afb73248cea94225b0453037e75ec0e95e1725c501c1b2591ed8"},{"range":[138,166],"supports":28,"first":[59,101,977],"last":[59,101,1163],"counts":[1996,28,3058,54899],"ceilings":[1525,16764,2464],"bytes":6729,"inputDigest":"6e26ace98037bbb988c7249da60e8a39787f423e8d583c295d50baf64c77f4a8"},{"range":[166,184],"supports":18,"first":[59,101,1171],"last":[59,101,1291],"counts":[1594,35,2430,53155],"ceilings":[1846,20295,3392],"bytes":4338,"inputDigest":"541467e574d42c6ef9391280c11a072c72049005c8abda079d24245b101811aa"},{"range":[184,198],"supports":14,"first":[59,101,1297],"last":[59,101,1423],"counts":[1317,8,2106,54080],"ceilings":[1958,21527,4317],"bytes":3374,"inputDigest":"ac13baf891383df40377c544ad331dc55e89f9664582a604a29d098082f95798"},{"range":[198,210],"supports":12,"first":[59,101,1427],"last":[59,101,1487],"counts":[1023,0,1664,52640],"ceilings":[2165,23804,4443],"bytes":2892,"inputDigest":"ef2ae8889db391e9c570a82a9f10a4ef9d89629bb6c79ad2072bcc0e620174f9"},{"range":[210,221],"supports":11,"first":[59,101,1489],"last":[59,101,1567],"counts":[853,0,1382,51060],"ceilings":[2450,26939,4849],"bytes":2643,"inputDigest":"47f8081aef784c7f0503d302ed1287a9cf3d7b18be9b049c7509d8f26e916186"},{"range":[221,231],"supports":10,"first":[59,101,1571],"last":[59,101,1621],"counts":[736,0,1158,50170],"ceilings":[2663,29282,5110],"bytes":2400,"inputDigest":"010ed4a40db671f1e62cd64fc603aafea5f787a3fd9809e172124ff6bcb3e2ba"},{"range":[231,241],"supports":10,"first":[59,101,1627],"last":[59,101,1709],"counts":[695,0,1043,52521],"ceilings":[2992,32901,5306],"bytes":2399,"inputDigest":"35e137518813b0b47de8d1750a76978af058602aa74478c98ebf9f37f1b6739a"},{"range":[241,251],"supports":10,"first":[59,101,1721],"last":[59,101,1787],"counts":[643,0,917,51830],"ceilings":[3082,33891,5279],"bytes":2390,"inputDigest":"ecdfba0baaf0a3a6bb7cc1f2065a193c051aaee02aa9b8a2557ef8abb222b429"},{"range":[251,262],"supports":11,"first":[59,101,1789],"last":[59,101,1877],"counts":[633,0,872,51997],"ceilings":[2073,12432,5036],"bytes":2625,"inputDigest":"60b3faeda9596f49035083bc7509f310c32236b43759ad7626f9904acae7f481"},{"range":[262,274],"supports":12,"first":[59,101,1879],"last":[59,101,1987],"counts":[637,0,845,53499],"ceilings":[1962,13727,4539],"bytes":2876,"inputDigest":"436d290df77110911270d913af0883e49256770e4306100ee7b9245fdc070a2f"},{"range":[274,287],"supports":13,"first":[59,101,1993],"last":[59,101,2081],"counts":[689,0,805,52743],"ceilings":[2228,15519,4285],"bytes":3120,"inputDigest":"b35c17c9fa651a80b0c67c1e962a0f41bfd0455769e68ed4a5c0a4d7fc578fb0"},{"range":[287,306],"supports":19,"first":[59,101,2083],"last":[59,101,2237],"counts":[999,0,922,54329],"ceilings":[2326,15645,3615],"bytes":4570,"inputDigest":"2653f0e346a81fab7bfcd6059bf7352dcac2565405f3f674e9505d7960fd80ef"},{"range":[306,386],"supports":79,"first":[59,101,2239],"last":[59,103,109],"counts":[3128,0,661,27959],"ceilings":[2348,14644,1897],"bytes":18582,"inputDigest":"d5f5892301d881ec984668a6cd9888619a11f98a1d5b4c8300f945f9b887ad39"},{"range":[386,466],"supports":80,"first":[59,103,113],"last":[59,103,599],"counts":[1781,44,2954,22843],"ceilings":[664,6430,724],"bytes":18375,"inputDigest":"7b1ee1cff312ae2f27162c4549bfde44ac446daac52e97aa01b82ae3555f09bb"},{"range":[466,509],"supports":43,"first":[59,103,601],"last":[59,103,881],"counts":[2370,29,3592,54588],"ceilings":[1159,11580,2053],"bytes":10174,"inputDigest":"ba308660253020849008cbcec9f0d9f95897c52bb58c0d895b69201ec71930e6"},{"range":[509,528],"supports":19,"first":[59,103,883],"last":[59,103,1019],"counts":[1601,6,2385,52556],"ceilings":[1580,15790,3511],"bytes":4577,"inputDigest":"62cfd128ca3a13333707afe5de017c93a37f80aa2a10f026874122698050420a"},{"range":[528,542],"supports":14,"first":[59,103,1021],"last":[59,103,1103],"counts":[1324,0,2103,54906],"ceilings":[1826,20075,4202],"bytes":3374,"inputDigest":"03eee2b2de3a209435c3ec94342501b86097bfddc1aded98e6399aee4579ec64"},{"range":[542,554],"supports":12,"first":[59,103,1109],"last":[59,103,1201],"counts":[954,0,1517,53534],"ceilings":[2132,23441,4781],"bytes":2892,"inputDigest":"77b0d430d7dd4a382a78145d15ed1b8bf355fa8aa29e9fb4604c4b1f81e3ca1c"},{"range":[554,565],"supports":11,"first":[59,103,1213],"last":[59,103,1283],"counts":[761,0,1137,54865],"ceilings":[2705,29744,5068],"bytes":2639,"inputDigest":"747bfd6d70c61bfd627a1f73789d7c06b28ead2c6304de5df7b9512ce902afa5"},{"range":[565,576],"supports":11,"first":[59,103,1289],"last":[59,103,1367],"counts":[671,0,919,52256],"ceilings":[2046,12270,4997],"bytes":2629,"inputDigest":"9709a49e09955ca2107df404b2952d34ae75f18bc804ae4e7efbf65cc4ca1900"},{"range":[576,590],"supports":14,"first":[59,103,1373],"last":[59,103,1471],"counts":[726,0,869,54569],"ceilings":[2169,14693,4217],"bytes":3370,"inputDigest":"82a55d4e8d49482db66a991a2bde5e37a197efeb44d7e345af79216d2cbb8e02"},{"range":[590,670],"supports":80,"first":[59,103,1481],"last":[59,107,281],"counts":[2357,13,1516,42494],"ceilings":[2206,13762,3103],"bytes":18695,"inputDigest":"7476c9867943f565a0d92de887268d99ba52777e7e6946abfd78bb13111e122b"},{"range":[670,731],"supports":61,"first":[59,107,283],"last":[59,107,661],"counts":[2587,47,4025,52804],"ceilings":[1055,10520,2127],"bytes":14263,"inputDigest":"ffdf2cc080040a6577a44ff72fc4294716f7d0224c40fd00a46bf701c2ffc88b"},{"range":[731,747],"supports":16,"first":[59,107,673],"last":[59,107,773],"counts":[1426,8,2120,52797],"ceilings":[1548,15470,4074],"bytes":3835,"inputDigest":"e9f9a70eec9464c2903ef011a2cbd6ae9e84b84266f7abf21bcf8d1b767574fa"},{"range":[747,759],"supports":12,"first":[59,107,787],"last":[59,107,859],"counts":[884,0,1346,54744],"ceilings":[2166,21650,4832],"bytes":2865,"inputDigest":"b84fa9856b2281a10b55c7ac40835d97197fa11b98f7bfae95637973e1810fda"},{"range":[759,774],"supports":15,"first":[59,107,863],"last":[59,107,971],"counts":[811,0,946,53968],"ceilings":[2227,22260,4834],"bytes":3584,"inputDigest":"34055802813ea04afce6d6c36e3674eba736f9aaeac0e80dbbd49c0341f097c9"},{"range":[774,854],"supports":80,"first":[59,107,977],"last":[59,109,463],"counts":[2006,31,2471,23759],"ceilings":[2039,12761,1398],"bytes":18453,"inputDigest":"8af55f9c0c9c8bbc920a1cdbdafcaa443f0a005e6bb22bf653ede24b8d028436"},{"range":[854,882],"supports":28,"first":[59,109,467],"last":[59,109,647],"counts":[1886,23,2829,53444],"ceilings":[1342,13410,3479],"bytes":6620,"inputDigest":"b8688211dc3be84373bea8b505fa2b1d08e1cdfe51c0731e6716d2bc537e750f"},{"range":[882,895],"supports":13,"first":[59,109,653],"last":[59,109,739],"counts":[1099,0,1653,54840],"ceilings":[2081,20800,4804],"bytes":3093,"inputDigest":"62180610475f4d0a10fd5a559d2a4c3987ae501f6e5b225d016db8fd31610118"},{"range":[895,958],"supports":63,"first":[59,109,743],"last":[59,113,331],"counts":[1768,19,2044,54922],"ceilings":[2101,21000,4813],"bytes":14585,"inputDigest":"ce0d78068e828b6d2a2cfbbacd9e254b7c0bde85c57e05be8c85e2965cddbbb8"},{"range":[958,993],"supports":35,"first":[59,113,337],"last":[59,113,557],"counts":[2018,28,3080,53859],"ceilings":[1488,13770,4100],"bytes":8195,"inputDigest":"88e82bb89c74df164537d1c8f844e5cb6be24941129a160894c669ae1df6d1c1"},{"range":[993,1005],"supports":12,"first":[59,113,563],"last":[59,113,619],"counts":[839,0,1173,52713],"ceilings":[2045,20440,4747],"bytes":2849,"inputDigest":"e4fb2a590c6a82e866fe05cfc955d4e5aa460102dc8a2b4727e2d786238c2d70"},{"range":[1005,1059],"supports":54,"first":[59,113,631],"last":[59,127,367],"counts":[2058,27,2767,51396],"ceilings":[1898,12915,4279],"bytes":12520,"inputDigest":"4adad70ece4f4b5e385e25595d0402a25748f9d742a1601d1e280dae800d2f8c"},{"range":[1059,1103],"supports":44,"first":[59,127,373],"last":[59,131,347],"counts":[1781,23,2555,52728],"ceilings":[1754,14427,4497],"bytes":10205,"inputDigest":"0c5a0531fe567eea6404e9b44deaf46cb3fbe09e0de72a02555718e42414fa3b"},{"range":[1103,1161],"supports":58,"first":[59,131,349],"last":[59,139,239],"counts":[2072,28,2996,54524],"ceilings":[1882,13761,4277],"bytes":13406,"inputDigest":"4b572f3252d0949913c66d9093e1ec25a71de254ffcfafb0d156e65f22cbfb67"},{"range":[1161,1197],"supports":36,"first":[59,139,241],"last":[59,149,269],"counts":[1883,16,2640,54889],"ceilings":[1840,11784,4137],"bytes":8428,"inputDigest":"aeb8b3328ed417e0c75bce5b24aaad396d75e433578da399cf9833560574203b"},{"range":[1197,1236],"supports":39,"first":[59,149,271],"last":[59,157,239],"counts":[1810,18,2633,51589],"ceilings":[1773,11840,4179],"bytes":9104,"inputDigest":"198d5cc3cf9523ab435933b6235cad38ff9db8fa1c15ec5f3a5c5a94778b7731"},{"range":[1236,1273],"supports":37,"first":[59,157,241],"last":[59,179,181],"counts":[1791,17,2514,54822],"ceilings":[1730,12960,4069],"bytes":8634,"inputDigest":"adb75607d10ef5ea55f2d542b5d1331cf1279791b34bfcfaa01831ff37b89d12"},{"range":[1273,1284],"supports":11,"first":[59,179,191],"last":[59,191,197],"counts":[711,2,941,29926],"ceilings":[1684,11736,4160],"bytes":2612,"inputDigest":"bf758760b7c0c776475e60e727c2a5d2ad424d8b7763038476fb12727e4d7b95"}];
const meta=META[Number(selector.split("-")[1])-1];
const PILOT_Q=101n,PILOT_R=2477n;
const sha=z=>crypto.createHash('sha256').update(z).digest('hex');
function loadBounds(){
 check(meta.bytes<=26000,'authenticated data exceeds fixed input limit');
 const data=Buffer.alloc(meta.bytes+1);
 let seen=0,n;
 while((n=fs.readSync(0,data,seen,data.length-seen,null))>0){
  seen+=n;check(seen<=meta.bytes,'oversize or off-selector input');guard();
 }
 check(seen===meta.bytes&&sha(data.subarray(0,seen))===meta.inputDigest,'input mismatch before any r-specific calculation');
 const input=data.subarray(0,seen).toString('utf8');
 check(input.endsWith('\n'),'canonical NDJSON terminator');
 const rows=input.slice(0,-1).split('\n').map(x=>JSON.parse(x));
 check(rows.length===meta.supports&&rows[0].V.join(',')===meta.first.join(',')&&rows.at(-1).V.join(',')===meta.last.join(','),'authenticated support extent mismatch');
 check(rows.every((r,i)=>r.V.length===3&&r.V.every(Number.isSafeInteger)&&r.V[0]===59&&r.V[1]>59&&r.V[2]>r.V[1]&&(r.V[1]!==101||r.V[2]!==2477)&&(i===0||r.V[1]>rows[i-1].V[1]||(r.V[1]===rows[i-1].V[1]&&r.V[2]>rows[i-1].V[2]))),'off-selector, pilot, or order failure before any r-specific calculation');
 check(['first','honly','windows','slots'].every((key,k)=>rows.reduce((n,r)=>n+r[key],0)===meta.counts[k]),'authenticated selector quotas');
 return rows;
}
const isPrime=v=>{if(v<2n)return false;for(let j=2n;j*j<=v;j++)if(v%j===0n)return false;return true;};
function rawRow(Bd){
 const [p,q,r]=Bd.V.map(BigInt);
 check(p===59n&&(q!==PILOT_Q||r!==PILOT_R),'unexpected selector/pilot before raw arithmetic');
 check([p,q,r].every(isPrime),'authenticated triple primality');
 const w=p-1n,v=q-1n,B=A*w,delta=p-A;
 const D=delta*q-B,N=B*v,h=G*p*q,Nstar=A*t*w*v,d=Nstar-h,R=(N-1n)/D;
 check(h<Nstar&&h*q>Nstar*v&&h*r>Nstar*(r-1n)&&D>0n,'exact raw support');
 check(delta*q<2n*(B+1n)&&B*(2n*q-1n)>=delta*q*q&&d===D*t-p*q&&d>0n&&(N+1n)*p*q<t*D,'exact nominal conditions');
 const slack=N-D*r;
 check(R<5000n&&r<=R&&slack>0n&&vertexGaps([p,q,r]).every(z=>z>0n),'fixed support/strict small vertices');
 return {V:[p,q,r],D,N,R,slack};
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

const residualRows=[];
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
 residualRows.push([Bd.V,i,num(e),num(u),num(f),num(v),num(B-1n),String(direct),String(scaled)]);
 if(direct===0n){
  state.confirmed++;rec('witness',direct,scaled);
  throw Error('verified witness: '+JSON.stringify(residualRows.at(-1)));
 }
 return rec('different',direct,scaled);
}

function plan(row,Bd){
 check(row.V[0]===59n&&(row.V[1]!==PILOT_Q||row.V[2]!==PILOT_R),'physical pilot omission');
 const jobs=[],ownerHash=crypto.createHash('sha256');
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
    const owner=[i,e,ji[j],Q[j],pairFloors[j],pairCaps[j],ji[k],Q[k],lastFloor,upper,powerBound].join(',');
    ownerHash.update(owner+'\n');
    jobs.push({owner,i,e,j,Q,H,S,Den,lo:pairFloors[j],hi:pairCaps[j],upper,powerBound,lastFloor});
   }
  }
 }
 const bounds={V:V.map(num),nominal:[D0,N0,R,slack].map(num),gap:String(g),m:axes.map(x=>num(x[0])),F:F.map(num),T:num(T),caps:caps.map(num),
  first:num(first),honly:num(honly),windows:num(windows),slots:num(slots),zMax:num(zMax),powerBits:num(powerBits),pairMax:num(pairMax),secondMax:num(secondMax)};
 check(JSON.stringify(bounds)===JSON.stringify(Bd),'frozen exact plan row discrepancy');
 check(jobs.length===Bd.windows,'all owned windows reproduced');
 return {Bd,jobs,ownerDigest:ownerHash.digest('hex')};
}
function run(plan){
 const {Bd,jobs,ownerDigest}=plan,state=rayState(),windowHash=crypto.createHash('sha256');
 for(const job of jobs){
  const {owner,i,e,j,Q,H,S,Den,lo,hi,upper,powerBound,lastFloor}=job;
  const before=GATES.map(g=>state.counts[g]),oldEntered=state.entered;
  for(let f=lo;f<hi;f++)terminal(state,i,e,j,f,Q,H,S,Den,Bd,upper,powerBound,lastFloor);
  const delta=GATES.map((g,a)=>state.counts[g]-before[a]);
  check(state.entered-oldEntered===num(hi-lo)&&delta.reduce((a,b)=>a+b,0)===num(hi-lo),'exact owner window accounting');
  windowHash.update(owner+','+delta.join(',')+'\n');
 }
 check(state.entered===Bd.slots&&GATES.reduce((n,k)=>n+state.counts[k],0)===state.entered&&state.comparisonOriginal===state.counts.different&&state.comparisonScaled===state.comparisonOriginal,'exact terminal gate accounting');
 const {hash,...stats}=state;
 return {V:Bd.V,boundsDigest:sha(JSON.stringify(Bd)+'\n'),ownerDigest,rayDigest:hash.digest('hex'),windowDigest:windowHash.digest('hex'),stats};
}


check(10n*G<361n*t&&361n*59n**3n<400n*58n**3n&&59n**3n<2n*58n**3n,'fresh A37 coefficient bounds');
const expected=loadBounds();
const plans=expected.map(Bd=>plan(rawRow(Bd),Bd));
const ownerPlanDigest=sha(plans.map(x=>JSON.stringify([x.Bd.V,x.ownerDigest])+'\n').join(''));
const OWNER={"59-1":"861add6784e2809146f23e25d82e3671d72435faeca81a7bc7dae8ddba29dd58","59-2":"a7c8e27a5ce22aa308ec50fb7b09b23c69e813d32f266ec8a50bc998557bd165","59-3":"dfdd714f33397191b2989a9c099ca2deb857e878514f3c026c19904b51e5c223","59-4":"3d35c361eb7215d1f9df5dc20e6a28539801ce42dc2b70a5853de2b990cdf421","59-5":"4a6b687f1b6df01474a39ce7ffbbb555db76912807a2546987030ce3672b9715","59-6":"f25dbfa3439f10fa5cb2cabc9c4b29e22d6068d99e96c0ddf7f09454eabd588d","59-7":"2f511bac3b6dabea5290386ac205c1e4fd62bbf580dcd1b30369664901b2e6b2","59-8":"f87a12a89c60dc6eb33f3d411c09306596e1bf55fabc09867b5e2121afb7a399","59-9":"e128094ebb69c7e2203a51285ce887a8c6301f7bf98492353f87fc4bc5658e10","59-10":"a869c176b428d1df15f58f2cdf9826011fe83ae4fa00fd86c5043508378fa916","59-11":"2b7ed0da16b5803262ebf094f12f2a38e89f8abfcf5d0c81423352c316c5d69e","59-12":"df975160fd2afe7074ffbd16c3f13748ec41b423a4ef356a23f2d15f08143770","59-13":"e57e87727f4d80135ab7ad65732b31987cac846a70d9d201360ba5b626965bd4","59-14":"768556a37ca230815c6c771a9234fc07ed00e353ba99a958dd25b3526b095161","59-15":"65fe37297219e989ce9a0b53ad90e2422684c06f41e0ecfaacd55f6496b0a8a3","59-16":"672ba33de4f8abf4e6b7ccdba2c8895c767dc6be945c5308a067ecece6fb512e","59-17":"7107747feafbab91e88b5a648528ca046816e02cf3e76e358c9e449042d23a35","59-18":"a68582f44f6c3c6b3af475b686123dd67de623d65adc91c14a88bc4f65603721","59-19":"aa6aab732f31052645e92d73f7cdf7a195e8d7de69ae8a31dfc0382b5c7dd854","59-20":"1cd02771bcb56048054c12177f5f458bf87b01eb593b7ef5551b74c85ce33475","59-21":"49367d9f2ed2fd5a6cf366369aeb18ffccae62cba274cf1dd7e8ff1ecea67d75","59-22":"54f33ca2ac14f28416d2eaf2c01ffc0e41c2f692ec46bfa98593046b11d372c2","59-23":"cb678db1c71df97d125c668b9c967d2f428ea32bfaca848cf4d0e688e1466839","59-24":"8a705510c2a837c305c811a9f1c68c3d6043017bb99aa64b22849afe1cd6b2c2","59-25":"5e62a8298bf1e8a057387c88766522f3e55a2248731ce20a6d471bd104dbdbf4","59-26":"2b93cfab1d3b674501e6770d6172092bf43a6d9c7ccf97fd03651587f608be9b","59-27":"995acf849aa6961eb629490211ffe78bf06df388022ec261b708949bb640c763","59-28":"a5fee240a312c4db2605170513f9e65e8dde8f078eba4e1cecdc451008ac397f","59-29":"30541115be9d6d5f69107cc9416086b74024d1fbe7386db66ee7aefcd72bc9b5","59-30":"60280e1a5854d26f43bd0d31e299fc58f1982f1e0725f9a579447a9821ec3b44","59-31":"8be8109faa8fdec5f27c1cc023bb4e80d6599424015fc74629fb583be98ef34d","59-32":"0ce5311213e0a00701a7ea7cc6df549c5017dd9b98c3605190302cb7899f0b83","59-33":"032689dbec3f046eb3dc1c78a0ed81f3364e6c735353a31be90f32b185210151","59-34":"033cb72acd1f6ca2e960f2584e199a1905227869f31dd2fdd51f72c80fd731de","59-35":"7dd76f5e9d3d8d28758a10c42e6a36d14ead3220201bd4a67200477d8a47a243","59-36":"818f457d02ead096e6af0c9f62f88ddd932e0c661077f13336f7a6be1a9b0bcc","59-37":"cd46168f9ea29cc6ffd4d96f1f95f627f5d0be94cf8238e847f1f2065b733303","59-38":"49fdbad5bc6c6a971c0816e872ea1104ed165f252ac2e8b32ec069673382cc6e","59-39":"76dfd386b4f0b33dce016dd4549df566b39c0922b8c7cc5b523edfc935f47d83","59-40":"7f5abe51bf0d4f00fdfc15c907ef05bfc7c62c058e03afe7ca62ff9ff7b16d31","59-41":"e34f22c26a95d4bb9a2daf97624ea2a676ae65325d0bcc137c26d7c92d8b389e"};
check(ownerPlanDigest===OWNER[selector],'immutable owner plan mismatch before terminal');
const receipts=plans.map(run);
const [first,honly,windows,slots]=meta.counts;
const catalog={supports:meta.supports,first,honly,windows,slots};
const sums=Object.fromEntries(GATES.map(k=>[k,receipts.reduce((n,r)=>n+r.stats.counts[k],0)]));
const aggregate={entered:receipts.reduce((n,r)=>n+r.stats.entered,0),gates:sums};
for(const k of ['comparisonOriginal','comparisonScaled','confirmed'])aggregate[k]=receipts.reduce((n,r)=>n+r.stats[k],0);
for(const k of ['largestZ','largestTestExponent','largestTestPowerBits'])aggregate[k]=Math.max(...receipts.map(r=>r.stats[k]));
check(aggregate.entered===slots&&GATES.reduce((n,k)=>n+sums[k],0)===slots&&aggregate.confirmed===0,'selector receipt arithmetic');
const supportDigest=sha(receipts.map(r=>r.V.join(',')+'\n').join(''));
const gateDigest=sha(receipts.map(r=>JSON.stringify([r.V,r.stats])+'\n').join(''));
const rayDigest=sha(receipts.map(r=>JSON.stringify([r.V,r.rayDigest])+'\n').join(''));
const windowsDigest=sha(receipts.map(r=>JSON.stringify([r.V,r.windowDigest])+'\n').join(''));
const digest=sha(receipts.map(r=>JSON.stringify(r)+'\n').join(''));
const rows=receipts.map(r=>[r.V,r.boundsDigest,r.ownerDigest,r.rayDigest,r.windowDigest,r.stats.entered,GATES.map(k=>r.stats.counts[k]),r.stats.comparisonOriginal,r.stats.comparisonScaled,r.stats.confirmed,r.stats.largestZ,r.stats.largestTestExponent,r.stats.largestTestPowerBits]);
const receiptRowsDigest=sha(rows.map(r=>JSON.stringify(r)+'\n').join(''));
const out={selector,range:meta.range,catalog,authenticatedInput:meta.inputDigest,supportDigest,ownerPlanDigest,gateDigest,rayDigest,windowsDigest,digest,aggregate,powerMax:num(powerMax),receiptRowsDigest,rows};
const {rows:printedRows,...verified}=out;
guard();
console.log(JSON.stringify({...out,residualRows,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
