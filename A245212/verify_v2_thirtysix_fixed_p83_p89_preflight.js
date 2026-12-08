'use strict';
// A245212 v2=36: arithmetic-only fixed negative-mixed p=83 or p=89.
// No terminal code, near work or other first-prime selector.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=4999, maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0];
if(argv.length!==1||!['83','89'].includes(selector))throw Error('scope is arithmetic-only, exactly one of p83 or p89');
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
// Independent raw support pass uses the exact A=37 vertex inequalities only.
// Near and positive cases, were they present, are reported but not planned.
function rawSupports(p){
 const w=p-1n, qcap=[], pos=[], negNear=[], fix=[];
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
  if(raw>=5000n){negNear.push([q,raw]);continue;}
  for(const r of primes){
   if(r<=q)continue;
   if(theH*r<=norm*(r-1n))break;
   fix.push([p,q,r]);
  }
 }
 return {lastQ:num(qcap.at(-1)),positive:pos.map(num),negativeNear:negNear.map(x=>x.map(num)),fix:fix.map(x=>x.map(num))};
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
const locked={"83":{"summary":{"first":4065,"honly":60,"windows":5935,"slots":93332,"zeroFirst":6,"zeroSlots":8,"maxZBits":1365,"maxPowerBits":10680,"maxPerSupportSlots":3757,"maxPerSupportWindows":144,"maxPairCap":136,"maxSecondCap":139,"maxAxisFloor":10774},"supportDigest":"684122e0d0ba42e18961a153c276cc22a204cf6b26201312fafbcb184510f6b4","rowDigest":"2b9a94c5c03b687d5b29d51ed41afb61c8d1e8eb2d6bd6e3777501c68585b5ac","powerMax":330,"budgets":[[[83,89,97],46,[5,5,4],11,0,19,75,203,1414,28,22],[[83,89,101],46,[4,5,6],11,0,17,73,203,1414,31,22],[[83,89,103],46,[6,5,5],12,1,20,77,203,1414,30,22],[[83,89,107],46,[6,6,5],12,1,20,85,203,1414,31,22],[[83,89,109],46,[7,6,5],13,1,22,90,203,1414,32,22],[[83,89,113],46,[7,6,5],13,0,22,108,224,1561,32,24],[[83,89,127],46,[9,8,6],16,1,26,135,223,1554,36,23],[[83,89,131],46,[9,9,6],16,1,29,163,270,1952,37,26],[[83,89,137],46,[10,10,6],18,0,31,177,278,2008,39,27],[[83,89,139],46,[11,10,6],19,0,32,185,278,1952,40,27],[[83,89,149],46,[13,9,9],21,0,37,231,301,2336,45,31],[[83,89,151],47,[13,12,7],22,0,36,238,301,2336,45,31],[[83,89,157],47,[15,14,7],25,0,40,287,324,2344,49,31],[[83,89,163],47,[16,15,8],27,0,45,342,357,2848,51,39],[[83,89,167],47,[14,16,11],28,0,47,382,370,2952,52,40],[[83,89,173],47,[16,18,12],31,1,51,451,397,3168,56,43],[[83,89,179],47,[22,16,13],34,0,56,540,414,3288,63,44],[[83,89,181],47,[18,21,14],36,1,57,567,419,3344,62,45],[[83,89,191],47,[28,21,16],44,1,70,792,502,4008,75,54],[[83,89,193],47,[30,22,17],46,2,70,851,535,4272,79,58],[[83,89,197],47,[32,24,18],50,1,76,989,541,4320,83,57],[[83,89,199],47,[34,25,19],53,1,82,1062,562,4488,87,59],[[83,89,211],47,[37,44,24],70,1,110,1795,769,6144,110,83],[[83,89,223],47,[47,47,47],88,0,140,3457,1011,8080,134,107],[[83,89,227],47,[47,47,47],78,0,113,3721,1178,9416,135,124],[[83,89,229],47,[47,47,47],72,0,95,3527,1265,10112,135,133],[[83,89,233],47,[47,47,47],56,0,56,2262,1274,8911,135,116],[[83,89,239],47,[47,47,47],28,0,19,453,1365,9548,136,136],[[83,89,241],47,[47,47,47],24,0,4,22,1365,9548,136,136],[[83,89,251],48,[48,48,48],0,0,0,0,0,0,0,0],[[83,97,101],46,[9,4,5],13,0,21,93,202,1407,35,21],[[83,97,103],46,[7,8,4],13,0,22,103,217,1512,35,23],[[83,97,107],46,[8,6,6],14,1,22,110,224,1561,34,24],[[83,97,109],46,[8,7,6],15,1,25,124,224,1561,34,24],[[83,97,113],46,[9,7,6],15,0,26,140,224,1561,36,24],[[83,97,127],46,[12,10,7],20,0,33,207,265,1848,42,28],[[83,97,131],46,[13,11,8],23,1,36,246,301,2176,44,29],[[83,97,137],46,[15,12,9],24,1,43,297,315,2400,48,32],[[83,97,139],46,[15,13,9],25,0,43,316,324,2448,48,32],[[83,97,149],47,[20,13,14],33,1,51,463,383,2776,58,36],[[83,97,151],47,[16,18,15],33,1,56,496,383,2848,57,37],[[83,97,157],47,[24,16,17],38,0,62,637,428,3176,65,41],[[83,97,163],47,[23,25,19],46,1,71,847,479,3824,71,50],[[83,97,167],47,[26,28,22],51,1,80,1038,534,4264,78,56],[[83,97,173],47,[33,35,26],64,2,97,1481,631,4904,92,64],[[83,97,179],47,[42,45,32],79,1,121,2255,794,6344,113,85],[[83,97,181],47,[46,49,35],87,0,136,2657,825,6560,122,85],[[83,97,191],47,[47,47,47],59,0,58,2272,1296,9424,131,120],[[83,97,193],47,[47,47,47],43,0,33,1196,1316,9205,131,131],[[83,97,197],47,[47,47,47],18,0,0,0,0,0,132,0],[[83,97,199],47,[47,47,47],6,0,0,0,0,0,132,0],[[83,101,103],46,[8,6,6],14,1,22,112,210,1463,33,22],[[83,101,107],46,[9,7,6],15,1,26,145,238,1659,35,26],[[83,101,109],46,[9,7,7],16,1,28,150,224,1561,35,24],[[83,101,113],46,[10,8,7],18,1,30,161,237,1652,37,25],[[83,101,127],46,[14,11,9],24,1,39,272,279,1946,45,29],[[83,101,131],46,[15,12,9],24,0,41,306,314,2504,47,33],[[83,101,137],46,[14,15,14],29,1,49,397,352,2552,51,33],[[83,101,139],46,[19,15,11],31,0,51,434,360,2832,55,37],[[83,101,149],47,[20,21,19],41,1,67,696,443,3296,63,43],[[83,101,151],47,[27,22,15],43,1,69,769,465,3488,71,44],[[83,101,157],47,[27,28,24],53,2,84,1092,533,4136,78,54],[[83,101,163],47,[35,36,29],67,1,106,1669,645,5080,95,66],[[83,101,167],47,[43,44,35],83,2,124,2323,775,6192,112,82],[[83,101,173],47,[47,47,47],83,0,125,3757,1066,8520,129,112],[[83,101,179],47,[47,47,47],41,0,30,958,1304,9121,130,130],[[83,101,181],47,[47,47,47],22,0,6,70,1304,9121,130,130],[[83,103,107],46,[9,7,7],16,1,29,156,252,1757,35,27],[[83,103,109],46,[9,7,7],16,0,28,152,237,1652,35,25],[[83,103,113],46,[10,8,7],18,0,28,163,245,1708,37,26],[[83,103,127],46,[15,12,10],25,1,41,294,293,2044,47,30],[[83,103,131],46,[17,13,10],28,0,45,352,330,2464,51,32],[[83,103,137],46,[20,16,12],33,1,52,462,375,2800,57,37],[[83,103,139],47,[21,17,12],34,0,55,518,383,3056,59,40],[[83,103,149],47,[30,24,16],47,1,73,888,488,3632,76,47],[[83,103,151],47,[32,26,17],52,0,81,1003,520,4152,80,54],[[83,103,157],47,[33,33,29],63,1,100,1535,630,5032,89,67],[[83,103,163],47,[46,46,39],88,2,132,2632,817,6416,117,84],[[83,103,167],47,[47,47,47],84,0,128,3728,1039,8304,128,110],[[83,103,173],47,[47,47,47],41,0,29,920,1308,9149,129,129],[[83,103,179],47,[47,47,47],0,0,0,0,0,0,0,0],[[83,103,181],47,[47,47,47],0,0,0,0,0,0,0,0],[[83,107,109],46,[11,8,8],20,1,30,167,232,1617,39,24],[[83,107,113],46,[12,9,8],20,1,35,227,258,1799,41,27],[[83,107,127],46,[18,14,11],30,1,50,392,337,2352,52,36],[[83,107,131],46,[20,15,13],33,1,54,481,375,2744,56,36],[[83,107,137],47,[25,19,15],40,1,65,673,424,3384,66,44],[[83,107,139],47,[21,21,21],42,1,70,764,451,3600,64,47],[[83,107,149],47,[34,33,31],66,1,103,1613,637,4808,90,62],[[83,107,151],47,[38,37,35],74,1,114,1951,705,5368,98,70],[[83,107,157],47,[47,47,47],87,0,134,3663,989,7704,127,100],[[83,107,163],47,[47,47,47],38,0,23,618,1310,9163,128,128],[[83,107,167],47,[47,47,47],0,0,0,0,0,0,0,0],[[83,109,113],46,[12,9,9],20,0,38,233,258,1799,41,27],[[83,109,127],46,[19,15,12],31,0,53,459,355,2478,54,37],[[83,109,131],46,[22,17,14],37,1,56,566,398,2936,60,38],[[83,109,137],47,[28,21,17],45,0,73,833,465,3376,71,43],[[83,109,139],47,[31,23,18],49,0,76,963,510,3704,77,48],[[83,109,149],47,[43,41,40],83,2,130,2386,772,6120,107,78],[[83,109,151],47,[47,47,47],95,0,144,3039,883,7056,126,91],[[83,109,157],47,[47,47,47],57,0,53,1994,1319,9592,127,130],[[83,109,163],47,[47,47,47],0,0,0,0,0,0,0,0],[[83,113,127],46,[24,17,15],38,1,63,622,387,2702,63,41],[[83,113,131],46,[28,21,18],45,1,70,816,457,3488,71,44],[[83,113,137],47,[39,28,23],61,1,91,1362,592,4376,92,57],[[83,113,139],47,[35,32,34],69,2,107,1668,637,5024,91,64],[[83,113,149],47,[47,47,47],62,0,62,2364,1336,10680,126,139],[[83,113,151],47,[47,47,47],34,0,15,328,1330,9303,126,126],[[83,113,157],47,[47,47,47],0,0,0,0,0,0,0,0],[[83,127,131],47,[47,47,47],47,0,30,921,1354,9848,123,123]]},"89":{"summary":{"first":2153,"honly":21,"windows":3160,"slots":55138,"zeroFirst":6,"zeroSlots":6,"maxZBits":1281,"maxPowerBits":9408,"maxPerSupportSlots":3639,"maxPerSupportWindows":144,"maxPairCap":125,"maxSecondCap":128,"maxAxisFloor":2378},"supportDigest":"cd61ef9564b06e150fda9835219f5e72a733f2c7b4a267761aa29fb289249853","rowDigest":"4cd9c4542468ee49654913680ba392a8688e0206a4ad95c307a34b9deed4df65","powerMax":347,"budgets":[[[89,97,101],45,[10,7,5],16,0,26,134,224,1561,38,24],[[89,97,103],45,[8,7,7],16,1,26,136,224,1561,34,24],[[89,97,107],45,[9,8,7],17,1,28,154,238,1659,36,25],[[89,97,109],45,[9,8,7],17,0,28,172,266,1855,36,29],[[89,97,113],45,[10,9,8],19,0,31,190,245,1708,38,26],[[89,97,127],46,[15,14,10],27,0,46,354,307,2142,48,32],[[89,97,131],46,[17,16,11],31,0,48,419,361,2736,52,36],[[89,97,137],46,[21,19,13],36,0,58,571,407,2952,60,38],[[89,97,139],46,[22,21,14],39,0,63,638,416,3168,62,41],[[89,97,149],46,[34,31,20],58,1,89,1230,552,4408,86,58],[[89,97,151],46,[37,34,22],63,1,95,1434,588,4680,92,61],[[89,97,157],46,[41,47,39],86,1,130,2493,773,6176,116,80],[[89,97,163],46,[46,46,46],73,0,96,3421,1153,9216,123,119],[[89,97,167],46,[46,46,46],36,0,19,514,1249,8736,124,124],[[89,97,173],46,[46,46,46],0,0,0,0,0,0,0,0],[[89,101,103],45,[9,8,8],18,1,26,155,238,1659,35,25],[[89,101,107],45,[10,9,8],19,1,30,186,245,1708,37,26],[[89,101,109],45,[11,9,9],20,1,32,209,266,1855,40,28],[[89,101,113],45,[12,10,9],21,0,37,246,281,1960,42,30],[[89,101,127],46,[19,17,13],34,1,55,499,349,2436,56,36],[[89,101,131],46,[22,19,15],38,1,62,623,413,3296,61,44],[[89,101,137],46,[28,25,18],48,0,77,936,497,3744,73,49],[[89,101,139],46,[31,28,20],54,1,82,1094,520,3960,79,50],[[89,101,149],46,[46,46,46],91,0,144,3041,851,6568,122,84],[[89,101,151],46,[46,46,46],83,0,127,3598,986,7736,122,100],[[89,101,157],46,[46,46,46],25,0,7,83,1238,8659,123,123],[[89,101,163],46,[46,46,46],0,0,0,0,0,0,0,0],[[89,103,107],45,[11,9,9],20,1,33,215,246,1715,39,26],[[89,103,109],45,[11,10,9],21,1,35,223,259,1806,39,27],[[89,103,113],45,[13,11,10],24,1,37,272,287,2002,43,30],[[89,103,127],46,[21,18,15],36,0,63,596,362,2527,59,37],[[89,103,131],46,[25,22,17],44,1,68,779,444,3464,67,45],[[89,103,137],46,[34,29,22],58,0,90,1256,557,4328,85,55],[[89,103,139],46,[38,33,24],64,0,99,1524,611,4880,93,63],[[89,103,149],46,[46,46,46],67,0,82,3006,1203,9408,122,120],[[89,103,151],46,[46,46,46],47,0,29,885,1269,8876,122,122],[[89,103,157],46,[46,46,46],0,0,0,0,0,0,0,0],[[89,107,109],45,[13,11,11],25,1,41,287,280,1953,43,29],[[89,107,113],45,[15,13,12],27,1,46,349,302,2107,47,32],[[89,107,127],46,[28,23,19],48,0,77,921,463,3234,72,48],[[89,107,131],46,[35,29,24],60,1,91,1332,563,4496,86,58],[[89,107,137],46,[55,45,35],91,0,139,2793,820,6304,125,79],[[89,107,139],46,[46,46,46],84,0,130,3556,955,7568,120,96],[[89,107,149],46,[46,46,46],0,0,0,0,0,0,0,0],[[89,109,113],45,[17,13,13],30,1,47,398,307,2142,51,31],[[89,109,127],46,[33,27,23],56,1,87,1180,514,3591,82,52],[[89,109,131],46,[43,35,29],73,0,113,1869,662,5096,101,64],[[89,109,137],46,[46,46,46],77,0,106,3607,1083,8496,120,107],[[89,109,139],46,[46,46,46],57,0,50,1644,1281,9320,120,128],[[89,113,127],46,[49,38,34],82,1,125,2277,692,4837,112,71],[[89,113,131],46,[46,46,46],77,0,110,3639,1060,8112,119,101],[[89,113,137],46,[46,46,46],0,0,0,0,0,0,0,0],[[89,113,139],46,[46,46,46],0,0,0,0,0,0,0,0]]}};
function plan(row,budget){
 const [vList,topLock,capsLock,firstLock,honlyLock,windowLock,slotLock,zLock,powerLock,pairLock,secondLock]=budget;
 const {V,N:N0,D:D0,R,slack}=row;
 check(V.join(',')===vList.join(','),'frozen exact support row');
 const W=V.map(v=>v-1n),N=G*V.reduce((x,v)=>x*v,1n),g=t*slack+V.reduce((x,v)=>x*v,1n);
 check(g===N-A*t*W.reduce((x,v)=>x*v,1n),'native and symbolic gap');
 const axes=V.map(v=>axis(v,N,g,true)),F=axes.map(x=>x[1]),T=prefixTop(V);
 const caps=pickCut(W,N,g,F,T,12n);
 check(T===BigInt(topLock)&&caps.join(',')===capsLock.join(','),'frozen exact first cut');
 let first=0n,honly=0n,windows=0n,slots=0n,zMax=0n,powerBits=0n,pairMax=0n,secondMax=0n;
 for(let i=0;i<3;i++){
  const ji=[0,1,2].filter(j=>j!==i),Q=ji.map(j=>V[j]);
  const minSecond=ji.map(j=>j<i?max(F[j],caps[j]):F[j]);
  for(let e=F[i];e<caps[i];e++){
   guard();first++;
   check(first<=BigInt(firstLock),'frozen first quota');
   const [h,s,u]=loc(V[i],e),H=G*h,S=J*s,Den=t*u;
   const [h0,s0,u0]=loc(Q[0],minSecond[0]),[h1,s1,u1]=loc(Q[1],minSecond[1]);
   if(H*h0*h1>=A*Den*u0*u1){honly++;check(honly<=BigInt(honlyLock),'frozen H-only quota');continue;}
   const ww=Q.map(q=>q-1n),N2=H*Q[0]*Q[1],gap=N2-A*Den*ww[0]*ww[1];
   check(gap>0n,'first-axis necessary condition on retained window');
   const base=pairCut(Q,H,S,Den);pairMax=max(pairMax,base);
   check(pairMax<=BigInt(pairLock),'frozen pair-cut ceiling');
   const pairFloors=Q.map((v,j)=>H*[h0,h1][j]>S*[s0,s1][j]*ww[1-j]?max(minSecond[j],axis(v,N2,gap)[1]):minSecond[j]);
   const pairCaps=pickCut(ww,N2,gap,pairFloors,base,16n);
   for(let j=0;j<2;j++){
    const count=max(0n,pairCaps[j]-pairFloors[j]);
    if(count===0n)continue;
    const k=1-j,end=pairCaps[j]-1n;
    windows++;slots+=count;secondMax=max(secondMax,pairCaps[j]);
    const qp=bits(Q[j]),upper=bits(2n*max(ww[k]*S,H*(end+1n)))+end*qp;
    zMax=max(zMax,upper);powerBits=max(powerBits,(upper-1n)*bits(Q[k]));
    check(upper-1n<maxExponent&&windows<=BigInt(windowLock)&&slots<=BigInt(slotLock)&&zMax<=BigInt(zLock)&&powerBits<=BigInt(powerLock)&&secondMax<=BigInt(secondLock),'frozen window/slot/bit quota');
   }
  }
 }
 check([first,honly,windows,slots,zMax,powerBits,pairMax,secondMax].join(',')===[firstLock,honlyLock,windowLock,slotLock,zLock,powerLock,pairLock,secondLock].join(','),'frozen exact workload row');
 return {V:V.map(num),nominal:[D0,N0,R,slack].map(num),gap:String(g),m:axes.map(x=>num(x[0])),F:F.map(num),T:num(T),caps:caps.map(num),
  first:num(first),honly:num(honly),windows:num(windows),slots:num(slots),zMax:num(zMax),powerBits:num(powerBits),pairMax:num(pairMax),secondMax:num(secondMax)};
}

