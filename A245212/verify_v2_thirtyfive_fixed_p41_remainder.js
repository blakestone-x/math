'use strict';
// A35: exact fixed p=41 selectors 1–79 except frozen pilot 11.
const A=36n,T=1n<<A,G=(A-1n)*T+1n,J=T-1n;
const PR=[41], SMAX=4999, ECAP=20000, SYMBOLIC_FLOOR_CAP=1000000n;
const selector=Number(process.argv[2]);
if(process.argv.length!==3||!Number.isSafeInteger(selector)||selector<1||selector>79||selector===11)throw Error('only p41 fixed selectors 1 through 79 except 11');
const crypto=require('node:crypto');
const digest=x=>crypto.createHash('sha256').update(JSON.stringify(x)).digest('hex');
const RSS_CAP=150*1024, MAX_WINDOWS=12000, MAX_SLOTS=300000, MAX_SUPPORTS=176;
const start=process.hrtime.bigint();
const PLAN_DIGEST='c0f1f8f78197d4f16f0185e202d7aaadbf96dabcada4bcc6a8956c0b9b70f50b';
function checkRss(){chk(process.resourceUsage().maxRSS<=RSS_CAP,'hard Node RSS guard');}
const ps=[],bad=new Uint8Array(SMAX+1);
for(let n=2;n<=SMAX;n++)if(!bad[n]){
 ps.push(n);for(let j=n*n;j<=SMAX;j+=n)bad[j]=1;
}
function chk(b,s){if(!b)throw Error(s);}
function prod(xs){return xs.reduce((x,y)=>x*y,1n);}
function ceil(a,b){chk(a>=0n&&b>0n,'ceil domain');return(a+b-1n)/b;}
function index(x){chk(x>=1n&&x<=BigInt(ECAP),'exponent cap '+x);return Number(x);}
const hCache=new Map();
let maxLocalPowerExponent=0,maxLastPowerExponent=0,maxPairProofExponent=0;
function bits(x){return x.toString(2).length;}
function loc(p,e){
 chk(e>=1&&e+1<=ECAP,'loc exponent cap, including p*x');
 maxLocalPowerExponent=Math.max(maxLocalPowerExponent,e+1);
 const k=p+','+e;
 if(hCache.has(k))return hCache.get(k);
 const x=p**BigInt(e),u=BigInt(e+1)*x,s=(p*x-1n)/(p-1n),h=(p*u-s)/(p-1n);
 const z=[h,s,u];
 if(hCache.size<10000)hCache.set(k,z);
 return z;
}
// Only compare H terms at actual exponents. The following cube endpoints have
// n=1 exponents only in a single theorem-level symbolic inequality.
function vertexGaps(V){
 return [-1,0,1,2].map(i=>{
  let H=G,S=J,D=T;
  for(let j=0;j<3;j++){
   const v=V[j];
   if(i===j){H*=v;S=0n;D*=v-1n;}
   else{H*=2n*v+1n;S*=v+1n;D*=2n*v;}
  }
  return A*D-H-S;
 });
}
function uniformVertexBounds(){
 const mins=[[41,293,307]], exact=[["660991962134926233","5194161634289355","398002662116411751","400887918066648285"]];
 for(let i=0;i<mins.length;i++){
  const [p,q,r]=mins[i],pi=ps.indexOf(p),delta=p-36,B=36*(p-1);
  chk(pi>=0,'minimum first prime');
  const qi=ps.findIndex((v,k)=>k>pi&&delta*v>B);
  chk(qi>pi&&q===ps[qi]&&r===ps[qi+1],'least ordered negative-mixed pair');
  const vals=vertexGaps([p,q,r].map(BigInt));
  chk(vals.every(g=>g>0n)&&JSON.stringify(vals.map(String))===JSON.stringify(exact[i]),'all four strict vertex gaps');
 }
 const v=37n,w=v-1n;
 chk(G*10n<351n*T,'alpha bound');
 chk(351n*v**3n<400n*w**3n&&v**3n<2n*w**3n,'upper coeffs');
 chk(4n*3n*40n+6n*w<8n*4n*w,'triple reciprocal error constant');
 chk(2n*2n*40n+4n*w<8n*2n*w,'pair reciprocal error constant');

}
function domain(){const rows=[];
 for(const p0 of PR){
  const p=BigInt(p0),w=p-1n, B=A*w, delta=p-A;
  for(let qi=ps.indexOf(p0)+1;qi+1<ps.length;qi++){
   const q=BigInt(ps[qi]);
   if(delta*q>=2n*(B+1n)||B*(2n*q-1n)<delta*q*q)break;
   const D=delta*q-B;
   if(D<=0n)continue;
   const R=(B*(q-1n)-1n)/D;
   if(R>=5000n)continue;
   for(let ri=qi+1;ri<ps.length&&BigInt(ps[ri])<=R;ri++)
    rows.push([p,q,BigInt(ps[ri])]);
  }
 }
 return rows;
}
function ratio(V){return[G*prod(V),T*prod(V.map(v=>v-1n))];}
function axisFloor(v,N,D){
 const g=N-A*D;chk(g>0n,'positive top');
 const m=N/((v-1n)*g);
 if(m<2n)return 1;
 const r=N%((v-1n)*g);
 chk(r>0n&&m<=SYMBOLIC_FLOOR_CAP&&bits(N)<=ECAP,'axis symbolic floor/pole guard');
 // Large floors remain integers only; no such local power is formed.
 return Number(m<BigInt(bits(N))&&m<=BigInt(ECAP)&&v**m*r<N?m-1n:m);
}
function widths(E,F){return E.map((k,i)=>Math.max(0,k-F[i]));}
function analyticCap(V){
 const p=V[0],w=p-1n,r=V[2],W=prod(V.map(v=>v-1n));
 const D1=T*W*(r-1n),D2=D1*(r-1n),D3=T*W*W;
 const K1=ceil(160n*D1,w),K2=ceil(80n*D2*K1,w),error=8n;
 const cof=2n*error*D3*K1*K2;
 chk(D3*K1*K2>=D1&&D3*K1*K2>=D2*K1,'top constant order');
 for(let a=1n,x=p*p;a<=256n;a++,x*=p)
  if(G*a*a>J*(r-1n)&&x>cof*(a+1n)**3n)return Number(a);
 throw Error('fixed top cap unavailable');
}
function chooseTriple(V,N,g,F,ac){
 let best=ac?[ac,ac,ac]:null,total=ac?widths(best,F).reduce((x,y)=>x+y,0):Infinity;
 for(let i=1;i<=10;i++)for(let j=1;i+j<=11;j++){
  const m=[i,j,12-i-j].map(BigInt);
  const z=V.map((v,k)=>ceil(12n*N,g*(v-1n)*m[k])-1n);
  if(z.some(e=>e<1n||e>BigInt(ECAP)))continue;
  const E=z.map(Number);
  const w=widths(E,F),s=w.reduce((a,b)=>a+b,0);
  if(s<total){best=E;total=s;}
 }
 return best;
}
function pairExactCap([q,r],H,S,den){
 const w=q-1n,W=w*(r-1n),N=H*q*r,D=den*W,g=N-A*D;
 chk(g>0n,'positive frozen pair edge');
 const D1=D*(r-1n),D2=D*W,K=ceil(80n*D1,w),C=16n*D2*K;
 chk(D2*K>=D1,'pair constant order');
 let z=1n;
 for(const v of [q,r]){
  const d=g*(v-1n);
  if(N%d===0n&&z<N/d)z=N/d;
 }
 const mono=1n+2n*S*(r-1n)/H;
 if(mono>z)z=mono;
 const powerLimit=BigInt(ECAP);
 chk(z+1n<=powerLimit,'pair pole envelope');
 for(let a=z,x=q**(a+1n);a+1n<=powerLimit;a++){
  maxPairProofExponent=Math.max(maxPairProofExponent,Number(a+1n));
  if(x>C*(a+1n))return index(a);
  if(a+1n<powerLimit)x*=q;
 }
 throw Error('pair fixed cutoff');
}
function pairCap(V,N,g,F,k){
 let best=[k,k],total=widths(best,F).reduce((x,y)=>x+y,0);
 function put(E){
  if(E.some(e=>e<1n||e>BigInt(ECAP)))return;
  const w=widths(E.map(Number),F),s=w[0]+w[1];
  if(s<total){total=s;best=E.map(Number);}
 }
 for(let i=1n;i<16n;i++)
  put([ceil(16n*N,g*(V[0]-1n)*i)-1n,ceil(16n*N,g*(V[1]-1n)*(16n-i))-1n]);
 for(const i of [0,1]){
  const j=1-i,e=BigInt(F[i]),K=(V[i]-1n)*(e+1n),other=g*K-N, E=[];
  if(other<=0n)continue;
  E[i]=e;E[j]=ceil(N*K,other*(V[j]-1n))-1n;put(E);
 }
 return best;
}
function firstCount(V,jobs,rowBudget){
 const [N,D]=ratio(V),ac=analyticCap(V);
 const F=V.map(v=>axisFloor(v,N,D)), E=chooseTriple(V,N,N-A*D,F,ac);
 chk(E,'top cut unavailable '+[V,F,ac]);
 chk(widths(E,F).every(w=>w===0)===(Math.min(...F)>=ac),'analytic-only support tally');
 chk(Math.max(...F)<=ECAP||widths(E,F).every(w=>w===0),'large symbolic floor must be analytic-only');
 const m={maxR:Number(V[2]),maxAxisPowerBits:Math.max(...V.map((v,i)=>bits(v)*F[i])),maxTerminalBits:0,analyticTopOnly:Math.min(...F)>=ac?1:0,maxAc:ac,minFloor:Math.min(...F),maxFloor:Math.max(...F),maxFirst:Math.max(...E),first:0,cut:0,pairWindows:0,pairVolume:0,maxPair:0,maxPairWidth:0,harmonicBeats:0,maxBits:0};
 checkRss();
 const tier={idx:runs.length,support:V.map(Number),empty:Math.min(...F)>=ac,first:0,windows:0,slots:0,cap2:rowBudget[9]};
 runs.push(tier);
 chk(Math.max(...E)===rowBudget[8]&&Math.max(...F)===rowBudget[10],'fixed support exponent cap agreement');
 for(let i=0;i<3;i++)for(let e=F[i];e<E[i];e++){
  m.first++;
  chk(++tier.first<=rowBudget[3]&&++sums.first<=GUARD.first,'entered first-axis slots guard');
  const w=[0,1,2].filter(j=>j!==i),Z=w.map(j=>V[j]),U=w.map(j=>j<i?Math.max(F[j],E[j]):F[j]);
  const [h,s,u]=loc(V[i],e),X=G*h*prod(Z),Y=T*u*prod(Z.map(v=>v-1n)),g=X-A*Y;
  chk(g>0n,'first floor failed');
  const hz=Z.map((v,j)=>loc(v,U[j]));
  if(G*h*hz[0][0]*hz[1][0]>=A*T*u*hz[0][2]*hz[1][2]){chk(++m.cut<=rowBudget[4]&&++sums.cut<=GUARD.cut,'H-only cut guard');continue;}
  const k=pairExactCap(Z,G*h,J*s,T*u),K=pairCap(Z,X,g,U,k);
  if(K[0]!==k||K[1]!==k)m.harmonicBeats++;
  const widths0=widths(K,U),v=widths0[0]+widths0[1];
  m.pairVolume+=v;m.pairWindows+=widths0.filter(x=>x>0).length;
  m.maxPair=Math.max(m.maxPair,...K);
  m.maxPairWidth=Math.max(m.maxPairWidth,v);
  m.maxBits=Math.max(m.maxBits,bits(h));
  for(let j=0;j<2;j++)if(widths0[j]>0){
   const f=K[j]-1,v=Z[1-j],p=Z[j];
   // |Zfinal| <= Hprefix+(v-1)*Sprefix. Bound the actual factors without
   // constructing or testing any second- or last-exponent tuple.
   const b=bits(G)+bits(h+s)+(f*bits(p)+1)+bits(BigInt(f+2))+bits(v)+2;
   m.maxTerminalBits=Math.max(m.maxTerminalBits,b);
   chk(++tier.windows<=rowBudget[5]&&(tier.slots+=widths0[j])<=rowBudget[6]&&tier.slots<=GUARD.oneSupportSlots,'support planning cap');
   chk(jobs.length<GUARD.windows&&(sums.slots+=widths0[j])<=GUARD.slots&&b<=rowBudget[7]&&b<=GUARD.zBits&&K[j]<=rowBudget[9],'planned window cap');
   jobs.push({tier,firstPrime:V[i],firstExponent:e,f0:U[j],f1:K[j],p,v,dFloor:j===1?Math.max(U[0],K[0]):U[1],H:G*h,S:J*s,D:T*u,zBits:b});
  }
 }
 return m;
}

