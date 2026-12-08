'use strict';
// A35: exact fixed p=43 shards 1–51; shard 52 is frozen separately.
const A=36n,T=1n<<A,G=(A-1n)*T+1n,J=T-1n;
const PR=[43], SMAX=4999, ECAP=20000, SYMBOLIC_FLOOR_CAP=1000000n;
const selector=Number(process.argv[2]);
if(process.argv.length!==3||!Number.isSafeInteger(selector)||selector<1||selector>51)throw Error('only p43 fixed shards 1 through 51');
const crypto=require('node:crypto');
const digest=x=>crypto.createHash('sha256').update(JSON.stringify(x)).digest('hex');
const RSS_CAP=150*1024, MAX_WINDOWS=12000, MAX_SLOTS=300000, MAX_SUPPORTS=176;
const start=process.hrtime.bigint();
const PLAN_DIGEST='6db783a4adb358a2c7e15a6eb6ee733dc732bc805b94b53ae373c98c98440945';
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
 const mins=[[43,223,227]], exact=[["366685134983023329","4218207631740333","211568233566260673","212433274339413093"]];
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

const resultMap={"1":["2382bcf57996868840e8e86aebd504e2a1299b1776ffa638069f214ca5833158",[10809,228481,0,102940,124396,30,146,969,0,1367,7177],[132,918,137]],"2":["101805e605a58d30b9eaab931a64c42726e6bfabb641181dd250f6b3d1e36e06",[7409,297795,0,138946,157221,27,243,1358,0,1914,8328],[182,1065,185]],"3":["834f95fdc9c7c4c5fddfe2b8109945ee8418be93147296643dbe5e6074c49b82",[6222,295075,0,108294,184334,22,314,2111,0,2132,8015],[227,1039,272]],"4":["1e10a3afbfebbee130b8414d81665a20538b207965e13d01824fd2e15ae219a0",[5676,295201,0,79613,212233,28,424,2903,0,2213,8234],[285,1236,280]],"5":["01be66b980f9b298c6091f0a97b5e3a26d19071b58c9eeb55e957f54d5572c5b",[4231,296880,0,52237,240259,13,636,3735,0,2815,10292],[363,1589,283]],"6":["629bdd75b507accdfaacaf425627820ab6eb977f1b4e163b9821699daa79d4b3",[3407,292911,0,24362,263457,7,699,4386,0,2879,10674],[368,1968,286]],"7":["f908180ba50530db0a61571f7bb636b5327c6504f93fb56b9d199b7520c704b5",[2755,299728,0,22825,270963,6,1178,4756,0,3012,13619],[406,2480,289]],"8":["c9971bc65ad1bee921c65651c8b4cb515d38b55b62218aa1ba3d782d4251bb46",[2512,298514,0,29052,263220,0,1673,4569,0,3096,14722],[416,2714,297]],"9":["11607cf76002db81cef29637b477b5e47dd3dcf34b832d5a32a3a1fc107f3086",[5229,270187,0,70837,194982,13,2234,2121,0,3149,15243],[6161,2810,303]],"10":["16c6b8ceacb2db67985e1f5ba7e4bc9e0577601c1256d139f2c12563456bdefb",[10773,299679,0,137131,160835,32,223,1458,0,1649,6123],[160,782,153]],"11":["675d6dcc79fbb51bbe8ff94000860f0330a833eeb88e3d3da509fb599d50a517",[6608,296691,0,131484,163375,25,283,1524,0,2078,13068],[202,1668,267]],"12":["7b78b7370cbb9d3587113348b600dbf30a4a882e710a387719a1a017085ff153",[5930,293466,0,85534,204997,17,352,2566,0,2063,10387],[264,1326,272]],"13":["d681dc82aac7dc836f00ba38ad33084f9c4651323a53cb4418ea51ad4706706f",[4397,291266,0,59756,227460,16,485,3549,0,2657,11963],[339,1527,279]],"14":["48e749a5c560ac20eb8c964999367103bf992ae48f11ce4842469207e34a7bea",[3328,291518,0,27127,259208,4,689,4490,0,2854,12841],[362,1973,283]],"15":["cddc040791b795d06c24f1fdf501f0bb1640c640552bc557041216b807006c97",[2670,299516,0,25228,268259,2,1362,4665,0,2975,13854],[397,2554,285]],"16":["4453f5a01376f2994d93b4fb8fda58cc677dc09c8cb89393b5eba3d99f5eeea1",[2820,297942,0,47441,244708,0,2206,3587,0,3079,14651],[729,2701,295]],"17":["e56d573bc888a77c76a7ad8567cca53c9dae67bec07aa8a205c6fde4416bb1bd",[7376,155127,0,74110,80156,26,345,490,0,3100,15438],[5482,2846,298]],"18":["9de9de236da8f298bf1850f29f41ca14c66548ef950668f0f752af1b6b0595ed",[7844,295528,0,136629,157449,20,202,1228,0,2005,7676],[193,977,180]],"19":["b756e054591f3536ae1125a54e635ae603f248d65cd359b672164ed6dcfa017c",[6257,294646,0,96758,195245,24,335,2284,0,2043,8997],[254,1145,267]],"20":["17e0d3cc32c8227f1f59bbee27e98610cd11b213afcfdd8d9d29443982876fae",[4371,294974,0,56362,234253,15,485,3859,0,2743,12056],[352,1612,271]],"21":["8099516250cd0cc2b83b9c9237f8ec77519c9d8e98f09da7709db81f95b12b9e",[2989,297398,0,27354,264057,3,1021,4963,0,2908,13433],[389,2134,278]],"22":["34a9954e1351dc0c56583456a966af09f167219f4ea53992d5656c0ae07740d0",[4373,299929,0,70045,224635,4,2170,3075,0,2980,14413],[4004,2657,286]],"23":["52657675bcb5e59c0b89afb2fa65b667d49843d698d32a520ed4185fc73a4902",[10070,296371,0,136159,158849,25,165,1173,0,1869,8952],[177,1134,177]],"24":["7503f8b67c778e3597babb760401b95ab9f3dcadf64b0a3444f6e52770548730",[5993,296860,0,95686,198218,23,344,2589,0,2087,9655],[268,1223,262]],"25":["414cb00e7d6d4ce8f3de66955ff6780e25968a55761fc1001a754060cf2fdad5",[3735,291102,0,45016,240891,12,659,4524,0,2712,10825],[339,1734,266]],"26":["536e836eca2790cc3455a52984388fe1e7c78f4e9cebad4cef863b513abbb6bb",[6707,298920,0,83464,210888,13,1626,2929,0,2896,14672],[2065,2633,276]],"27":["8641d2678bd7fccef777ce6e56f797f227439f10fa4e3eafa81d336b22577227",[8324,297918,0,132429,163793,13,225,1458,0,1885,11213],[195,1418,252]],"28":["06ed40c8dc32b6512d792d63977ed5e5a67428743733357abad2d504aeb001c8",[5319,299429,0,76929,218991,17,439,3053,0,2515,7676],[323,1290,262]],"29":["20893c46b50e35c226e49bc98955cef680f3896aff0a8ef35d56682dfe62a40c",[3030,295756,0,38108,252104,2,1134,4408,0,2802,13805],[371,2545,267]],"30":["2360f65e94534df4124b91eade96e675b3fcdbce4437637f71f5d9e01adf46fc",[9562,299962,0,132101,165725,30,709,1397,0,2834,13745],[2909,2534,270]],"31":["a13793200461d0b9f8a474963b3fda535e43b86afea846417b9af26a9db3e4b0",[5170,291363,0,73957,213878,8,420,3100,0,2591,9503],[345,1391,252]],"32":["781278d1f219c28bce9417433c25f3988b8bdaf9d3ed91a1b94a62a9a8e5306e",[7811,299595,0,102885,192532,19,1056,3103,0,2745,13658],[1742,2518,261]],"33":["de796aedd37f221d8f267b80e5e72836dd0acfc47ac9d12009104232b59afece",[5819,297670,0,95684,198826,20,378,2762,0,2486,8831],[334,1126,247]],"34":["4cf489d1a70ab56b9a31aaed3f6fef44a4d0da95d579456788bc81ed47b46904",[7629,296731,0,105336,187516,13,970,2896,0,2677,12519],[1532,2308,253]],"35":["8bc28a18315686253d184d18418588ba8ef13fb35c4c2eafe996888f4f4baba6",[5060,296349,0,78755,213789,16,553,3236,0,2610,14623],[359,1820,246]],"36":["23365bf2ca6373894f8ff020d61699fee0a93c77e607f128bcc2eb1f812ee214",[8268,293002,0,115382,175269,16,561,1774,0,2643,12172],[1466,2244,249]],"37":["9ae8e9479cb4f97f08f188f772f36a1dd5cb4387df8533b658419340bcad62c3",[6902,298193,0,95171,199256,15,819,2932,0,2619,13569],[1196,2148,246]],"38":["84e1620aaa14f541e7e81dfd5ebbf8f0cbe3d85f476520de2a06b638d66edc6c",[5319,294562,0,85855,205390,16,544,2757,0,2589,11993],[342,2211,243]],"39":["b4263907e07e402d8019ce74a199c128a5f9b4019262b93aa01cdae543573bdc",[8108,293190,0,116364,174462,26,433,1905,0,2611,12562],[1227,2316,245]],"40":["419e5b946eda86943a09f60bfbacb8275de9e8a9b932ce1114fea254e6534409",[7508,297697,0,106504,188247,11,558,2377,0,2587,12790],[912,2358,242]],"41":["ae530e77a98266a70f92857f566ec08ebc6e71bbd434e6d845496254a10ae94c",[7212,298289,0,102094,193192,22,586,2395,0,2580,11423],[1036,2106,241]],"42":["8f5b90b46c48e5c1e6ef3e97ebc34877b24fc55d57acc1c22839275e2041f5c2",[6804,295571,0,102991,189668,16,566,2330,0,2572,9719],[867,1792,240]],"43":["70d7b737e768d2e77d5635424114cf50fa02ae61c304ca8c4e9e8c1cf4145dfc",[6983,298955,0,101592,194372,22,509,2460,0,2507,11244],[702,2073,233]],"44":["101fdb019ff65ad9b17f0e143b034f5bc5a58df011120ee76053af1471ad584b",[6570,292787,0,95368,194231,17,505,2666,0,2488,12492],[707,2303,230]],"45":["a413aa1dae037d09e8f61e90788da7cddaff0e2959d722c7197dce28e7d5beff",[6232,299490,0,99328,196588,15,704,2855,0,2482,11277],[837,2052,229]],"46":["34fab24b7d91517b20d1d3f678ef79f9ff595aced94a1c84123a04c41ace817d",[7787,298804,0,111935,184109,24,467,2269,0,2476,11070],[718,2041,228]],"47":["9d48477fca127897e88545e6c0a65842a12dcc0da3e726a773317130b569c7e8",[6744,297329,0,105747,188384,15,676,2507,0,2458,11010],[698,2030,225]],"48":["39165bcf189601aa9449e0876a1dcbe59ef9e05d0ebe7ff50efdbfd5984c838b",[7029,293992,0,110283,181203,24,424,2058,0,2441,11933],[560,2200,222]],"49":["a6af75e5c3abf3ce0138e4fb4e6322cb17f10a1a32d2c218f1bcc25f04572036",[6558,297303,0,103599,190839,18,464,2383,0,2444,12408],[511,2055,222]],"50":["91e2b3040bb486a5bc9ef6473dd536115a96035021cf3533d6b351e047b38681",[5653,299725,0,103270,193281,11,585,2578,0,2434,10354],[696,1909,220]],"51":["1ba14ee3b3e583cbc7f5c83b513a31eddc4c0b69a678f786b7d4ac11e57afceb",[5083,298706,0,95508,199692,17,640,2849,0,2425,11103],[543,1898,218]]};
const plan=[],runs=[],sums={first:0,cut:0,slots:0};
function rss(){checkRss();}

