'use strict';
// A245212 v2=36: p47 arithmetic bounds, fixed and separately negative-near q173.
// Nonfixed cases are classified only. This program has no terminal mode.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=10455, maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0],blockArg=argv[2];
if(!['fixed','negative173'].includes(selector)||!(argv.length===1||(argv.length===3&&argv[1]==='block'&&/^(?:[1-9]|[12][0-9])$/.test(blockArg))))throw Error('arithmetic-only p47 fixed or negative173 with optional block');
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
const nominalPositive=[];
function supports(p){
 const B=A*(p-1n),delta=p-A;
 check(p>A&&delta>=4n&&p<3n*A&&p*(B+1n)<delta*t,'nonresonant strip');
 const qm=primes.findIndex(q=>q>p&&delta*q>B);
 check(qm>=0&&qm+1<primes.length&&vertexGaps([p,primes[qm],primes[qm+1]]).every(z=>z>0n),'conditional vertices');
 const ans=[];
 const negativeBands=[];
 for(const q of primes){
  if(q<=p)continue;
  const quad=delta*q<2n*(B+1n)&&B*(2n*q-1n)>=delta*q*q;
  check(quad===(G*p*q*q>A*t*(p-1n)*(q-1n)**2n),'ordered second cutoff');
  if(!quad)break;
  const D=delta*q-B;
  check(D!==0n&&((G*p*q>A*t*(p-1n)*(q-1n))===(D<0n)),'nominal strict mixed sign');
  if(D<0n){nominalPositive.push(num(q));continue;}
  const N=B*(q-1n),d=t*D-p*q,R=(N-1n)/D;
  check(d>0n&&(N+1n)*p*q<t*D&&(t*N-1n)/d===N/D,'symbolic last floor');
  check(R<=10455n&&(R>=5000n)===(q===173n),'exact finite near classification');
  const baseIndex=ans.length;
  for(const r of primes){
   if(r<=q)continue;
   if(r>R)break;
   const slack=N-D*r;
   check(slack>0n,'strict nominal gap');
   ans.push({V:[p,q,r],D,N,R,slack});
  }
  negativeBands.push([num(q),num(R),ans.length-baseIndex,num(D)]);
 }
 return {ans,negativeBands,conditionalVertices:[num(p),num(primes[qm]),num(primes[qm+1])],conditionalGaps:vertexGaps([p,primes[qm],primes[qm+1]]).map(String)};
}
// Independent raw support pass uses the exact A=37 vertex inequalities only.
// Near and positive cases, were they present, are reported but not planned.
function rawSupports(p){
 const w=p-1n, qcap=[], pos=[], negNear=[], fix=[], near=[];
 for(const q of primes){
  if(q<=p)continue;
  const x=q-1n,theH=G*p*q, norm=A*t*w*x;
  if(theH*q<=norm*x)break;
  qcap.push(q);
  if(theH>=norm){
   check(theH>norm,'unexpected raw mixed limit equality');
   pos.push(q);continue;
  }
  const raw=(norm-1n)/(norm-theH);
  check(raw<=10455n,'finite independent last bound');
  if(raw>=5000n)negNear.push([q,raw]);
  for(const r of primes){
   if(r<=q)continue;
   if(theH*r<=norm*(r-1n))break;
   (raw>=5000n?near:fix).push([p,q,r]);
  }
 }
 return {lastQ:num(qcap.at(-1)),positive:pos.map(num),negativeNear:negNear.map(x=>x.map(num)),fix:fix.map(x=>x.map(num)),near:near.map(x=>x.map(num))};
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
const PINS={"fixed":{"selector":"fixed","supportCount":2301,"lastQ":337,"conditionalVertices":[47,173,179],"conditionalGaps":["449409434924506173","6297452842232109","241258689651406971","244174594488268353"],"negativeBands":[[173,10455,1238,28],[179,3442,440,88],[181,2836,369,108],[191,1554,202,208],[193,1433,183,228],[197,1244,158,268],[199,1170,146,288],[211,876,103,408],[223,715,79,528],[227,677,74,568],[229,659,70,588],[233,628,63,628],[239,588,55,688],[241,576,52,708],[251,526,45,808],[257,501,40,868],[263,480,36,928],[269,461,32,988],[271,455,29,1008],[277,439,26,1068],[281,430,22,1108],[283,425,21,1128],[293,404,17,1228],[307,380,12,1368],[311,374,10,1408],[313,371,8,1428],[317,366,6,1468],[331,349,3,1608],[337,342,0,1668]],"mixed":{"ordinary":[53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131,137,139,149,151,157],"positiveNear":[163,167],"negativeNear":[[173,10455]],"thresholds":[[53,4,-1172],[59,4,-1112],[61,4,-1092],[67,4,-1032],[71,4,-992],[73,4,-972],[79,8,-912],[83,8,-872],[89,8,-812],[97,8,-732],[101,8,-692],[103,8,-672],[107,8,-632],[109,16,-612],[113,16,-572],[127,16,-432],[131,16,-392],[137,32,-332],[139,32,-312],[149,64,-212],[151,64,-192],[157,64,-132],[163,128,-72],[167,256,-32]]},"summary":{"first":125591,"honly":1059,"windows":170441,"slots":5255684,"zeroFirst":52,"zeroSlots":143,"maxZBits":4846,"maxPowerBits":58140,"maxPerSupportSlots":7778,"maxPerSupportWindows":159,"maxPairCap":283,"maxSecondCap":724,"maxAxisFloor":169548},"suggested":[{"V":[47,179,3163],"nominal":[88,302956,3442,24612],"gap":"3382647549463183","m":[846,218,12],"F":[846,218,12],"T":61,"caps":[61,61,61],"first":49,"honly":0,"windows":1,"slots":4,"zMax":2963,"powerBits":17772,"pairMax":277,"secondMax":277}],"suggestedOrdinal":405,"overForecast":[],"supportDigest":"6d12260d6e5cbc2618a31d67bb69c150a4c095bd419208601a8257ddd6e49a88","rowDigest":"4329fe7d3d592dd7c278a9344fb8988d1a096b515365e3cdc787e7e7f2904bdf","powerMax":3622,"blocks":[{"lo":0,"hi":80,"first":[47,179,181],"last":[47,179,661],"counts":[1677,55,2802,19991],"ceilings":[680,6790,515],"rowDigest":"645316b2b780147b95547fc9c1e8145bcb7e6477782d1a00b958d0dbc21ac723","bytes":18583,"receipt":"b0d92a8b5c869b5e8944876e7dcfb2d5f6cb5fbe2abac523c3c1ab9347501a79"},{"lo":80,"hi":160,"first":[47,179,673],"last":[47,179,1229],"counts":[3972,47,6340,85608],"ceilings":[1376,15125,1845],"rowDigest":"d67fa42a1d9f2f5f708db51e313a7169d0310cf425bf9361e65a232c62e56377","bytes":18994,"receipt":"32d3d42c68301e3f6dc1eb3893367f824086f57f1c36bb7bb3182edb81c3779b"},{"lo":160,"hi":240,"first":[47,179,1231],"last":[47,179,1823],"counts":[7199,91,10724,257769],"ceilings":[2368,26037,4695],"rowDigest":"7f5bb7c4a41e4ba15203d259e5f003b1bbcf7542e845de1cb6e369f64f6ed66e","bytes":19563,"receipt":"d62149a7753d7d2bf1f791e19ed24f8df1a08d416c1d8d01e99bb8189891f511"},{"lo":240,"hi":320,"first":[47,179,1831],"last":[47,179,2437],"counts":[6915,0,10015,533450],"ceilings":[4846,58140,7778],"rowDigest":"13c6c32eeb13521c178f79fab1fd537c9da5f2b3dfe8b1a10f39a88e42e3195b","bytes":19623,"receipt":"941ca911b06202c5b63dee8cfaf8c7ba3efee5543f7e19d9bac34c10aa63fe6c"},{"lo":320,"hi":400,"first":[47,179,2441],"last":[47,179,3083],"counts":[4628,0,3447,318506],"ceilings":[2953,21920,7344],"rowDigest":"a0f6cde72bef436a46cb5ae6b51d095f5bdd140b795b4f7932739de7c72f489a","bytes":19510,"receipt":"684dfa3900aec0c060316ab641a664ba1a6e09209c799d158ff0bd31ff7cfe31"},{"lo":400,"hi":480,"first":[47,179,3089],"last":[47,181,421],"counts":[2029,21,1117,7558],"ceilings":[2963,17772,616],"rowDigest":"f077931ce9449e15823c578649718e4aaef812f88a5d9e8bd94d58ace810c920","bytes":18748,"receipt":"0deebe5833b30ae5020f9f5ff015ca46c73f3b070aa9830066cf7cb329e7d9d7"},{"lo":480,"hi":560,"first":[47,181,431],"last":[47,181,953],"counts":[2889,41,4690,49881],"ceilings":[1012,10110,1176],"rowDigest":"cadc766f4bc4c947c9350b514f3c013b45d288e80796f2c75bf9d9c9a4faa3d2","bytes":18846,"receipt":"0119fb07aa6fb65e94697e5d6f17cf5959a5777473ac28775e162296c27f866e"},{"lo":560,"hi":640,"first":[47,181,967],"last":[47,181,1531],"counts":[6356,97,9621,199701],"ceilings":[2052,22561,3990],"rowDigest":"118e2f8c38800641656f0706aa40c334612e2c102e06dafce6cf47382fe5d230","bytes":19536,"receipt":"ee4f7ab22ba66d69cb32f20ef618bec5866647a5528aac4f45b631b53ebf4c76"},{"lo":640,"hi":720,"first":[47,181,1543],"last":[47,181,2137],"counts":[7013,0,9941,489781],"ceilings":[4400,52788,7512],"rowDigest":"18176b17588665813c4f3a04d3def330eb09f39131d66cab898472d84a982d60","bytes":19662,"receipt":"50b8fd201a59f897eaf06f44c0e027b90a23ef6245946e76b31e131ef27deb82"},{"lo":720,"hi":800,"first":[47,181,2141],"last":[47,181,2753],"counts":[4159,0,2290,207507],"ceilings":[2899,22008,6992],"rowDigest":"6224948b4617274b5a973f17d1cd100bb1d0dcceea62fe2759b3b770aa51b675","bytes":19422,"receipt":"e3d2480a4f18563ae8f78373ac7881feab16df497b041ec6603ca9b3f380501b"},{"lo":800,"hi":880,"first":[47,181,2767],"last":[47,191,619],"counts":[1763,39,2855,23490],"ceilings":[740,7390,737],"rowDigest":"3b9022ca564a7723cc5071c68cb65d87f9f23ab73b9b38232a21ca0ddeb730bb","bytes":18703,"receipt":"43ee43e1418fb2fbfecd24d8b2cceabb937fa39f8e056f259164adfddc4dc96c"},{"lo":880,"hi":960,"first":[47,191,631],"last":[47,191,1181],"counts":[6067,29,9087,218218],"ceilings":[2573,28292,6211],"rowDigest":"65b979480172d616275fb810538c4b5c2b5043b40178657b58f2e74dd0e313a0","bytes":19382,"receipt":"09843d31577ed350164728044d3efe411d5037e22b5395cddfe8fd2277f3a6b5"},{"lo":960,"hi":1040,"first":[47,191,1187],"last":[47,193,367],"counts":[3282,11,3388,191274],"ceilings":[3654,40183,7168],"rowDigest":"060b61996920df23dabaedea75700b9bde5317f5723216d11cdaba310fe51357","bytes":19120,"receipt":"853bb5c9dfbf46ea5ec542c4264802f69f62fe0ae802b3fbf8570bdc85f52d45"},{"lo":1040,"hi":1120,"first":[47,193,373],"last":[47,193,883],"counts":[3730,45,5877,84646],"ceilings":[1432,14310,2815],"rowDigest":"9e12ca1a3d6d4ca6630c2f797c5b26f517a199438b86c5f553bf8633eb319302","bytes":19024,"receipt":"876b5c7ceaf50747c7b17a2fb4853883ba2db117329e8945232809bccf707ac2"},{"lo":1120,"hi":1200,"first":[47,193,887],"last":[47,197,233],"counts":[5402,4,6762,299320],"ceilings":[3559,39138,7139],"rowDigest":"84e2b57b4842d7269069ffb31b97f010308a6d39eea8931fe140d0844f40c90a","bytes":19432,"receipt":"30c482d5e0ed9d3d162b4b5a75b62a5c9e1796da5ced062a1255e34758321bfe"},{"lo":1200,"hi":1280,"first":[47,197,239],"last":[47,197,739],"counts":[2821,54,4517,52263],"ceilings":[1130,11100,1914],"rowDigest":"0b5676cfe835fe8d7544fab41c0d4831cd82cc976ccc1b8c4ff4cec97bbf0525","bytes":18857,"receipt":"e1e80543b4aae2b6f756327dab76893bebdd0a0cbce0e444118e68a4ed57f40c"},{"lo":1280,"hi":1360,"first":[47,197,743],"last":[47,199,251],"counts":[5310,8,6818,272023],"ceilings":[3280,36069,7094],"rowDigest":"71678f0bbde289d6c8389ee552c68e3a83feda95909f2fa8f63f4732fc67b60b","bytes":19361,"receipt":"8c21b703c0e5d308b1865590a6bf6739853da17143a4a2cf2dfda33722a070a6"},{"lo":1360,"hi":1440,"first":[47,199,257],"last":[47,199,757],"counts":[3150,57,4998,65183],"ceilings":[1343,13420,2556],"rowDigest":"0c45a8d7c1f4110c033e87dfadac63aef61ff2eb0fe9760e519fa86926b4188b","bytes":18916,"receipt":"14f4097f065df02951518f7e568987677e53d9c371fc6eb9eef1151f0aeadb7c"},{"lo":1440,"hi":1520,"first":[47,199,761],"last":[47,211,347],"counts":[4652,19,5889,234093],"ceilings":[3220,32190,7092],"rowDigest":"54a1c1b6c98cfc08d606249d19bb5eb107635fd8bc7a54ae0d3724ad2034b1e3","bytes":19212,"receipt":"5030c8d34d5a4b0cebff005bab09297569968ef87326235d838eb83143adf028"},{"lo":1520,"hi":1600,"first":[47,211,349],"last":[47,211,859],"counts":[4683,41,6543,183148],"ceilings":[2859,28580,6808],"rowDigest":"ca0d4e779028e342deca42b9b5aa49cf33c4595a25e25aa05186364a283bd440","bytes":19110,"receipt":"2d3e1ae138d381a32f3b694dae1a42af03c467926aa396ef168822c5c3947aba"},{"lo":1600,"hi":1680,"first":[47,211,863],"last":[47,223,709],"counts":[3978,54,5636,150795],"ceilings":[2579,25780,6779],"rowDigest":"05207f421f98f20d1542a43ba4a292dffaeac0f2b97719b2a5b9114b5f7b3c63","bytes":18963,"receipt":"888b22eeb1c320da5be4edf95ca5cede61584ad43c7de64b09fc382fd9b169f1"},{"lo":1680,"hi":1760,"first":[47,227,229],"last":[47,229,263],"counts":[3725,48,5247,135711],"ceilings":[2594,25930,6760],"rowDigest":"4bbcaab438742613788b772431d85af95291b1003a09be5a6610d99e3ae43da9","bytes":18929,"receipt":"b7533e4bf8cf7e1dde0612785e7e0f5c63ec4cc57e2ac5c051af8f3eb0c58286"},{"lo":1760,"hi":1840,"first":[47,229,269],"last":[47,233,331],"counts":[3684,46,5282,132773],"ceilings":[2735,27340,6751],"rowDigest":"57b63c66b9b9bc9c34c662ce8f1f30a614b143390271656de716fb3d543f5f0f","bytes":18904,"receipt":"40ba7ae29e96ef8710652c1611bad987c78c25b404f4d97af03246550081d16e"},{"lo":1840,"hi":1920,"first":[47,233,337],"last":[47,239,439],"counts":[3977,54,5798,130837],"ceilings":[2605,26040,6755],"rowDigest":"eb9fc7bb1eae819fec382bb9a51c7f7b141cec7e7add022592f85a91d695cda0","bytes":18948,"receipt":"bfcafbc5286bed2af3ab1f69c111820a1411ad7e45470f2cc0d3902fd85c0379"},{"lo":1920,"hi":2000,"first":[47,239,443],"last":[47,251,281],"counts":[4365,48,6118,163023],"ceilings":[2734,27330,6675],"rowDigest":"90c2fba5715bb9fcf04e40fe41156ea0b4bb2fc1e33ce4af056f13e513d7e3b4","bytes":19008,"receipt":"f81390f8898a1424a0f24f5ace19c225b7ba8b890358fb83903d87d4c84592ca"},{"lo":2000,"hi":2080,"first":[47,251,283],"last":[47,263,269],"counts":[4553,44,6401,172209],"ceilings":[2550,22941,6502],"rowDigest":"830e462edda02dc01cfb646224843a13003f4175253616c752acf5e8b5310405","bytes":19023,"receipt":"fa3dd23dd1ab9b09d7370269e1480436a6f24827dd1b4fbd3e148e981dd22c0a"},{"lo":2080,"hi":2160,"first":[47,263,271],"last":[47,271,353],"counts":[4435,50,6229,160059],"ceilings":[2454,22077,6491],"rowDigest":"b6dcf10c3cfd014cbb45dc81a0d5ad3cd45be6667be1f135530524a2e8856204","bytes":19037,"receipt":"33386a72dc26fe667653e31c053d8ab8593bd916af19f74caead25d9febb1f6d"},{"lo":2160,"hi":2240,"first":[47,271,359],"last":[47,283,389],"counts":[5292,47,7283,212434],"ceilings":[2367,19737,6501],"rowDigest":"3f453bec574657ba707c957efc55ae9473bed33f13a297a6118fb887ab02eed4","bytes":19178,"receipt":"067571b07fda0a0750d211f4c3500e56b53781d004573e38e059fdd4eff9df6b"},{"lo":2240,"hi":2301,"first":[47,283,397],"last":[47,331,349],"counts":[3885,9,4726,204433],"ceilings":[2343,20682,6491],"rowDigest":"edb2a96f984e92c936cf39c8912929708f09c757052ac26dc0fa3f7fd77b925c","bytes":14726,"receipt":"1e0cb866db02cd862606a96ff970c1d829a0486a589fb004d2540f29d7105dfa"}]},"negative173":{"selector":"negative173","supportCount":1238,"lastQ":337,"conditionalVertices":[47,173,179],"conditionalGaps":["449409434924506173","6297452842232109","241258689651406971","244174594488268353"],"negativeBands":[[173,10455,1238,28],[179,3442,440,88],[181,2836,369,108],[191,1554,202,208],[193,1433,183,228],[197,1244,158,268],[199,1170,146,288],[211,876,103,408],[223,715,79,528],[227,677,74,568],[229,659,70,588],[233,628,63,628],[239,588,55,688],[241,576,52,708],[251,526,45,808],[257,501,40,868],[263,480,36,928],[269,461,32,988],[271,455,29,1008],[277,439,26,1068],[281,430,22,1108],[283,425,21,1128],[293,404,17,1228],[307,380,12,1368],[311,374,10,1408],[313,371,8,1428],[317,366,6,1468],[331,349,3,1608],[337,342,0,1668]],"mixed":{"ordinary":[53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131,137,139,149,151,157],"positiveNear":[163,167],"negativeNear":[[173,10455]],"thresholds":[[53,4,-1172],[59,4,-1112],[61,4,-1092],[67,4,-1032],[71,4,-992],[73,4,-972],[79,8,-912],[83,8,-872],[89,8,-812],[97,8,-732],[101,8,-692],[103,8,-672],[107,8,-632],[109,16,-612],[113,16,-572],[127,16,-432],[131,16,-392],[137,32,-332],[139,32,-312],[149,64,-212],[151,64,-192],[157,64,-132],[163,128,-72],[167,256,-32]]},"summary":{"first":77634,"honly":303,"windows":82411,"slots":3976103,"zeroFirst":16,"zeroSlots":201,"maxZBits":6393,"maxPowerBits":83096,"maxPerSupportSlots":8235,"maxPerSupportWindows":168,"maxPairCap":328,"maxSecondCap":981,"maxAxisFloor":1108597},"suggested":[{"V":[47,173,8647],"nominal":[28,292744,10455,50628],"gap":"6958259406689173","m":[1086,290,5],"F":[1086,290,5],"T":64,"caps":[64,64,64],"first":59,"honly":0,"windows":1,"slots":3,"zMax":3450,"powerBits":20694,"pairMax":322,"secondMax":322}],"suggestedOrdinal":1036,"overForecast":[],"supportDigest":"ed00b4eff27980501ba5b001ea8be7a61101d8293279d892725df0f9d0c59b20","rowDigest":"41a4c62081247ec6e1ff0b797b26f80b79f2a2cc2167274d185d9e9a450807ff","powerMax":14075,"blocks":[{"lo":0,"hi":80,"first":[47,173,179],"last":[47,173,659],"counts":[1529,72,2550,16292],"ceilings":[607,6060,392],"rowDigest":"a303b8f263b2645a5b7b7e20b100fbb576cc95ad3a11d8e85bb409caf084726a","bytes":18637,"receipt":"c4698a24856fb40c67afbde2fddb93ca7afac0d30945c70403e5d305a5711114"},{"lo":80,"hi":160,"first":[47,173,661],"last":[47,173,1223],"counts":[3125,29,5205,55567],"ceilings":[1025,11264,1048],"rowDigest":"b942f8f5253ae44a96016d236597a9ef677dd23f0ad24b728634658560e1b92a","bytes":18912,"receipt":"160675b04aa41369f77e2d95a9c932a8e362c3e0050a7aafe25627bc4dd5e5cd"},{"lo":160,"hi":240,"first":[47,173,1229],"last":[47,173,1811],"counts":[4867,114,7896,123629],"ceilings":[1700,18689,2098],"rowDigest":"91000ca11b3c8edde9b93b8e6803563a787c0496e5550769099e46e14dcead09","bytes":19502,"receipt":"3066e1b94eab513662a42c2222fd8391c746b6add1b0c5611bef1abfc2d06162"},{"lo":240,"hi":320,"first":[47,173,1823],"last":[47,173,2423],"counts":[6915,82,11257,237683],"ceilings":[2623,31464,3866],"rowDigest":"67d4634745ae011e5101ce886d773b4306976ac924317a2962515ad9014aa7cd","bytes":19656,"receipt":"ddc2e48f9894c058b12c319038a4b480941d5b1fea4adb6c61063d1d07085a56"},{"lo":320,"hi":400,"first":[47,173,2437],"last":[47,173,3079],"counts":[7962,6,11908,345485],"ceilings":[3150,37788,5235],"rowDigest":"7d40d2becee22da856fa182eb62c7e48e3a3a470ff718987d238459bb0ac0d8b","bytes":19666,"receipt":"b10d27d173b954669e20ec10388983d9ba5f61396f7fd3efd0acea53ab3f67a2"},{"lo":400,"hi":480,"first":[47,173,3083],"last":[47,173,3727],"counts":[7445,0,11809,497359],"ceilings":[4337,52032,7054],"rowDigest":"415b273781904a50406b891ec7b38473635dcf976886ee0eca5061d8676db93c","bytes":19751,"receipt":"dcadf75ad43bc8231f9c75b82b532ea1da9942ca8114f06fe84bd88d30f16f7c"},{"lo":480,"hi":560,"first":[47,173,3733],"last":[47,173,4409],"counts":[6776,0,9700,619952],"ceilings":[5730,74477,8214],"rowDigest":"cd6c27a0cff30d68d6886e640d2a5616dacf9fc03a66aa3bd3d2d75611bcfa20","bytes":19774,"receipt":"04fd28ed02ed9e39fc33ddf789593da580a276ba463a6e4b36101b61e56777df"},{"lo":560,"hi":640,"first":[47,173,4421],"last":[47,173,5087],"counts":[5809,0,6949,626380],"ceilings":[6393,83096,8235],"rowDigest":"3d19522abb083c71dfed3f0b58a84ac9b910600dda1b1d1b985e28b497a33bf1","bytes":19703,"receipt":"bb087daf848f9749cfec26e075a4953abaf5c4974d868e8c3730a456d54e38db"},{"lo":640,"hi":720,"first":[47,173,5099],"last":[47,173,5791],"counts":[4968,0,4912,511052],"ceilings":[3306,26440,7328],"rowDigest":"a5c3a58730adcb12ce84ac64a51fbab461431e34dfedb1a8c62adfa8f7afbdd3","bytes":19694,"receipt":"f5ae7416dd74a365ecceb4f844113c4e26d206a9b82976fe36cc47fdab9e4bc8"},{"lo":720,"hi":800,"first":[47,173,5801],"last":[47,173,6473],"counts":[4880,0,3693,411938],"ceilings":[3299,21256,5682],"rowDigest":"cd958df684fc817ee0931800e5f7418ea45e0034704cb2a5fcb0cb10a84e3247","bytes":19695,"receipt":"97a95a00cfe4ba146feb68993dffc3d81fc437511b2cd8b17b530b14a172f004"},{"lo":800,"hi":880,"first":[47,173,6481],"last":[47,173,7207],"counts":[4855,0,3143,308591],"ceilings":[3340,20034,4567],"rowDigest":"0aab146d6a4627dbb1649b87eba8b9396eb643acccb4f20e3b4ef29377cec3ca","bytes":19817,"receipt":"fdfa788fdaee460b88e21ec5bde4c7231c4183973b453d130be85b6b06677888"},{"lo":880,"hi":960,"first":[47,173,7211],"last":[47,173,7919],"counts":[4805,0,2357,177864],"ceilings":[3418,20502,3068],"rowDigest":"07b57e4feb48d09590616f710f8c08b610941a49311bdd38d0e654ab271da394","bytes":19767,"receipt":"b9cea7ed2e111078740b30984a86f969d89d6e1abf0db788538fb5242ef50c30"},{"lo":960,"hi":1040,"first":[47,173,7927],"last":[47,173,8677],"counts":[4767,0,1032,44311],"ceilings":[3450,20694,1416],"rowDigest":"ccbe6344365c9db213069f93a4cff1ac7087cc81d141891c24da17be72da40be","bytes":19591,"receipt":"88c28d91d4adc531c54ecb5ee12aa33d6215f719b77b1f6c07b0645e374b70db"},{"lo":1040,"hi":1120,"first":[47,173,8681],"last":[47,173,9377],"counts":[4562,0,0,0],"ceilings":[0,0,0],"rowDigest":"b4602d717d2016ee6d484d1ae74a11a6a6376a2b677cee771caffd42ee3efeb6","bytes":18799,"receipt":"8be500212e4d48170541ea6d51e9a22fa8faccc0dec7a6269c6f90611b438b78"},{"lo":1120,"hi":1200,"first":[47,173,9391],"last":[47,173,10099],"counts":[3892,0,0,0],"ceilings":[0,0,0],"rowDigest":"1239f9f0e40f459d6ded528dfacae536c0389736c779a4df0aab9dda9c72ef7e","bytes":19014,"receipt":"75f6bb43cbccde4015143149e49413b340bd8663102374a3ad80374143b7d019"},{"lo":1200,"hi":1238,"first":[47,173,10103],"last":[47,173,10453],"counts":[477,0,0,0],"ceilings":[0,0,0],"rowDigest":"709d88f2f1719f030a06592ba274f7d587625d81d1e1e964025d1868a6168b08","bytes":9208,"receipt":"b277097e9af50227d4045912579b5a0aa3de827e722e191bc1e2b9e71e527748"}]}};
const PIN=PINS[selector],budget=PIN.summary;
function plan(row){
 const {V,N:N0,D:D0,R,slack}=row;
 const W=V.map(v=>v-1n),N=G*V.reduce((x,v)=>x*v,1n),g=t*slack+V.reduce((x,v)=>x*v,1n);
 check(g===N-A*t*W.reduce((x,v)=>x*v,1n),'native and symbolic gap');
 const axes=V.map(v=>axis(v,N,g,true)),F=axes.map(x=>x[1]),T=prefixTop(V);
 check(F.every(f=>f<=BigInt(budget.maxAxisFloor)),'frozen band symbolic-floor guard');
 const caps=pickCut(W,N,g,F,T,12n);
 let first=0n,honly=0n,windows=0n,slots=0n,zMax=0n,powerBits=0n,pairMax=0n,secondMax=0n;
 for(let i=0;i<3;i++){
  const ji=[0,1,2].filter(j=>j!==i),Q=ji.map(j=>V[j]);
  const minSecond=ji.map(j=>j<i?max(F[j],caps[j]):F[j]);
  for(let e=F[i];e<caps[i];e++){
   guard();first++;
   check(first<=240n,'per-support arithmetic first-slice guard');
   const [h,s,u]=loc(V[i],e),H=G*h,S=J*s,Den=t*u;
   const [h0,s0,u0]=loc(Q[0],minSecond[0]),[h1,s1,u1]=loc(Q[1],minSecond[1]);
   if(H*h0*h1>=A*Den*u0*u1){honly++;continue;}
   const ww=Q.map(q=>q-1n),N2=H*Q[0]*Q[1],gap=N2-A*Den*ww[0]*ww[1];
   check(gap>0n,'first-axis necessary condition on retained window');
   const base=pairCut(Q,H,S,Den);pairMax=max(pairMax,base);
   check(pairMax<=BigInt(budget.maxPairCap),'frozen band pair cap');
   const pairFloors=Q.map((v,j)=>H*[h0,h1][j]>S*[s0,s1][j]*ww[1-j]?max(minSecond[j],axis(v,N2,gap)[1]):minSecond[j]);
   const pairCaps=pickCut(ww,N2,gap,pairFloors,base,16n);
   for(let j=0;j<2;j++){
    const count=max(0n,pairCaps[j]-pairFloors[j]);
    if(count===0n)continue;
    const k=1-j,end=pairCaps[j]-1n;
    windows++;slots+=count;secondMax=max(secondMax,pairCaps[j]);
    const qp=bits(Q[j]),upper=bits(2n*max(ww[k]*S,H*(end+1n)))+end*qp;
    zMax=max(zMax,upper);powerBits=max(powerBits,(upper-1n)*bits(Q[k]));
    check(windows<=BigInt(budget.maxPerSupportWindows)&&slots<=BigInt(budget.maxPerSupportSlots)&&zMax<=BigInt(budget.maxZBits)&&powerBits<=BigInt(budget.maxPowerBits)&&secondMax<=BigInt(budget.maxSecondCap),'frozen band per-support and window guards');
   }
  }
 }
 return {V:V.map(num),nominal:[D0,N0,R,slack].map(num),gap:String(g),m:axes.map(x=>num(x[0])),F:F.map(num),T:num(T),caps:caps.map(num),
  first:num(first),honly:num(honly),windows:num(windows),slots:num(slots),zMax:num(zMax),powerBits:num(powerBits),pairMax:num(pairMax),secondMax:num(secondMax)};
}

check(10n*G<361n*t&&361n*47n**3n<400n*46n**3n&&47n**3n<2n*46n**3n,'fresh A=37 H and sigma coefficient bounds');
const p=47n,raw=rawSupports(p),{ans:nominalAll,negativeBands,conditionalVertices,conditionalGaps}=supports(p);
const nominal=nominalAll.filter(r=>(r.V[1]===173n)===(selector==='negative173'));
const rawSelected=selector==='negative173'?raw.near:raw.fix;
check(JSON.stringify(rawSelected)===JSON.stringify(nominal.map(r=>r.V.map(num))),'independent raw support mismatch');
check(nominalAll.length===3539&&raw.fix.length===2301&&raw.near.length===1238&&raw.positive.join(',')==='53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131,137,139,149,151,157,163,167'&&JSON.stringify(raw.negativeNear)==='[[173,10455]]'&&nominalPositive.join(',')===raw.positive.join(','),'exact mixed support census');
const ordinary=[],positiveNear=[],thresholds=[];
for(const q0 of raw.positive){
 const q=BigInt(q0);let E=1n;
 for(;E<=4096n;E*=2n){
  const [hp,,up]=loc(p,E),[hq,,uq]=loc(q,E);
  if(G*hp*hq>A*t*up*uq)break;
 }
 check(E<=4096n,'cutoff classification guard');
 (E<=64n?ordinary:positiveNear).push(q0);
 thresholds.push([q0,num(E),num((p-A)*q-A*(p-1n))]);
}
const mixed={ordinary,positiveNear,negativeNear:raw.negativeNear,thresholds};
check(ordinary.join(',')==='53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131,137,139,149,151,157'&&positiveNear.join(',')==='163,167','exact disjoint residual classes');
const local=nominal.map(plan);
const total=k=>local.reduce((s,r)=>{const z=s+r[k];check(Number.isSafeInteger(z),'exact aggregate count');return z;},0);
const maxRow=k=>Math.max(...local.map(r=>r[k]));
const summary={first:total('first'),honly:total('honly'),windows:total('windows'),slots:total('slots'),zeroFirst:local.filter(r=>r.first===0).length,zeroSlots:local.filter(r=>r.slots===0).length,maxZBits:maxRow('zMax'),maxPowerBits:maxRow('powerBits'),maxPerSupportSlots:maxRow('slots'),maxPerSupportWindows:maxRow('windows'),maxPairCap:maxRow('pairMax'),maxSecondCap:maxRow('secondMax'),maxAxisFloor:Math.max(...local.flatMap(r=>r.F))};
const hash=lines=>crypto.createHash('sha256').update(lines.map(s=>s+'\n').join('')).digest('hex');
const rowDigest=hash(local.map(r=>JSON.stringify(r))),supportDigest=hash(rawSelected.map(v=>v.join(',')));
const suggested=local.filter(r=>r.slots>0).sort((a,b)=>a.slots-b.slots||a.V[1]-b.V[1]||a.V[2]-b.V[2]).slice(0,1);
const overForecast=local.filter(r=>r.zMax>20000).map(r=>r.V);
const blockRows=[],blocks=[];
for(let i=0;i<local.length;i+=80){
 const rows=local.slice(i,i+80), sum=k=>rows.reduce((n,r)=>n+r[k],0),mx=k=>Math.max(...rows.map(r=>r[k]));
 const item={lo:i,hi:i+rows.length,first:rows[0].V,last:rows.at(-1).V,counts:['first','honly','windows','slots'].map(sum),ceilings:['zMax','powerBits','slots'].map(mx),rowDigest:hash(rows.map(r=>JSON.stringify(r)))};
 const canonical=JSON.stringify({selector,block:blocks.length+1,item,rows})+'\n';
 check(Buffer.byteLength(canonical)<=26000,'canonical review fragment too large');
 blockRows.push(rows);blocks.push({...item,bytes:Buffer.byteLength(canonical),receipt:crypto.createHash('sha256').update(canonical).digest('hex')});
}
const suggestedOrdinal=rawSelected.findIndex(v=>v.join(',')===suggested[0].V.join(','));
const out={selector,supportCount:rawSelected.length,lastQ:raw.lastQ,conditionalVertices,conditionalGaps,negativeBands,mixed,summary,suggested,suggestedOrdinal,overForecast,supportDigest,rowDigest,powerMax:num(powerMax),blocks};
check(raw.lastQ===337,'historical largest second base');
check(JSON.stringify(out)===JSON.stringify(PIN),'frozen summary, ordered rows and every review block hash');
guard();
if(blockArg){
 const b=Number(blockArg),pinned=blocks[b-1];
 check(!!pinned,'block beyond exact selector extent');
 const {bytes,receipt,...item}=pinned;
 console.log(JSON.stringify({selector,block:b,item,rows:blockRows[b-1]}));
}else console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