function finiteRow(V,t){
 return [Number(V[1]),Number(V[2]),t.analyticTopOnly,t.first,t.cut,t.pairWindows,t.pairVolume,t.maxTerminalBits,t.maxFirst,t.maxPair,t.maxFloor,t.maxBits];
}
function cutIntoShards(rows){
 const groups=[];
 let a=0,w=0,z=0;
 function seal(i){
  if(i>a)groups.push([a,i]);
  a=i;w=0;z=0;
 }
 for(let i=0;i<rows.length;i++){
  const r=rows[i],nw=r[5],nz=r[6];
  chk(nw<=MAX_WINDOWS&&nz<=MAX_SLOTS,'individual support above greedy cap');
  if(i-a===MAX_SUPPORTS||w+nw>MAX_WINDOWS||z+nz>MAX_SLOTS)seal(i);
  w+=nw;z+=nz;
 }
 seal(rows.length);
 return groups;
}
function shardSummary(rows,[a,b]){
 const rs=rows.slice(a,b),sum=k=>rs.reduce((s,r)=>s+r[k],0),max=k=>Math.max(...rs.map(r=>r[k]));
 return [a,b,rs[0].slice(0,2),rs.at(-1).slice(0,2),sum(2),sum(3),sum(4),sum(5),sum(6),max(7),max(8),max(9),max(6),max(2),max(1),digest(rs)];
}

