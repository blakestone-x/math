'use strict';
// A35: exact p37 blocks 9–24 only.
const A=36n,T=1n<<A,G=(A-1n)*T+1n,J=T-1n;
const PR=[37], SMAX=4999, ECAP=20000, SYMBOLIC_FLOOR_CAP=1000000000n;
const BLOCK_SIZE=256, SUPPORTS=15903, BLOCKS=Math.ceil(SUPPORTS/BLOCK_SIZE);
const BLOCK_COUNTS=[10,11,8,8,10,11,11,9,9,9,10,10,10,10,10,10];
const blockId=Number(process.argv[2]),selector=Number(process.argv[3]);
if(process.argv.length!==4||!Number.isSafeInteger(blockId)||blockId<9||blockId>24||!Number.isSafeInteger(selector)||selector<1||selector>BLOCK_COUNTS[blockId-9])throw Error('only p37 blocks 9 through 24');
const crypto=require('node:crypto');
const digest=x=>crypto.createHash('sha256').update(JSON.stringify(x)).digest('hex');
const RSS_CAP=150*1024, MAX_WINDOWS=12000, MAX_SLOTS=300000, MAX_SUPPORTS=176;
const start=process.hrtime.bigint();
const SUPPORT_DIGEST='9cf97f7b0a1fff7c7e6f8988fa8774f242b66d062a0c2a4c5be0dfd998340716';
const BLOCK_HASHES=["47d949ade0181ad1210fff97212fe1826682b1f2cf4b9f2482944115e0a0bc5c","3bf5a986916b17a03d988e6cabd3c55d5cc384be4503db3b5e91c59022553ac5","f1f680a65b34ebbc6d7a9b58dcd55fb5580b56f0eda8201a23231f5c7277d5e6","4a21d0340eb54642ff7a58a193ef9b6b991c617e6000da5077e4fdaaf81b077c","be90f83650fd2a9feaac3940155ff978393c7e3f2efc841f20dc08357f6bcb8b","a6fd9587e619bf43184ddfbba63064ac6c04f8cdc7caff467183fc91cb2bdc18","282d0aba92eaf8a8023684fa2d7b199da5801800aa1874b2c489ff882a498a10","d5471e3ee8fd7340de69d20b340e969463865b286fe6810b423507a306a39511","1e24734a17483588a2271f47eae0cb87b0aeffb4db9f542458914adf1f4e3466","fa741f6d8a3cefe03a598ab1aa089d359db2deb67c435b707f5089ff661ea8f7","2ca22c805062f6c6f3281ab3ba56ab543c510ecab6f4e5e178895664863f2f11","93175208e221bf64b8dda43f50cf1126aa575dbc4266c3d31be72902fcbdee07","78442b0076cd10196a4acb4d3d0f1c3ea80458187404921d3c188499fd6974a4","ca959d094a1d690b600996785a927bbbdeda621bd7c7c0a70cff0438f9619100","c382282de9b63ec505f742006bb47a86b20f5c9860466f35856ddc777375ae4b","fc8464e741c6dc4cabadcade9b0d4093020d2810effdb7d7a2cbf18c1db66e50"];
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
 chk(e>=1&&e+1<=ECAP,'loc exponent cap including p*x');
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
 const mins=[[37,1297,1301]], exact=[["12738664023564856797","1338174120553083","8334340263328112343","8335083258310581675"]];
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
 const r1=4998n,W=w*r1*r1,D1=T*W*r1,D2=D1*r1,D3=T*W*W;
 const K1=ceil(160n*D1,w),K2=ceil(80n*D2*K1,w),a=80n;
 chk(G*a*a>J*r1&&v**(a+1n)>16n*D3*K1*K2*(a+1n)**3n,'uniform analytic ceiling 80');
 chk(351n*37n*4999n**2n<10n*w*SYMBOLIC_FLOOR_CAP&&w*20000n/r1-1n>a,'safe symbolic floor or analytic-only');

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
 const g=N-A*D;chk(g>=T,'nominal fixed support gives integer gap >=t');
 const m=N/((v-1n)*g);
 if(m<2n)return 1;
 const r=N%((v-1n)*g);
 chk(r>0n&&m<=SYMBOLIC_FLOOR_CAP&&bits(N)<=ECAP,'axis symbolic floor/pole guard');
 // Large floors remain integers only; no such local power is formed.
 return Number(m<BigInt(bits(N))&&v**m*r<N?m-1n:m);
}
function widths(E,F){return E.map((k,i)=>Math.max(0,k-F[i]));}
function analyticCap(V){
 const p=V[0],w=p-1n,r=V[2],W=prod(V.map(v=>v-1n));
 const D1=T*W*(r-1n),D2=D1*(r-1n),D3=T*W*W;
 const K1=ceil(160n*D1,w),K2=ceil(80n*D2*K1,w),error=8n;
 const cof=2n*error*D3*K1*K2;
 chk(D3*K1*K2>=D1&&D3*K1*K2>=D2*K1,'top constant order');
 for(let a=1n,x=p*p;a<=80n;a++,x*=p)
  if(G*a*a>J*(r-1n)&&x>cof*(a+1n)**3n)return Number(a);
 throw Error('fixed top cap unavailable');
}
function chooseTriple(V,N,g,F,ac){
 let best=ac?[ac,ac,ac]:null,total=ac?widths(best,F).reduce((x,y)=>x+y,0):Infinity;
 for(let i=1;i<=10;i++)for(let j=1;i+j<=11;j++){
  const m=[i,j,12-i-j].map(BigInt);
  const z=V.map((v,k)=>ceil(12n*N,g*(v-1n)*m[k])-1n);
  if(z.some(e=>e<1n||e>=BigInt(ECAP)))continue;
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
  if(E.some(e=>e<1n||e>=BigInt(ECAP)))return;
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
 chk(Math.max(...F)<ECAP||(Math.min(...F)>=143&&widths(E,F).every(w=>w===0)),'large symbolic floor must be analytic-only');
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


const resultMap={"9:1":["cd34f5862442e9f5cb5289b6c463d0f1f81d556c9ad8ba5923eb3c55546aa98f",[3819,288138,0,73966,206409,0,908,6855,0,3323,19082],[534,1767,333],[]],"9:2":["c4da33606cc111aca7640608d56fe5b9e9f452b27b288edfec55cca0a1977013",[3411,294451,0,64790,221225,33,1224,7179,0,3860,9012],[630,1170,335],[]],"9:3":["528509652ae7b31f84efa7a054f4c9cfd93994391a88b53fcf5745442abfd82c",[2792,292849,0,49569,233358,29,1738,8155,0,4690,13161],[768,1388,336],[]],"9:4":["d2ab12e9e881c169535709b6dc7f901fc95e355ef51411c9fa700f30b89e3405",[2105,286030,0,24734,250472,4,2051,8769,0,5155,40000],[837,3703,338],[]],"9:5":["9de63b3315c46ed710215df7d8473e3c014fb09e0cd42deac2f0d393762e0990",[1841,293585,0,10478,268588,8,3556,10955,0,5803,10800],[950,2074,343],[]],"9:6":["646372d37422a8db4e238ae727796de37d65925cc12208f4e1598c320bddec9c",[1760,294573,0,11668,269450,0,5638,7817,0,4581,14207],[1124,2728,345],[]],"9:7":["502df42d51c8757438b5ea3aaee2baabb12681336a53f282b72467fe29c5a931",[1730,298091,0,21030,264233,0,8001,4827,0,4595,19078],[1568,3663,346],[]],"9:8":["257bc3ab97428f9bc54decd5eddf887a59ac78f717322d5d6289eb9f40892355",[1617,299156,0,79697,209393,0,9371,695,0,4621,21615],[3872,4150,348],[]],"9:9":["94bae62ce46de40fb61d0651a427a322289ea90f6a4dc37a9d5e3f925f7c91f9",[7673,296118,0,148491,144576,94,1028,1929,0,4623,12545],[7607,1161,348],[]],"9:10":["737023fe9a2dc917b55dc2208016f8e14122149a72f2ab216a56224eaff350e5",[1836,77035,0,35166,41338,13,89,429,0,2629,8458],[222,783,185],[]],"10:1":["af4df3048cf07e60ec6dddf752b8b3bbd77ce89d9345f90ef15fbfaefe4ea78f",[5847,294623,0,135172,156614,38,564,2235,0,3399,6987],[287,647,236],[]],"10:2":["8a638665dd507352bdba905c0925b8ba640ef0c69fe8586f27a8d03dedde4fe5",[4773,296757,0,139125,153630,34,719,3249,0,4201,16439],[349,1521,283],[]],"10:3":["43792d8a8246499594534d35ffa969358fb4dfb618964ca2894e7957fb74310f",[5318,298320,0,82639,208866,33,1369,5413,0,2813,16179],[438,1497,331],[]],"10:4":["9983facc2b683ed8d00b5b8349216c034f2045a2c083bc45f0a1fcaf17e87adf",[3792,297105,0,75053,214837,7,1886,5322,0,3370,15790],[541,1461,333],[]],"10:5":["c67a7c9dd21bd1d4aee9dc21f57246f36d1bd20ede6b6384b7e6a00783b94601",[3311,289494,0,61524,218538,19,2461,6952,0,3991,9690],[652,1194,335],[]],"10:6":["759031a0d691fb8114ee082cf9dd5b795851a18866870ab19a7cc96a63430860",[2724,299317,0,47445,241075,12,2859,7926,0,4853,37614],[795,3479,336],[]],"10:7":["e25f2fb7f10c2302244f8a4a4c019bc17104524c4f6a25d8b1f30c08d2c128e6",[2029,289080,0,20306,258481,2,2407,7884,0,5514,11421],[899,1732,337],[]],"10:8":["7c69895b5c50fafe53747b9eb6a5b6d4c8eeac431720a844c8821691413a3306",[1804,292464,0,9834,270413,1,2949,9267,0,5802,10847],[950,2083,343],[]],"10:9":["f29996958c39c2ca6c47384ebf0d1012986500ca5125792eaa1de0a2ec43c9c4",[1734,291618,0,13180,265976,0,5500,6962,0,4572,14186],[1159,2724,344],[]],"10:10":["14c5f1c5ae3f40dee20c43a85c073110bdf2c10320a7c68f1177ff175ea7a2bd",[1656,290414,0,26389,253036,0,7667,3322,0,4597,20661],[1710,3967,346],[]],"10:11":["82d3b4a9aea97695931918320b09d285a34f58de44492ebcca1b697a5fc78211",[1339,248679,0,101090,142538,0,4810,241,0,4624,21380],[8289,4105,348],[]],"11:1":["4decde3c1e6a1a85afe435e0496e0afe76f96e274d0d4892024147b55381a77e",[8350,296322,0,133629,160431,80,410,1772,0,2576,5239],[215,485,179],[]],"11:2":["a41d5ee3823aedcc65bfd63390d5320e7ab3f62f58750674e761961c33380a00",[6057,298976,0,137291,159880,42,350,1413,0,3362,14146],[284,1308,233],[]],"11:3":["93d248bf50ef028be61150fa3e42383c419f3054fbb085387b3fbf28187a72ff",[4709,286913,0,133333,151639,31,481,1429,0,4075,16891],[346,1472,281],[]],"11:4":["d6b18cbd63014f055293f778d9ea63503e48c63a0a929a0f9f9441b95c3dca37",[5243,294945,0,87013,200981,11,892,6048,0,4144,13420],[428,1241,330],[]],"11:5":["73c90e89cc05d516d79bc3b3d23bfa9c9f6fc4a701c80d81360139d8b6878d6b",[3801,291502,0,73778,211201,1,1075,5447,0,3371,29027],[541,2683,333],[]],"11:6":["63e724727a1b25f187d348455e3c5f1a90db06963b2ed786f764262a87fc09fa",[3281,287965,0,61589,219249,41,1535,5551,0,3981,20132],[652,1825,334],[]],"11:7":["ff14dd79bc81b1d6d72c9ce3cf50ce6c2e52e5cca530649448574a390c9922a5",[2744,297803,0,48443,240502,6,2149,6703,0,4801,20152],[787,1863,336],[]],"11:8":["b7f84d663711579b809951ec2172b3c60919f0273e1ab11fd65929d2cfc87824",[1926,269990,0,20516,240656,9,2554,6255,0,5403,9806],[881,1712,337],[]],"12:1":["3d732c86b00b81b8bd57364c8b0473df5542ba48118dbb4e583b129308755beb",[1808,291537,0,9460,270031,0,3472,8574,0,5738,11341],[938,2178,338],[]],"12:2":["896e032199801562b1488a53290a19a5b5689ad7e36afc78a38697bfde4df35d",[1730,290337,0,12873,266250,0,4121,7093,0,4574,13738],[1172,2638,344],[]],"12:3":["1e213ee77e540b9e76915ce44ef7ab787583df4c13334c4b404bb84447886816",[1651,289691,0,26914,253748,0,6106,2923,0,4588,22146],[1783,4252,345],[]],"12:4":["41044714f152f28e0694047d28e9683f0e49614f99dfc631f79fb5fa094babd6",[2897,299716,0,116011,177671,15,5502,517,0,4615,22787],[7890,4375,347],[]],"12:5":["22571ff692262e0400b4c8da4adb99f2f97d5e9c15ef361ede3b32864c43a20a",[7802,298159,0,135592,161377,26,240,924,0,2722,11699],[232,1081,190],[]],"12:6":["e7380f8b6dbaa1d81c341d706e8bd784e767f5eb6eae897507d1be2f0860a4d3",[5719,298949,0,138193,159588,16,249,903,0,3497,13324],[298,1231,244],[]],"12:7":["cf036d4d94089725a54aaf2ee205767d7104beb01d60ae38ee068891a3712edb",[4896,293606,0,129018,162965,10,363,1250,0,4094,21968],[349,2029,327],[]],"12:8":["70de082f02782897844646d637b8b16862c22c92ec8880e03bd26ca14f59f1dd",[4168,241321,0,66200,172086,5,370,2660,0,2829,16996],[441,1570,330],[]],"13:1":["7430ee328649ff2b29f1311f5aa60005e78d0ea583140a37a2826e1320c46333",[3776,300000,0,74990,220486,12,576,3936,0,3429,12513],[551,1068,332],[]],"13:2":["feda3304d900fbc0d786cfc438a8e9bdbe1d72845c54fa1f3749db3284b3e0b7",[3282,297622,0,60986,231046,5,801,4784,0,4101,6911],[671,1236,334],[]],"13:3":["be7028bcac7ae1865db9be0b4bdb4466f0678a7e3b86c15db0305e3eb2d3b232",[2510,288040,0,42371,238941,13,1012,5703,0,5001,11298],[819,1372,335],[]],"13:4":["3ff6a6440b2244898309898790ce0d37d9a39a1395ea300752684f2eeb31be59",[1984,290323,0,18050,263176,6,1216,7875,0,5726,16129],[936,1735,337],[]],"13:5":["035fa43ccb10447f90e8c08ba6a6135838120d9d3f62d00f510ec26b12fac803",[1774,289681,0,9250,270031,0,2203,8197,0,4496,11315],[921,2173,338],[]],"13:6":["57d76364d4f00a39f233e0fe5dbd100ab54330fc8bb0f76a87082552db67aefd",[1695,286993,0,16007,259139,0,4955,6892,0,4577,15009],[1314,2882,344],[]],"13:7":["9a27d3376bea6ff5487b9b61c6825d22e65a99db8fbc8bd84efded39e43dd58d",[1611,289918,0,40141,240385,0,7465,1927,0,4591,20427],[2222,3922,345],[]],"13:8":["90aff6f0e974deb43ee5057b7f34c725f8139cc1165ce26022972e3cd28b0aa9",[5162,297391,0,137452,154686,47,4391,815,0,4616,22776],[7656,4373,347],[]],"13:9":["b09d63d269afc0d8191643074b874309aa940f934d78c0de90ca060b64de30d2",[6905,298805,0,136151,160342,42,302,1968,0,3082,16984],[262,1568,215],[]],"13:10":["85696ecbf7eda75df74f5c50742819dbb9275f4e496f033c9dc5db53638114bc",[1127,58942,0,26823,31629,9,92,389,0,3271,11999],[278,1108,228],[]],"14:1":["0688bfc6bd3d7cbb4cfbd3840305b9d634c54ee9d4dcbd7a344303c85d0def28",[4928,289301,0,134877,151995,26,430,1973,0,3977,12356],[331,1141,269],[]],"14:2":["036d4d46b03bef77eee669b328231f4c9aa10d2238713e046e4b9e4e0ce3721d",[5241,292085,0,96143,189839,32,914,5157,0,4092,25915],[409,2392,329],[]],"14:3":["cb94f1b4244ef176679d17b856f137fb901ebb2842aadc6d524b5373d9e150f2",[3976,294696,0,76119,210630,32,1185,6730,0,3257,7230],[520,973,332],[]],"14:4":["0ebbc55457057ed1f3a610c5aad9749ff5ebab82f7423b32bbeff637d71591c4",[3348,298012,0,64809,222882,20,1680,8621,0,4034,10395],[660,1175,334],[]],"14:5":["6efa981f6b08f28857b58cac8052f3b63a23b4f4240e7c270953929ebd20df5b",[2736,298739,0,48422,238397,14,2166,9740,0,4792,15857],[785,1464,335],[]],"14:6":["03b064f17ae0addc2d13d38c7e963bda1a317ef1d86ca074ee2371e8f80862c9",[2045,288492,0,21526,252744,12,3345,10865,0,5459,18014],[891,1688,336],[]],"14:7":["9c69a6a9fcf8025a613b6f72ea2830c542e7172dcc35bba49f16fea30c0d97eb",[1792,290469,0,9574,265904,0,4728,10263,0,5783,11336],[947,2177,338],[]],"14:8":["c0fa0f8f648fff210cfcc07a004442aada1695f3cc2d0f19e3dbfccf700a1838",[1712,286090,0,14530,256334,0,7229,7997,0,4566,15254],[1221,2929,343],[]],"14:9":["eaa3fb249a5bdc6b48b360cc569efdf72a9b536c60a11d0c8846bc72a393b7fc",[1670,297722,0,35124,248896,0,9313,4389,0,4592,23063],[2229,4428,345],[]],"14:10":["5185de6e78e7724fa9e18554d33bef27081b8bbe5842af09c16bba5588a76f05",[4500,298481,0,140011,152432,59,5282,697,0,4607,22818],[7669,4381,346],[]],"14:11":["20b1e33ab12ad28b1b850d284b465fba4b8479915f4aae164f9f00a6f56db052",[333,11902,0,5400,6385,4,20,93,0,2130,7043],[178,650,150],[]],"15:1":["d5166fda1622baef86e269548bf8426d6d16b7354bd4fc4a8f015cc7d83120a5",[6873,296026,0,134850,158695,62,522,1897,0,3045,17102],[258,1577,213],[]],"15:2":["5ffea860aea7c4eb8699fd92106645e51942236340e640185d50b3ec3eea545e",[5148,292984,0,136311,153338,14,629,2692,0,3772,25365],[319,2223,261],[]],"15:3":["e2538606f2536c26816ed8523a21fccbad3dabd52dbe5ad382a624cc16ab305b",[5200,291692,0,105149,181861,0,1143,3539,0,4059,17481],[387,1612,328],[]],"15:4":["3c15ec2129ef2a8f9acfcb3b017aa28bc0f7ea6a13c8c1852d96fa35b196e5e5",[4184,292912,0,76949,210526,11,1556,3870,0,3185,14476],[506,1335,331],[]],"15:5":["d7a8bdb167dbae4337dc9541744e5920a10f654214e2aa7436af23854290d466",[3278,291084,0,65194,219933,8,1955,3994,0,3977,20277],[650,1732,333],[]],"15:6":["47be0b5a8bb03a4ffdf2fb94b864d038269018a64d5ea571dc71b4ece3ceb575",[2746,297426,0,48692,241330,8,2017,5379,0,4751,19749],[777,1821,334],[]],"15:7":["8d7492b61520cfbce1a0f7a3bac47b0361c65a4e2a2405196b8b635f5de654e9",[2064,287686,0,22911,256566,5,1370,6834,0,5410,8898],[882,1709,335],[]],"15:8":["f8514a8fae38058efa07484a19e3fe29e37ed6a57df60f12d431dea340f27d9e",[1805,290722,0,9884,270803,1,1683,8351,0,5760,11060],[943,2124,337],[]],"15:9":["dee80939c60c47065d866674c7dc002f75c5603a3aaffb1df438e49a20070522",[1801,299526,0,15713,273250,0,3828,6735,0,4569,15228],[1276,2924,343],[]],"15:10":["f480d0826d150fa1ecdb4c5ad81bca21408b214e3b2d6d1158404770ae95e483",[1627,292410,0,38879,242708,0,8303,2520,0,4584,22537],[2316,4327,344],[]],"15:11":["624279acbf27863b7439b79ea551150b964ea3ec3ac6e8a97570a875832ec7cf",[602,114888,0,48916,63110,0,2850,12,0,4597,22594],[4138,4338,345],[]],"16:1":["907b1533a7e31fad4c8a7566c929b1fbcb2566b542d944cdcc36a580120d7c36",[7359,297773,0,150896,144689,74,482,1632,0,4598,13526],[7473,1240,345],[]],"16:2":["075bb4dfa71e3f5c1de8920280446c5076520cb973afee922c46c57862ffbc89",[5832,293366,0,135328,155906,45,456,1631,0,3494,18283],[298,1608,244],[]],"16:3":["7897770b771ccefd62c89c33733e17fe7bd400c113975b4704115a8c6e9b082a",[4801,294727,0,135315,155947,7,618,2840,0,4117,14371],[351,1324,326],[]],"16:4":["e31a17c162cde4445f7f0ed565d1bdf1cdf5f707496b2d09394f5a21f3d19a91",[5147,295991,0,81339,208751,1,1384,4516,0,2894,17917],[452,1554,329],[]],"16:5":["18a3a27b954642e1d3a6ee05bcf3003c735622b27a90781a00c28bcc48d36f04",[3480,291001,0,70303,215328,8,1657,3705,0,3598,9461],[581,1091,331],[]],"16:6":["464259feeb8440dc7bd4fcf4087bb908a88ddc64eb017c35161b10491fb0470a",[3061,294272,0,56758,231165,7,2056,4286,0,4379,15837],[716,1459,333],[]],"16:7":["61262e511bdb7ef8fd53c0ec50681ba69d487c852ca237157a5ada2872f97e9f",[2200,282044,0,31808,242405,7,1913,5911,0,5364,31424],[880,2894,334],[]],"16:8":["c035e62fe09a5d0a705146d808b7a05760a241062440fbbaa638ce02440111ef",[1871,291790,0,11646,270377,0,1863,7904,0,5727,9888],[937,1899,336],[]],"16:9":["1b1202620811fcd788cb3abdb865f31d66d3d886383a26d642a91d23c2c1d436",[664,108277,0,3685,100327,0,1015,3250,0,4480,11117],[898,2135,336],[]],"17:1":["aac12067f5d979943abb7d9bd271b6665589dd8d676d88c739dc15d5cacf227d",[1787,297797,0,16574,272093,0,3009,6121,0,4505,16593],[1329,3186,338],[]],"17:2":["97a240fc82484a7e0d333eceb956a6a3bf45977928892c490a6d5aefc4373aaf",[1596,287017,0,40887,235369,0,8422,2339,0,4586,22063],[2295,4236,344],[]],"17:3":["d0e90ac764e05308a41de0b2440383360b0aa8355e6d3881f147a24271cccbf2",[5572,294993,0,143830,147122,12,3328,701,0,4600,6238],[7602,575,345],[]],"17:4":["d33d0716c89d31863e8676b791f777ffebc1e254190eb375e5c28ebe9c7d2c31",[6360,292851,0,133733,157622,15,199,1282,0,3281,15507],[278,1428,228],[]],"17:5":["c20cc026554a588238de3d11b1f785f295deab246b69251d9948d77c440a8ca3",[4846,289169,0,134751,152687,13,283,1435,0,3983,17550],[336,1616,273],[]],"17:6":["673aaff192ae5adf031c19f622f920be8142946ef0240c7d8f1fcd6734ea4bd8",[5248,298193,0,97763,195454,24,721,4231,0,4116,17572],[418,1618,328],[]],"17:7":["5f2e626599354038d60917cb7ebc67ae28b96927bc5588948fa78e48e8cabad6",[3803,292044,0,74222,211607,18,768,5429,0,3400,19919],[545,1834,331],[]],"17:8":["11b4584d7e09bb581cf5782176b9a446fcb89a8d3535e5c7e0a3d1669bbe0985",[3239,295255,0,61489,224761,42,1115,7848,0,4150,24961],[678,2298,332],[]],"17:9":["2b53ba66dd1efb14b50ad44fcd6697b1b3c59aae8fc7f98ba3e13bb90c8a6e35",[155,16383,0,2835,13015,0,35,498,0,4279,6445],[701,1238,333],[]],"18:1":["08af28823776a069fd591bd3c02463feddd1b08e36cae6daaa21b5d0327f3247",[2396,295889,0,37047,243858,34,2006,12944,0,5234,42226],[857,3593,334],[]],"18:2":["e9e328519dc6dd3e7a9b18d6077ee6c07ab713198d93a91a43f86f8a6ed46738",[1903,291658,0,13142,261431,0,3075,14010,0,5653,12540],[925,1790,335],[]],"18:3":["bcf9bc5216f8645870f3d165ed9d16c82767c35535d8a4e7ba8569765b3d407e",[1758,287161,0,11418,258724,0,6073,10946,0,4494,12800],[1085,2458,337],[]],"18:4":["4752f6585969745ff0a2b75f32e9c59d3c0d8807a75e528196452af6eb677718",[1684,288462,0,23168,248143,0,12244,4907,0,4563,19781],[1587,3798,342],[]],"18:5":["867ae299aa3357076161194029b3cc17341e11c6d3af74d83858d0d27ef39191",[2289,299856,0,111402,177348,0,10581,525,0,4590,21234],[6415,4077,344],[]],"18:6":["3b6a38d74a1d9189519caee485393910cd782d6ecc151cf93349d18369f23629",[7629,299602,0,135871,162310,12,233,1176,0,2837,21479],[234,1977,196],[]],"18:7":["d6ebbf0c7b3cf8f94f5daf02018fc1159a943b6163befafe1baaa5995e7deac0",[5407,292460,0,135069,156069,22,207,1093,0,3646,21957],[309,2021,253],[]],"18:8":["3727c83a235ecd37110d722915642958e89c630934d8f1a9e718cab0368148dc",[5063,297352,0,122557,171965,14,488,2328,0,4080,20011],[363,1741,326],[]],"18:9":["7ef36c3a20932b34cee96c2fc7de7900e194fb51cd9253eae2959c2e2c5c232a",[3653,225248,0,61021,160577,24,579,3047,0,2936,8263],[459,835,329],[]],"19:1":["282d09ba8aecb10cb5532ff1f08a8912b649a6f0c5bd42c6d38f47243f1d1e5a",[3487,295916,0,70584,220057,31,847,4397,0,3692,17044],[599,1569,331],[]],"19:2":["3c5b9a5fb6e1c004fe4cd9b576972bdf381735e46fb4b9b563aff4f833ecd144",[3030,299837,0,55448,236781,19,1193,6396,0,4579,35207],[750,3240,333],[]],"19:3":["75327571522ae74d47a7b5ed781c0aefb97a2524339ab1372c6aaf57555fa512",[2126,285302,0,26748,245604,6,1825,11119,0,5276,8388],[865,1611,334],[]],"19:4":["23d559f8c46ef16d3ff8e99869b8dcd3b9316b5760f938bf8d49997cc4e29be2",[1835,291340,0,10190,264861,0,3019,13270,0,5690,10883],[930,2090,335],[]],"19:5":["9dc0b8632060314a0b0b7690ef6403c277dc915703a18c7b87f3046531f70e16",[1720,283696,0,13686,254738,0,5084,10188,0,4495,14269],[1225,2740,337],[]],"19:6":["1c9c178fc0a84d84018579610e1edb94a65f031e3110a3e59526879ee0c0a051",[1674,294503,0,33846,244197,0,12264,4196,0,4576,21500],[2191,4128,343],[]],"19:7":["66f576187eeb4c591145d8e7048e0c448a9fbee5b41d6517fa642812cdf46617",[4601,299389,0,138477,153381,36,6154,1341,0,4591,22162],[7864,4255,344],[]],"19:8":["d3561aa312898f3698ae4f61e5bd32f824ffe8bc0e36e6905e2780e08087bc22",[6679,297610,0,136616,157185,9,811,2989,0,3159,14975],[270,1344,221],[]],"19:9":["81c04c6261205217847f6402308bf0c954375e8ba1a9b43e054dbfaee22a07b1",[4939,290147,0,135370,152138,20,973,1646,0,3840,16688],[326,1536,267],[]],"19:10":["3d5eccca0941759733e9ba1488989aea52fa4d65a31087eefa2575acf8cece27",[1899,118217,0,52073,64769,1,472,902,0,4097,12883],[348,1186,325],[]],"20:1":["a8e0957e8c11b3cf16cb064e930851eecb875c24c4524ea771969cb33bce5246",[5143,297646,0,81705,209736,16,2135,4054,0,2895,20101],[452,1850,329],[]],"20:2":["04f7fdab14377f8affd5a70bdb5bdc4d4ed11b2322480c4034c5b24c19b28030",[3485,294603,0,70362,218370,29,1016,4826,0,3692,19058],[599,1754,331],[]],"20:3":["8170e85f000c667075e0fa98d0e65a2cc97d2a83705eb6cabd474c84822f5e57",[3034,299425,0,55639,237091,15,863,5817,0,4611,12144],[754,1335,333],[]],"20:4":["bf95b0268747d5b4f2d1c29772571ff972fe8c24f110ab5f53cfdd43e594b6d2",[2129,285295,0,27022,247598,5,1528,9142,0,5339,26646],[875,2452,334],[]],"20:5":["31ea56197997933c68b8af8dc4a8d89043b1ea1a7fdf1a504b0e8fe2593a2a76",[1836,291522,0,10336,267246,0,2407,11533,0,5689,10435],[930,2004,335],[]],"20:6":["10b52ee0bcccfd5c105098a47eb111f75f2a3008f22f3271b6813a77ddd11658",[1719,283566,0,13395,256162,0,4989,9020,0,4496,14863],[1205,2854,337],[]],"20:7":["98eabc9d0dd186252d5d801fd00e0469d25a6dc092d5983f99d93e4c5767a76a",[1672,294225,0,33498,246289,0,10750,3688,0,4577,21641],[2160,4155,343],[]],"20:8":["fc2fa6291158defc7443dd3dc3427a5a553392a7881bcf25ecd9ccda57249639",[4628,299370,0,139943,153220,9,5730,468,0,4591,22719],[7357,4362,344],[]],"20:9":["ef51b46a4ca7498a3e7e6a2025dad24ef2aaa82861ff88829923bd4e3be993bf",[6591,295489,0,135165,158781,9,210,1324,0,3218,5261],[271,501,222],[]],"20:10":["0ea198a2e565e601013560bf6c3e60533fcdd26985fe124d6d9912757cf360f7",[1161,63039,0,29207,33480,5,48,299,0,3387,4676],[285,494,236],[]],"21:1":["3eeb44a0bc4d00d871b084ce91aefe3542ea2d74be5e6d9b45a6945790638c25",[4793,295232,0,137790,155464,11,321,1646,0,4067,16595],[346,1527,282],[]],"21:2":["cd9795d1c4a250b07aba67afdc397ed0737158d08455c423d613ab000c7e9207",[5343,296145,0,81687,209285,25,830,4318,0,2848,23983],[440,2088,328],[]],"21:3":["7b78e89d77a670b83f71868749639c90c0206f344e00ae21c75511c6ac88b70a",[3616,299300,0,73021,220374,29,903,4973,0,3583,16334],[580,1503,331],[]],"21:4":["453f365e5bb2e5b6aa47e5b595ecfcbddf9249c64c47d75946276aa7c871b2f2",[3073,295806,0,57223,229147,40,1193,8203,0,4505,15436],[738,1321,333],[]],"21:5":["0f7f63e640f791c508113422d6d658855f6fb559cb54ec3632cedfbf8209f9c5",[2148,284225,0,28220,241570,7,2132,12296,0,5339,15725],[875,1604,334],[]],"21:6":["2dbaf14b68c007cd44df77263bc1e224a6a438fe62671390ec60bd613ec210d4",[1852,291713,0,11017,264383,0,3115,13198,0,5741,9794],[940,1881,335],[]],"21:7":["1ce647ba31b771fd12e13e0bcffde9d392ea2577c58f9a86dde7055f19023f9e",[1730,284523,0,12885,255437,0,6168,10033,0,4485,13868],[1158,2663,336],[]],"21:8":["13d105c74547878e3d911866055a9bae53e1407923b8f11f3beafc755ccc3541",[1689,296078,0,31944,247837,0,12188,4109,0,4566,21604],[1897,4148,342],[]],"21:9":["1f0dea5a1934471a2d552b2e52a840d529ee6854decbcb2bb75167044fe9afb4",[4357,298091,0,136165,155471,9,6023,423,0,4592,20151],[6485,3869,344],[]],"21:10":["7db7ecc042a06b9ce61bab7c43e9a4055edcd7cf4f7803bcb0700a0ecad15a1b",[3562,147153,0,66918,79484,4,145,602,0,2719,8277],[226,762,188],[]],"22:1":["ff115fb7439fe2876cd6582a29e99244f072ee3a90c9780f36f5000d44cb4e0b",[5664,293738,0,135617,157169,16,181,755,0,3592,17326],[303,1543,250],[]],"22:2":["b6459300418f9e1f8dd6fa4ed71b4e1e2e288352872aa4bd25d8c3d5e38c76bc",[5210,299768,0,124019,173674,5,387,1683,0,4050,17478],[352,1608,326],[]],"22:3":["eb1c20621d2334a9849804482bfd7872c0ab1b2d7d34c599073ebd7d8acb5b7f",[4756,297883,0,80743,213139,8,618,3375,0,3041,6243],[480,831,329],[]],"22:4":["dd5a376fb92731564d50499b46998174e3699665f1f26a6d5ac7b981e017d921",[3374,296904,0,67990,223850,12,607,4445,0,3844,19718],[626,1814,331],[]],"22:5":["ac845d29249d2aaf5baa31452687527edea072ae799f5fb775320c0d99ac3d3d",[2794,293194,0,50407,236258,16,745,5768,0,4784,11224],[783,1338,333],[]],"22:6":["21ca031eb0f7970f27c6356d32d2f195c9a814cde7ba6798954b27c6b89f4be6",[2037,288804,0,21212,258978,11,1224,7379,0,5485,20208],[896,1859,334],[]],"22:7":["538a46fe73b4edc6144ec8eb79145dc556fb12e3aa300c52a4fb30ff776e2cc8",[1800,290332,0,9494,270136,0,2236,8466,0,5757,10977],[943,2108,335],[]],"22:8":["3f91d4b36cf8f755db44a5041b855225234451ff3a312d493145456c8e06ee0a",[1776,296682,0,17107,269398,0,4791,5386,0,4498,16931],[1380,3251,337],[]],"22:9":["3173f9dc4076a21c075e4955835f1010f3d2ab535e580f32f15d23659c82073a",[1638,298977,0,57965,230693,0,9253,1066,0,4579,22912],[2877,4399,343],[]],"22:10":["eb60a2c79f893fc31df0beb143b8ab973ff0defacbf5d84d8bb257504941db7b",[3844,193970,0,104281,86973,41,1467,1208,0,4592,6119],[7475,555,344],[]],"23:1":["8c97eb9db5ffca89591738dfd88d8b88ced291ed58e1c2a560304b6f13ee1b02",[6487,292122,0,133590,155043,85,522,2882,0,3196,19319],[270,1776,224],[]],"23:2":["d7e21d124e655b8473a711dbaf42970f40db33c548b7b77c7e337527d1b48498",[5020,299490,0,139300,157258,63,615,2254,0,3921,20472],[335,1882,272],[]],"23:3":["e2571435f74b658951c0db978bbe5cb935457f5d15aa8bf1d296dcaa42900cf8",[5215,292732,0,93869,189510,29,1387,7937,0,4081,15977],[411,1469,327],[]],"23:4":["fb02b0c922d17573f9090b27194effc3cf8e4ba1626b56176dea2b39c099b795",[3800,295113,0,74820,208077,20,1920,10276,0,3469,10362],[557,1026,330],[]],"23:5":["38cccadad430095118c79bce8981ac1e60306ea465ea931f9d271035426cca7c",[3031,287120,0,57723,216941,7,2640,9809,0,4256,18851],[696,1733,332],[]],"23:6":["3c348973b35fc14afac9b3ddf2d0a6b77f6df92fb60491ff9e4a54ff931cfcee",[2367,296632,0,34893,249506,5,4075,8153,0,5335,8508],[874,1634,334],[]],"23:7":["ae7961b2217933ff4812817cdfae12e5afa7c5aeca234abefd57e4c72162a9b4",[1857,291737,0,10906,267134,1,5942,7754,0,5636,10034],[921,1927,335],[]],"23:8":["ed4dd4830e496b27273f88fdc3a3ca003e0d1f5c20273a3535fee93c241f55d5",[1743,285415,0,12200,260323,0,7095,5797,0,4486,12482],[1107,2397,336],[]],"23:9":["874ab325b95febfa3c20eba939b0e8f03d4d78a3f997d5dee9ba258651c1ddc7",[1695,295600,0,31833,254729,0,6252,2786,0,4512,21177],[2043,4066,338],[]],"23:10":["d6f6479d5bcfc2ca223a701375fe17341ffc28afd63f62b255fba5e9270c0d72",[2276,229567,0,98977,126132,11,4091,356,0,4593,22214],[6717,4265,344],[]],"24:1":["2ded77e8f7abc9b2790c54b324918eefe2620dd2f05d95ccb8572c536cc5690a",[7119,297845,0,135558,159833,50,349,2055,0,2995,5483],[250,531,206],[]],"24:2":["7b0469541395cff4ff06a869d75532d897fff3c374bcdc6fb6234d35cd2f30c8",[5162,294173,0,136848,155098,42,426,1759,0,3850,9329],[326,838,267],[]],"24:3":["6ecd9b4755f786297a32d2c4c5b9ccae466aa90e1fb10ec4b37b93afed1ac9f3",[5222,296564,0,105840,184763,24,911,5026,0,4078,37716],[390,3308,326],[]],"24:4":["5ac6cbeb14b8f3932e91c3a0ffd7df620ca1bf12b085604381d061bbad6616dc",[4023,287461,0,75117,204980,18,1310,6036,0,3308,8847],[529,1001,329],[]],"24:5":["ac33737a9eed94c78275947abdede913b068ea41dfee12fec47d430a6f1af24b",[3145,293734,0,62061,220247,7,1833,9586,0,4194,8638],[686,1192,331],[]],"24:6":["45d2f7920d8ca2881fdbd2988e3ec858cc3cf917dd8a1536b3fb7b1309af5bbb",[2440,292235,0,39042,241134,5,2496,9558,0,5309,8429],[869,1619,333],[]],"24:7":["8e4fb62b72ed424e718700f08e64c18d82b7294266608cb326bd30eaf992fa0a",[1871,291745,0,11412,266656,1,4023,9653,0,5640,9872],[922,1896,334],[]],"24:8":["881fe3090e31f69b8c07f2e5c533bcc6292a48ab87b0c22146733d034616e2f8",[1752,286183,0,11889,261594,0,5230,7470,0,4477,13311],[1101,2556,335],[]],"24:9":["00966273de8910bf4468a7150c0c0a899e52a47fa05d6cb50afe774121e9dddc",[1725,298940,0,29417,257676,0,8853,2994,0,4503,19463],[1950,3737,337],[]],"24:10":["690fa22bd457d8c7e7ae54feedbf456fa980d0690a9bf6506f7867eb62a897af",[996,191338,0,80872,106312,0,4115,39,0,4584,20208],[7180,3880,343],[]]};
const expect=resultMap[blockId+':'+selector];
const plan=[],runs=[],sums={first:0,cut:0,slots:0};
function rss(){checkRss();}
uniformVertexBounds();
const support=domain(),bare=support.map(V=>V.slice(1).map(Number));
chk(support.length===SUPPORTS&&digest(bare)===SUPPORT_DIGEST&&support.every(V=>V[0]===37n),'p37 exact symbolic support catalog');
const fs=require('node:fs'),path=require('node:path');
const fn=process.env.P37_BLOCK_FILE||path.join(__dirname,'v2-thirtyfive-fixed-p37-block'+blockId+'.json');
const packed=JSON.parse(process.env.P37_BLOCK_DATA||fs.readFileSync(fn,'utf8'));
chk(crypto.createHash('sha256').update(JSON.stringify(packed)+'\n').digest('hex')===BLOCK_HASHES[blockId-9],'pinned block line hash');
const offset=(blockId-1)*BLOCK_SIZE;
chk(packed.schema===1&&packed.p===37&&packed.block===blockId&&packed.a===offset&&packed.b===offset+BLOCK_SIZE&&packed.supportDigest===SUPPORT_DIGEST&&packed.rows.length===BLOCK_SIZE,'exact block header');
chk(digest(packed.rows.map(r=>r.slice(0,2)))===digest(bare.slice(offset,offset+BLOCK_SIZE)),'exact block support order');
const sh=cutIntoShards(packed.rows).map(x=>{
 const z=shardSummary(packed.rows,x);
 z[0]+=offset;z[1]+=offset;return z;
});
chk(sh.length===BLOCK_COUNTS[blockId-9]&&digest(sh)===digest(packed.shards),'all pinned block shard delimiters');
const k=sh[selector-1],[a,b]=k;
chk(a>=offset&&b>a&&b<=offset+BLOCK_SIZE&&b-a<=MAX_SUPPORTS&&k[7]<=MAX_WINDOWS&&k[8]<=MAX_SLOTS,'predeclared selector limits');
const GUARD={first:k[5],cut:k[6],windows:k[7],slots:k[8],zBits:k[9],maxK:k[11],oneSupportSlots:k[12],powerBits:k[9]*bits(BigInt(k[14]))};
const R=packed.rows.slice(a-offset,b-offset);
const out=support.slice(a,b).map((V,i)=>{
 const t=finiteRow(V,firstCount(V,plan,R[i]));
 chk(JSON.stringify(t)===JSON.stringify(R[i]),'row-specific arithmetic workload');
 return t;
});
const planDigest=digest(out);
chk(planDigest===k[15]&&plan.length===GUARD.windows&&runs.length===b-a&&runs.filter(x=>x.empty).length===k[4],'pilot exact budget established');
chk(JSON.stringify(Object.values(sums))===JSON.stringify([GUARD.first,GUARD.cut,GUARD.slots]),'all phase caps exactly covered');
console.log(JSON.stringify({phase:'plan',p:37,block:blockId,selector,a,b,supports:b-a,analyticOnly:k[4],...sums,windows:plan.length,planDigest}));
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
chk(resultDigest===expect[0]&&JSON.stringify(Object.values(total))===JSON.stringify(expect[1]),'literal per-support and aggregate ray counts');
chk(JSON.stringify([maxLocalPowerExponent,maxLastPowerExponent,maxPairProofExponent])===JSON.stringify(expect[2]),'literal materialized exponent maxima');
chk(JSON.stringify(receipts)===JSON.stringify(expect[3]),'literal exact terminal comparison receipts');
rss();
console.log(JSON.stringify({phase:'excluded',p:37,block:blockId,selector,supports:per.length,analyticEmpty:per.filter(x=>x.analyticEmpty).map(x=>x.support),totals:total,planDigest,resultDigest,receipts,maxLocalPowerExponent,maxLastPowerExponent,maxPairProofExponent,rssKiB:process.resourceUsage().maxRSS}));