check(10n*G<361n*t&&361n*83n**3n<400n*82n**3n&&83n**3n<2n*82n**3n,'fresh A=37 H and sigma coefficient bounds');
const p=BigInt(selector), raw=rawSupports(p), nominal=supports(p);
check(JSON.stringify(raw.fix)===JSON.stringify(nominal.map(r=>r.V.map(num))),'independent raw support mismatch');
check(nominal.length===(p===83n?110:53)&&raw.positive.length===0&&raw.negativeNear.length===0,'historical fixed and residual cardinality');
const {budgets,summary:bs,supportDigest:bsd,rowDigest:brd,powerMax:bM}=locked[selector];
check(budgets.length===nominal.length,'frozen budget cardinality');
const local=nominal.map((r,i)=>plan(r,budgets[i]));
const total=k=>local.reduce((s,r)=>{const z=s+r[k];check(Number.isSafeInteger(z),'exact aggregate count');return z;},0);
const maxRow=k=>Math.max(...local.map(r=>r[k]));
const summary={first:total('first'),honly:total('honly'),windows:total('windows'),slots:total('slots'),zeroFirst:local.filter(r=>r.first===0).length,zeroSlots:local.filter(r=>r.slots===0).length,maxZBits:maxRow('zMax'),maxPowerBits:maxRow('powerBits'),maxPerSupportSlots:maxRow('slots'),maxPerSupportWindows:maxRow('windows'),maxPairCap:maxRow('pairMax'),maxSecondCap:maxRow('secondMax'),maxAxisFloor:Math.max(...local.flatMap(r=>r.F))};
const hash=lines=>crypto.createHash('sha256').update(lines.map(s=>s+'\n').join('')).digest('hex');
const rowDigest=hash(local.map(r=>JSON.stringify(r))),supportDigest=hash(raw.fix.map(v=>v.join(',')));
const out={selector,raw,rows:local,summary,supportDigest,rowDigest,powerMax:num(powerMax)};
check(raw.lastQ===(p===83n?131:113),'historical largest second base');
check(JSON.stringify(summary)===JSON.stringify(bs)&&supportDigest===bsd&&rowDigest===brd&&powerMax===BigInt(bM),'frozen aggregate and row hashes');
guard();console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