const resultMap={"1":["368059db3a8feb5d1156f18f2fc9a042dc592d5a756b6f15ef8337cfb769f463",[11207,236572,0,107027,128345,55,163,982,0,1403,8395],[126,1017,126],[]],"2":["cf1caa316437ca808e4bf46f3f4b60801409ba65bf5bdfcc77d9db526678c444",[7639,296693,0,141323,153919,28,215,1208,0,2152,9725],[197,1178,182],[]],"3":["87d2ce49da88de7b06cd4a25f7f309546801035fb8493f1c6349a3024730c64e",[5923,296327,0,136177,158675,17,226,1232,0,2508,9147],[231,1108,285],[]],"4":["d88094b00333db1dfd78883ed989305b48d55021fe1aeec5bbe7dae5ebe40965",[5667,298587,0,81514,213816,18,417,2822,0,2135,8502],[280,1100,290],[]],"5":["9e43c55af5eeab0bd12272e4ea694130c02e98957890120bb303c9ffdda0ad5b",[4490,292455,0,60610,227728,26,514,3577,0,2548,13596],[336,1300,292],[]],"6":["87556a7e38e57da3ae593c94ed7c784464ce93d0f3e25ea41a3d84c9038c10c3",[3472,294107,0,35052,253589,17,595,4854,0,3094,12898],[401,1682,295],[]],"7":["bfa9bf9272d746c8e9b379c5679fc73df86c3c662f126eaefdc4e6f39575a76b",[2719,299707,0,17088,276657,9,824,5129,0,3174,14401],[372,2048,302],[]],"8":["26aa7afabde0e056cfcee53e65da00ddbf937deccff48c3071bb21c17fc93d02",[2220,291583,0,17025,268008,4,1187,5359,0,3291,16773],[437,2404,304],[]],"9":["86e8a35d4b5407a92fc7501bcf5727ff38ec88d29284856827afa03c5d7a86e8",[2159,295431,0,24634,264026,0,2173,4598,0,3314,16507],[440,3082,306],[]],"10":["a4b199f269b76d3bf87c9c835d3362358db1253c0ebd59692fa2ac6da38531bf",[2518,296226,0,42260,247464,0,2856,3646,0,3356,12773],[810,2385,310],[]],"12":["4f200b5ca0d431a7f3f84486137d96b48298c6772fd77777c8f969501f47d203",[9477,298956,0,139679,157880,25,200,1172,0,1804,8894],[164,1075,160],[]],"13":["8e88e588565c680974daf4465d0ec5769d82e08bd23f03c03a04c98f8ce7ca3e",[6301,293917,0,135145,157337,15,226,1194,0,2429,8811],[219,1065,282],[]],"14":["788199ed6471570c3b61bfd00e32ccf5f666eeeeb5002aa9afe66e079e81d52d",[5697,295553,0,80761,211830,24,375,2563,0,2113,10302],[278,1245,286],[]],"15":["0ea510991979059e3511b3cb32f3f32ea70165f2cce0779c6bc27102be54d74f",[4384,298222,0,58843,235043,23,516,3797,0,2750,11014],[361,1331,290],[]],"16":["f1ef9e945f8d31e0f916c6bea6319c0c54b2d37b64c91ce2c076ed0cfe1dedb4",[2975,289602,0,22011,262041,7,645,4898,0,3080,12215],[392,1604,292],[]],"17":["ee74fb7f7a3c595da8d1f7a3c9e5b694cf2247f9513c250a0d874f7443ce5a86",[2465,299383,0,18771,273907,4,1099,5602,0,3197,15353],[423,2122,295],[]],"18":["4d34400a923bf1200f6aa532660d553d1f93be1b031fe2c4d84418949bd476ef",[2193,296030,0,28994,260651,0,1864,4521,0,3274,15387],[480,2873,302],[]],"19":["d77b048b45755b76a7a0fc7f268da7d12b3ef16b2d5590e56bc13e40137f10d6",[6395,299432,0,91186,203425,16,2618,2187,0,3329,16871],[6104,3150,308],[]],"20":["ed29709de76949916c500785ff06beaeee677175f404ce7ab923295068883248",[10003,295807,0,137188,157171,33,206,1209,0,1789,8191],[161,989,158],[]],"21":["bc737bb63059e71489d5cdcb59adbef8a5dfe3c6b35db27fb9d2d9ebd209ee3a",[6591,297978,0,132266,163998,27,245,1442,0,2429,12038],[220,1453,276],[]],"22":["3f592477b7442ae7643de0de2137f97290583d2ebe7acb35341ce00ef7f0f374",[5558,298394,0,79981,215365,22,379,2647,0,2203,10487],[293,1266,285],[]],"23":["9dae8dbf5236d5297bad9b4293365946cc16358f719fb6aff5a9d1f0fa3f8471",[4074,299226,0,53410,241509,17,501,3789,0,2823,8879],[370,1404,288],[]],"24":["f46a4c38d90e52bd783df67d55ce2eb761606dcebd98f958653740759548a312",[2746,290967,0,20606,264394,4,738,5225,0,3074,16448],[386,1985,291],[]],"25":["72700d1d7c46460396c349f1f6ceccb8955a91a071cf4d4e9680001343730958",[2274,297450,0,20618,269887,1,1445,5499,0,3188,13271],[420,2478,294],[]],"26":["db57bbc866ad5cd8121e5c163913053938de94d099ea2ac47cd0117ac7dd95ca",[2509,299812,0,48836,244667,0,2673,3636,0,3278,15361],[874,2868,302],[]],"27":["233d2ad25ad5c07abfb149ae33b0d3cb876990260ff9d65458d2b6c20a76fd86",[8814,208525,0,100831,106417,33,647,597,0,3300,16395],[5183,3061,305],[]],"28":["e845343661b74e2e03c9f3d7b46e3a04ff079b9ffe53f6e79f71784caa6b1538",[7827,298832,0,140436,156836,30,229,1301,0,2105,9223],[189,1111,184],[]],"29":["f1697da558f903ea668a7820e29067bf999bd7b47f831153300b4cac8b06e8b9",[6006,299370,0,103197,193458,32,306,2377,0,2378,12962],[260,1470,281],[]],"30":["497327b148cf7aaa15635ebfecb434e71ac2b53b961b6fa8676feb35a5814780",[4455,292323,0,60471,227575,21,609,3647,0,2753,9007],[358,1345,285],[]],"31":["ddb09241f688be6e4ce0485c0198549816cc8f08ec494c328184132b655f4629",[2828,290974,0,22803,262359,3,868,4941,0,3039,12280],[383,1833,288],[]],"32":["a1135718c4394f27dedeec2672af6dc4e4326f8a1a34dfbff4422fda774dbf64",[2240,292213,0,25345,260687,0,1494,4687,0,3162,16025],[434,2992,291],[]],"33":["0137b23e4a166e2dea74e50b3f5f53986cda422f06683e6933eb57bf1fb4f315",[6555,298895,0,92464,201842,19,2172,2398,0,3261,16373],[4924,3057,300],[]],"34":["485e74944ec0ab2a33197e99175ddfd9a4379196ec7e15a5794373834a9426f2",[8435,294236,0,137200,155754,17,201,1064,0,2138,11510],[190,1376,191],[]],"35":["60fa4d925818a61ddba0caf7a25c376561e34240396688ea78e57b6c53a103a8",[5549,295148,0,79528,212274,31,368,2947,0,2223,11234],[292,1343,271],[]],"36":["d452e8ae51ec636de5eefb971e6bb4a7ae55bf3b10082a0ea5dec0e612055a83",[3039,297799,0,32650,259093,5,859,5192,0,3004,10758],[393,2009,275],[]],"37":["36e2db39ca1b8621478b96303af45426b19f45a522daa234412fecd7b31ce2e1",[6735,299204,0,94499,200559,14,1709,2423,0,3103,14798],[2425,2763,284],[]],"38":["a2f099e37d5aa13ffce18975e61caf78b51b0ca7c6038a3b92130a76ccf8874f",[8077,298791,0,133036,164354,12,211,1178,0,2210,7952],[202,948,264],[]],"39":["1131a616c3fd29b92e590f1c57992aa863bebd415ba1f8d9f0f11b4060e8899b",[4696,294404,0,65096,225549,16,421,3322,0,2761,8246],[354,1368,270],[]],"40":["80842c94c1075007b9890c518203218f46faac8ed951d61eabcec255777508b3",[2540,295077,0,34874,253791,2,1356,5054,0,2999,16727],[475,2602,274],[]],"41":["582a9e8f68b826966ea0878621527ceca67ed5fb35429193c84eab890ae07320",[9773,298969,0,142065,154908,30,787,1179,0,3075,15575],[2279,2908,281],[]],"42":["67c83fc6e33bdb89624f476a04f672c41631feace652c6953eca71789d4ed141",[5400,296242,0,81316,211490,20,401,3015,0,2696,10017],[343,1188,265],[]],"43":["fa0a397bc9b4824d99e9da10a34cf31aed61fcdb4a66e527fbb094b5ab7ab5f7",[3080,299892,0,62637,231617,4,1671,3963,0,2978,15671],[2189,2926,271],[]],"44":["14598d652e2d8b933ae9c9a517e49ca5669412386a124477f8afa560d3b151bc",[9875,297959,0,136811,159887,16,219,1026,0,2026,8591],[205,1018,256],[]],"45":["6f0a7d78ffed133e1e6e7616538506c97cc0d0416e8d34f7047ad7cbaf65142f",[4476,292523,0,60890,227577,5,475,3576,0,2872,10483],[374,1403,266],[]],"46":["9bc591bb9b40dfe2770f2bd5c4fe10e75fe95b7b0ce700dd06d1eba3a76099c6",[6608,299407,0,91588,203634,8,1428,2749,0,2978,14112],[2206,2635,271],[]],"47":["ef147df277119d4f890fd34a0681decb792b22fa2da44dc7a8cbee246e5724aa",[7060,296523,0,114738,179926,12,254,1593,0,1961,9124],[272,1079,257],[]],"48":["2deb90228291cef3b24c16698e7a41bf268a88580cc018a63c5f6eceaac82d83",[3212,299881,0,50980,243432,6,1163,4300,0,2939,13619],[521,2543,267],[]],"49":["0b6b5d0f5124b68c3b722339cfdd78dabec669ba1763238f490d257947573aef",[9309,296660,0,139847,155223,31,486,1073,0,2961,14894],[2084,2781,269],[]],"50":["344ba5edae5503adeb701fad79b2acdc2ea212d73de2eeb99622a9db9a8b5094",[4233,292751,0,56217,231902,7,580,4045,0,2901,9392],[372,1754,263],[]],"51":["d157804729af760ebf5a8a2152564316b54e0bebd5bb49932d11cfbbcef17e53",[7871,294467,0,110334,181260,16,907,1950,0,2944,13105],[2057,2447,267],[]],"52":["1481508ab6c9ab64b295ca1139bbb7f62895933e03a77e1e6cabed13abb3b06f",[4783,290072,0,68429,217987,10,467,3179,0,2840,12473],[369,1652,257],[]],"53":["8154846e78806ed9184ba5f7060ce4aff5ed22172e0cf30a6c8d9a47d2a921c4",[7656,298020,0,120685,174332,16,1013,1974,0,2919,13587],[1598,2537,264],[]],"54":["62fc0dcf7de5e2fabb6cf15bc97c75e96301cb001b82cd2a532b01546860c7ca",[4493,294660,0,62568,227781,12,651,3648,0,2825,10654],[381,1567,255],[]],"55":["3ce7b45bfb35c7caa628855818541607d98d9cf827314706618f41236454d701",[8081,295800,0,128404,165270,19,624,1483,0,2903,12805],[1663,2391,262],[]],"56":["3fd7f9495e2824769e352281a4ff687f31e01c7ae92b089bc7fe82fd331fb33e",[3767,299453,0,66243,228746,7,929,3528,0,2843,13137],[1383,2453,256],[]],"57":["3a784fe67426475356eb54c3de7469b7fd1f8209c5732657132afd828f50d6b6",[8269,293009,0,111950,179030,22,269,1738,0,2139,9680],[294,1129,250],[]],"58":["efa6eabb9821b9665151864f0e449de3127da62f33bc9d928f6552a6c1dfc809",[6160,299895,0,89482,206651,10,902,2850,0,2835,12419],[1124,2319,255],[]],"59":["29f9bcbcaa0f9698f4cf7e3c9f57db1475edfa31cf40a501d3b9860d8a5e9bea",[4824,293672,0,77295,212688,12,561,3116,0,2806,10574],[375,1721,252],[]],"60":["fc45dd219ac01969af0b1b7ea5a12cb4ba4a847148d330fd329a0ba7720a1c14",[7487,294853,0,112732,179474,19,701,1927,0,2829,13035],[1551,2434,254],[]],"61":["ef2254e1d47853140fd6199faa102c33cf7d05d66ee5b96ec143315c8a2efae0",[6464,297119,0,98858,194897,14,750,2600,0,2814,12773],[1055,2385,252],[]],"62":["26166b211459f8ab5569e27e6240082657ec7a198b12b0c9b1f6eecaead73c65",[5717,298233,0,86715,207751,13,747,3007,0,2806,12280],[1130,2293,251],[]],"63":["84f9808969395730b938268bde62b62c8bb6480542546340cdf12c9b52801d68",[5303,299027,0,84995,210041,13,667,3311,0,2789,12837],[428,2397,249],[]],"64":["9a0a5ecf5340bbfbba93e9f87d697ecd554245c9d310e1cd8e2c57e2da97e99d",[6674,298216,0,98196,196459,21,585,2955,0,2801,13603],[1277,2540,250],[]],"65":["f1d1403592a91220f89798133fd9650d62b9aefb39271ef5f44630dce6294e78",[6441,290227,0,100599,186328,16,670,2614,0,2777,11294],[637,2109,247],[]],"66":["76942ddfee7f2a32cf3e4a4eab33ef16c4a5da1888428641bfa5b935045a17b6",[6077,294101,0,100041,190875,16,660,2509,0,2779,13068],[897,2440,247],[]],"67":["4e2e00167fe74a710d3547490399fb1317bdd804664da9111eb7e143bec87062",[6028,294613,0,96975,194244,14,786,2594,0,2774,13035],[672,2434,246],[]],"68":["4bc2b646928c0eb6cf828e41311379beaa7ab223db1fdf995d2fab24ed4171cb",[5837,290805,0,97697,189651,14,777,2666,0,2775,12237],[945,2285,246],[]],"69":["8d1fd309603d1b8e9c08438f59b1e68dc5d9e29a624e66a6c449a13350a43aef",[5797,298904,0,91726,203560,15,589,3014,0,2769,13266],[1191,2477,245],[]],"70":["00c7d8f46ccf38309e2b980a5d9943f0d067c4a2d500ad6a31d39e0842d6ee2e",[5468,293283,0,85930,203551,17,695,3090,0,2761,9687],[674,1809,244],[]],"71":["18f9a1c6ed2df083063e546e82a9914b477e41377f4cfe8708dbb1e3884daced",[6056,296703,0,104543,188931,12,843,2374,0,2765,13614],[1095,2542,244],[]],"72":["b10aedc9b577abfe059c7c98e82e9b729b5eac80442d8c0bd3030fd531680f88",[6059,297166,0,106061,188186,8,618,2293,0,2752,12484],[972,2331,242],[]],"73":["9b57a6a34860e924203bb97e35132512e0e6fa07f704229d6595dcfd7bbb81ab",[5634,298156,0,96564,198490,14,501,2587,0,2753,11910],[815,1927,242],[]],"74":["2049b8194c55685835e256c4cd3dc2c5aa8eba6564f43c35a542387abebd28eb",[4908,298256,0,87701,206758,10,752,3035,0,2746,10571],[819,1974,241],[]],"75":["8d03058ba372b669346f3b275a561cdb2a34c88f4b259407eefa3a216abb4e0a",[5496,293443,0,95235,195076,12,595,2525,0,2737,12735],[982,2378,239],[]],"76":["ddf00fd8d17479b177f57e19c76f7abdc14676baa88270fe0ed5f148a82a8400",[4216,297035,0,84107,208524,6,874,3524,0,2703,12838],[974,2365,236],[]],"77":["c34f4e7f64a0272fac4dd087e69127af4d749ae81383d13d0e12ccc223e771bf",[4730,293887,0,82015,208256,11,604,3001,0,2699,13635],[970,2546,235],[]],"78":["4f64ddcead370fa1d12f7c82803a843941a3fe227ecc4e43ce0f6a38956c3f62",[3709,293748,0,75988,213496,4,937,3323,0,2692,13314],[862,2486,234],[]],"79":["a22f1a782304e762a7664da66c6815fb4c9c374f3dd7d51a0de9e36e421240ea",[1989,214155,0,65425,145569,2,929,2230,0,2689,11948],[745,2231,233],[]]};
const plan=[],runs=[],sums={first:0,cut:0,slots:0};
function rss(){checkRss();}