uniformVertexBounds();
const support=domain(), bare=support.map(row=>row.slice(1).map(Number));
chk(support.length===3650&&support.every(row=>row[0]===43n),'p43 exact symbolic catalog size');
const fs=require('node:fs'), path=require('node:path');
const fn=process.env.P43_PLAN||path.join(__dirname,'v2-thirtyfive-fixed-p43-plan.json');
const stem=fn.endsWith('.json')?fn.slice(0,-5):fn;
const fragments=[1,2,3,4];
const parts=()=>fragments.map(i=>fs.readFileSync(stem+'.part'+i,'utf8')).join('');
const envParts=fragments.map(i=>process.env['P43_PLAN_DATA'+i]||'').join('');
const packed=JSON.parse(process.env.P43_PLAN_DATA||envParts||(fs.existsSync(fn)?fs.readFileSync(fn,'utf8'):parts()));
chk(digest(packed)===PLAN_DIGEST,'frozen p43 packed plan');
chk(packed.schema===1&&packed.p===43&&packed.rows.length===3650&&digest(bare)===packed.supportDigest&&digest(packed.rows.map(row=>row.slice(0,2)))===packed.supportDigest,'literal ordered support list');
const groups=cutIntoShards(packed.rows);
chk(digest(groups.map(x=>shardSummary(packed.rows,x)))===digest(packed.summary)&&selector<=groups.length,'literal disjoint bounds');
const [a,b]=groups[selector-1], R=packed.rows.slice(a,b);
const S0=packed.summary[selector-1];
chk(a===S0[0]&&b===S0[1]&&a>=0&&b<=3625&&b>a&&JSON.stringify([R[0].slice(0,2),R.at(-1).slice(0,2)])===JSON.stringify(S0.slice(2,4)),'predeclared disjoint selected endpoints');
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
console.log(JSON.stringify({phase:'plan',p:43,selector,a,b,supports:b-a,analyticOnly:S0[4],...sums,windows:plan.length,planDigest}));
rss();
function abs(x){return x<0n?-x:x;}
function stats(){return{windows:0,slots:0,zero:0,sign:0,mod:0,belowFloor:0,exponentBits:0,powerDivisibility:0,terminalEqualityTests:0,maxZBits:0,maxPowerBits:0};}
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
  const identity=(v*Y-1n)*Z===w*B*Y*T0;
  const direct=H2*Hloc+S2*Sloc===A*D2*B*Y;
  chk(identity===direct,'terminal formula cross-check');
  chk(!direct,'A245212 witness '+[job.firstPrime,job.firstExponent,p,f,v,d].join(','));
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
rss();
console.log(JSON.stringify({phase:'excluded',p:43,selector,supports:per.length,analyticEmpty:per.filter(x=>x.analyticEmpty).map(x=>x.support),totals:total,planDigest,resultDigest,maxLocalPowerExponent,maxLastPowerExponent,maxPairProofExponent,rssKiB:process.resourceUsage().maxRSS}));