uniformVertexBounds();
const support=domain(), bare=support.map(row=>row.slice(1).map(Number));
chk(support.length===4827&&support.every(row=>row[0]===41n),'p41 exact symbolic catalog size');
const fs=require('node:fs'), path=require('node:path');
const fn=process.env.P41_PLAN||path.join(__dirname,'v2-thirtyfive-fixed-p41-plan.json');
const stem=fn.endsWith('.json')?fn.slice(0,-5):fn;
const fragments=[1,2,3,4,5,6];
const parts=()=>fragments.map(i=>fs.readFileSync(stem+'.part'+i,'utf8')).join('');
const envParts=fragments.map(i=>process.env['P41_PLAN_DATA'+i]||'').join('');
const packed=JSON.parse(process.env.P41_PLAN_DATA||envParts||(fs.existsSync(fn)?fs.readFileSync(fn,'utf8'):parts()));
chk(digest(packed)===PLAN_DIGEST,'frozen p41 packed plan');
chk(packed.schema===1&&packed.p===41&&packed.rows.length===4827&&digest(bare)===packed.supportDigest&&digest(packed.rows.map(row=>row.slice(0,2)))===packed.supportDigest,'literal ordered support list');
const groups=cutIntoShards(packed.rows);
chk(digest(groups.map(x=>shardSummary(packed.rows,x)))===digest(packed.summary)&&selector<=groups.length,'literal disjoint bounds');
const [a,b]=groups[selector-1], R=packed.rows.slice(a,b);
const S0=packed.summary[selector-1];
chk(a===S0[0]&&b===S0[1]&&a>=0&&b<=4827&&(b<=497||a>=673)&&b>a&&JSON.stringify([R[0].slice(0,2),R.at(-1).slice(0,2)])===JSON.stringify(S0.slice(2,4)),'predeclared disjoint selected endpoints');
const GUARD={first:S0[5],cut:S0[6],windows:S0[7],slots:S0[8],zBits:S0[9],maxK:S0[11],oneSupportSlots:S0[12],powerBits:S0[9]*bits(BigInt(S0[14]))};
chk(GUARD.windows<=12000&&GUARD.slots<=300000&&b-a<=176,'predeclared shard capacity');
const out=support.slice(a,b).map((V,i)=>{
 const t=finiteRow(V,firstCount(V,plan,R[i]));
 chk(JSON.stringify(t)===JSON.stringify(R[i]),'row-specific arithmetic workload');
 return t;
});
const planDigest=digest(out);
chk(planDigest===packed.summary[selector-1][15]&&plan.length===GUARD.windows,'shard plan equality');
chk(JSON.stringify(Object.values(sums))===JSON.stringify([GUARD.first,GUARD.cut,GUARD.slots])&&runs.filter(x=>x.empty).length===S0[4],'all phase caps exactly covered');
console.log(JSON.stringify({phase:'plan',p:41,selector,a,b,supports:b-a,analyticOnly:S0[4],...sums,windows:plan.length,planDigest}));
rss();
function abs(x){return x<0n?-x:x;}
function stats(){return{windows:0,slots:0,zero:0,sign:0,mod:0,belowFloor:0,exponentBits:0,powerDivisibility:0,terminalEqualityTests:0,maxZBits:0,maxPowerBits:0};}
const receipts=[];
const total=stats(), per=runs.map(x=>({support:x.support,analyticEmpty:x.empty,counts:stats()}));
for(const job of plan){
 const {tier,f0,f1,p,v,dFloor,H,S,D,zBits}=job;
 const row=per[tier.idx].counts;
 function bump(k){total[k]++;row[k]++;}
 function max(k,x){total[k]=Math.max(total[k],x);row[k]=Math.max(row[k],x);}
 rss();bump('windows');chk(total.windows<=GUARD.windows&&row.windows<=tier.windows,'entered second window cap');
 for(let f=f0;f<f1;f++){
  bump('slots');chk(total.slots<=GUARD.slots&&row.slots<=tier.slots&&f<GUARD.maxK&&f<tier.cap2,'entered second slot cap');
  if((total.slots&63)===0)rss();
  const [h,s,u]=loc(p,f), H2=H*h,S2=S*s,D2=D*u,w=v-1n;
  const Z=w*S2-H2,T0=A*D2*w-v*H2;
  const z=abs(Z),bz=z?bits(z):0;
  chk(bz<=zBits&&bz<=GUARD.zBits,'terminal Z bit guard');max('maxZBits',bz);
  if(Z===0n||T0===0n){
   chk(Z!==0n||T0!==0n,'two zero coefficients');
   bump('zero');continue;
  }
  if((Z>0n)!==(T0>0n)){bump('sign');continue;}
  if(z%v!==0n){bump('mod');continue;}
  const B=(v*z)/(w*abs(T0));
  if(B<BigInt(dFloor+1)){bump('belowFloor');continue;}
  const d=B-1n;
  if(d>=BigInt(bz)){bump('exponentBits');continue;}
  chk(d>=1n&&d+1n<=BigInt(ECAP)&&d*BigInt(bits(v))<=BigInt(GUARD.powerBits),'power construction cap');
  maxLastPowerExponent=Math.max(maxLastPowerExponent,Number(d+1n));
  const Y=v**d, by=bits(Y);
  chk(by<=GUARD.powerBits,'computed power bit cap');max('maxPowerBits',by);
  if(z%Y!==0n){bump('powerDivisibility');continue;}
  bump('terminalEqualityTests');chk(total.terminalEqualityTests<=GUARD.slots,'equality-call guard');
  const Hloc=(v*B*Y-(v*Y-1n)/w)/w, Sloc=(v*Y-1n)/w;
  const rayDefect=(v*Y-1n)*Z-w*B*Y*T0;
  const directDefect=H2*Hloc+S2*Sloc-A*D2*B*Y;
  const coordinates=[job.firstPrime,job.firstExponent,p,f,v,d].map(String);
  chk(rayDefect===w*w*directDefect,'terminal formula cross-check '+coordinates.join(','));
  chk(directDefect!==0n,'A245212 witness '+coordinates.join(','));
  receipts.push({coordinates,sign:directDefect>0n?1:-1,directBits:bits(abs(directDefect)),directDigest:digest(String(directDefect)),rayDigest:digest(String(rayDefect))});
 }
}
for(let i=0;i<per.length;i++){
 const x=per[i].counts,r=runs[i];
 chk(x.windows===r.windows&&x.slots===r.slots,'support plan coverage');
 chk(x.slots===x.zero+x.sign+x.mod+x.belowFloor+x.exponentBits+x.powerDivisibility+x.terminalEqualityTests,'exclusive ray accounting');
}
chk(total.windows===GUARD.windows&&total.slots===GUARD.slots,'pilot exact total coverage');
const resultDigest=digest(per.map(x=>[...x.support,Number(x.analyticEmpty),...Object.values(x.counts)]));
chk(resultDigest===resultMap[selector][0]&&JSON.stringify(Object.values(total))===JSON.stringify(resultMap[selector][1]),'literal per-support and aggregate ray counts');
chk(JSON.stringify([maxLocalPowerExponent,maxLastPowerExponent,maxPairProofExponent])===JSON.stringify(resultMap[selector][2]),'literal materialized exponent maxima');
chk(JSON.stringify(receipts)===JSON.stringify(resultMap[selector][3]),'literal exact terminal comparison receipts');
rss();
console.log(JSON.stringify({phase:'excluded',p:41,selector,supports:per.length,analyticEmpty:per.filter(x=>x.analyticEmpty).map(x=>x.support),totals:total,planDigest,resultDigest,receipts,maxLocalPowerExponent,maxLastPowerExponent,maxPairProofExponent,rssKiB:process.resourceUsage().maxRSS}));
