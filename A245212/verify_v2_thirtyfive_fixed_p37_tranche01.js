'use strict';
// A35: exact p37 blocks 1–8, skipping frozen pilot 8/8.
const A=36n,T=1n<<A,G=(A-1n)*T+1n,J=T-1n;
const PR=[37], SMAX=4999, ECAP=20000, SYMBOLIC_FLOOR_CAP=1000000000n;
const BLOCK_SIZE=256, SUPPORTS=15903, BLOCKS=Math.ceil(SUPPORTS/BLOCK_SIZE);
const BLOCK_COUNTS=[7,9,12,7,9,11,10,8];
const blockId=Number(process.argv[2]),selector=Number(process.argv[3]);
if(process.argv.length!==4||!Number.isSafeInteger(blockId)||blockId<1||blockId>8||!Number.isSafeInteger(selector)||selector<1||selector>BLOCK_COUNTS[blockId-1]||blockId===8&&selector===8)throw Error('only blocks 1..8 except frozen 8/8');
const crypto=require('node:crypto');
const digest=x=>crypto.createHash('sha256').update(JSON.stringify(x)).digest('hex');
const RSS_CAP=150*1024, MAX_WINDOWS=12000, MAX_SLOTS=300000, MAX_SUPPORTS=176;
const start=process.hrtime.bigint();
const SUPPORT_DIGEST='9cf97f7b0a1fff7c7e6f8988fa8774f242b66d062a0c2a4c5be0dfd998340716';
const BLOCK_HASHES=["2f5492b09502654ae7fa2c0311033d6e7e712b326a265bbd33e80dce1d91ff56","40d25130b90d11e2c5b62b29502fdefed596d5fdba15092a6f6f84ca825d00b6","7d1463c4d2a8eb75db8d91de9df66e2a5f456c2aba365a3121a60ee66f26642d","a6af68e04585c1d349a495667819cc5a456090bdd26ed6b0ac930f75caa2976b","3511c0ec02faf94cd516c7b2f8c3fcf47afc23f4e41112028a8e798bc2770a51","13731dbbbb1164c4cf0823cc27dadb1cf23d244360d82f56aa83f99799072557","a695e05982833c3679631d37889c48328f98c0f6fc662580d7cc99ba7f38b739","67044df7096cd068ab2ab9d4cac5d51816e6643934d9fc0b95cb89937a9d9218"];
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


const resultMap={"1:1":["410cc8293a9743e0205d2a15c32e5bc4adeeaf74c74554304b2a532096d9f2e3",[8906,295304,0,134107,158799,102,453,1843,0,2407,9701],[202,866,177],[]],"1:2":["415e1ee27c7eb736909345f7e10c7b60c69a61a38c6a3eaa59cad0765c10bd6b",[6398,296368,0,135956,158033,51,364,1964,0,3163,12121],[266,1065,221],[]],"1:3":["d8e1a2498439194a54e82f11874ba949fb05bb9944e0bb9ec8d5b8c57d77c253",[5156,299151,0,139391,157150,40,548,2022,0,3924,11046],[331,1026,268],[]],"1:4":["0d097eb5db729f192e69344332e53202d664f1f644a8f40d80d0bf2bcd6416a0",[5286,296074,0,102883,187287,41,811,5052,0,4245,11272],[391,1047,331],[]],"1:5":["bc41c9a459958098214ad6ca04ba2550d0f2818051edb72ba000584b970916dd",[4390,290198,0,77144,205685,31,1269,6069,0,3039,6821],[481,873,334],[]],"1:6":["f5996170a98d388857989cc34201ab8769b682aea422db8217a222c5f7e31f00",[3526,291185,0,70155,212724,13,1514,6779,0,3529,30111],[573,2542,335],[]],"1:7":["af7d83ee9e6fc4973f5a8ecc7eb920485115b6073affa7b9ffd3403584d2c61c",[1863,159499,0,33575,120057,6,1078,4783,0,3873,20614],[634,1914,336],[]],"2:1":["ef2c928e96b49819a15f95456d6107766f40d3c5c9d1938ac9d77e75ca07f15a",[2818,290904,0,50664,229335,7,2138,8760,0,4292,10194],[696,1288,338],[]],"2:2":["bb7de279f015a5696ffb2b81bbf4d5ab248d4ee3bce92d9c93da9e8d10619df3",[2177,283283,0,28942,242231,13,2983,9114,0,5036,8440],[814,1621,344],[]],"2:3":["48628e9a54fd5cd8338904767a9bcbc9220a53362523462eaa7a60acca7e16f5",[1816,281492,0,13130,255798,5,3585,8974,0,5914,9779],[968,1878,345],[]],"2:4":["ca6145272ac4a12f857a5485b4816267722742d601f5a0f1a4f1850c94fc2353",[1788,298018,0,9462,275230,0,4675,8651,0,4585,11670],[969,2241,346],[]],"2:5":["0f4f4c47eb72549f239c3a7f117bc28340a7d68f2b143b6aaddcd5e6f9092ee7",[1695,287820,0,15155,260656,0,6943,5066,0,4599,15650],[1304,3005,347],[]],"2:6":["8a12d60323fb56e1a6a9d33df23a5f286d05dd7114b271daae6a81db2855cefd",[1666,296570,0,32935,251838,0,9651,2146,0,4624,21510],[2008,4130,349],[]],"2:7":["740b7134b1dc92015ca5886e38785c9e22a01724823feab931f1b64cbac428a4",[3355,297806,0,121794,169943,15,5839,215,0,4639,3159],[8489,490,350],[]],"2:8":["c2807cbb2e3e808f19526030b41bdd6b4eef8fa917bffc8078bf38c15a2481f3",[8260,298723,0,135914,160708,83,345,1673,0,2620,4776],[222,471,185],[]],"2:9":["ad22c166c2df77fce66fc7ec84812a147578893b5d73072ce3731704fe340974",[3297,154015,0,69847,83217,16,165,770,0,3066,14198],[253,1318,210],[]],"3:1":["bb85d8b9906628bdc7d095adc5a588315d659a384b17160d6a031590054e83cb",[5262,289066,0,134369,152717,36,466,1478,0,3750,10334],[314,897,255],[]],"3:2":["3d82637bb7e47d5fa90e7699e46bffaac9d9e9af4096ac8ea0be5e4e8fa54f05",[5122,295842,0,117666,174204,35,518,3419,0,4139,10080],[366,936,330],[]],"3:3":["6ac00905144748fffee3061800719c9c1a5e0f2b19e285c18fce0ca75a002d3e",[4754,292993,0,79397,206991,7,934,5664,0,2920,6156],[460,835,333],[]],"3:4":["18f711205ff99e64425d29c56dedbb44a572c19fcb64af03a526bd9a4c9dfee6",[3632,292460,0,72527,213370,2,1174,5387,0,3399,18554],[549,1722,335],[]],"3:5":["3f8d77ad2861befe8787ca0fd6f66c528ab8cd512c925fdb17347dcad8f64c5f",[3324,289839,0,60826,222042,28,1492,5451,0,4071,12333],[664,1216,337],[]],"3:6":["4f8eb4088ac6fb444561d76996638dd8114e6c59c3a1e07f09bf7973d17be17a",[2727,299157,0,47526,243539,22,1857,6213,0,4476,36206],[725,3032,338],[]],"3:7":["c710108b6b5c8ac2bf2741c32b74631f56000325250ff759ea1414a125ddb984",[2082,289446,0,22918,257298,5,2567,6658,0,5265,28655],[855,2659,344],[]],"3:8":["e13f0e31a5912baf6588fb9e3db52eabdf0e87c61cf9ccbe25414f67b9545968",[1758,281635,0,10889,261641,0,3245,5860,0,5924,10920],[970,2097,345],[]],"3:9":["ecba3412c60b52f7c8f8998efd7d144b9cdf6a26304bfbfb5298417f413021fc",[1767,295674,0,10832,275209,0,4031,5602,0,4587,13290],[1056,2552,346],[]],"3:10":["09f5fd2f1788c8696ecdc5fa7c0eff8f47162338fc30eba175f3f4c670123c71",[1741,299488,0,20103,270579,0,5033,3773,0,4601,18260],[1513,3506,347],[]],"3:11":["212b9bb1ab7768a1ff690c24b52f16678f2afedfdbe10bf3529d95c1c95fecc0",[1576,287913,0,49556,230320,0,6719,1318,0,4626,22214],[2472,4265,349],[]],"3:12":["1d992e684b3cf99c7a8e9c619fbcfa1c5ebfe4645e4c2ca4c12ef212f703133b",[759,136812,0,79948,54413,0,2451,0,0,4640,0],[7346,0,350],[]],"4:1":["19dab751e2569e38e7422ca88d69a820b883da7046a10c4d9eb8737a193e87f2",[8764,299333,0,135385,161833,45,417,1653,0,2444,11006],[208,1008,173],[]],"4:2":["8b3bcd084eb257c2c60f5459d9f6e3c5d433aaf552845543ee8a5b53b4687a39",[6272,299279,0,137304,159471,27,332,2145,0,3309,12231],[276,1134,226],[]],"4:3":["7d4ed61c59cde09aeac08b9f8e1ef3bf59e13c324b2d722afde8ad09acb65c12",[4923,293078,0,136912,153671,51,457,1987,0,4133,17137],[335,1554,274],[]],"4:4":["58d408fca4c5b4651fbfa01c7ae424bb284f175602330053c3cac8b613f33ead",[5362,299369,0,96758,197550,54,675,4332,0,4272,12045],[414,1042,331],[]],"4:5":["2575c053cefc8ec460d849f1ce52966d2407fe73b50a727f4e10addc8d6ff548",[4166,296085,0,76695,211191,27,1089,7083,0,3218,18104],[513,1678,333],[]],"4:6":["30b1cfd378f0ed6801b28800b32c8c27eba4d0b94eb70cdd1f5815b46566d5f5",[3481,296742,0,68071,215425,52,1401,11793,0,3770,5711],[613,1078,335],[]],"4:7":["75412d80568eb6f931e37ddbb0b37c4745d170f3f271f1790077b832975c2d68",[2121,201048,0,38773,152053,7,1305,8910,0,4224,8917],[691,1243,336],[]],"5:1":["ebda40e315dd9553802a18e6720f992170b15456b44cf11c1d4752026afed775",[2456,291431,0,39203,237743,8,2211,12266,0,4838,14250],[786,1577,338],[]],"5:2":["89ffb1e92749c3bc875dc7227207e3efd8dd8b730f1f03c027c91c945c1325d7",[1986,290307,0,17669,254696,19,3404,14519,0,5664,8836],[926,1697,339],[]],"5:3":["27834a3bf2247a8f9c2d04b175c3d0123e953e189d0818c5c6042869704f66c6",[1809,299329,0,9746,269614,0,5911,14058,0,5879,11644],[962,2236,345],[]],"5:4":["d85f07154faff6b2d8b559219e67058d9e33b25b96bcc012f7dea7ba082512c5",[1731,291170,0,13645,258463,0,10231,8831,0,4590,14264],[1170,2739,346],[]],"5:5":["526cb86e9bbc8adbcefea8d7ad1073c67b3860b4c67a1e414a89efacab165b2f",[1625,286601,0,27995,242679,0,12017,3910,0,4605,21349],[1841,4099,347],[]],"5:6":["8570da4111dd41edcf53114de69238627eba60a787024bfbe1d15e0644050875",[2606,299508,0,123611,164930,13,10283,671,0,4632,20937],[7601,4020,349],[]],"5:7":["4115827e503896346331f067ad71948a1a1e9e3e86a1879e5ee875ea6245d807",[8326,299814,0,135785,162479,38,276,1236,0,2580,13936],[216,1259,181],[]],"5:8":["c64cc7d1edbc00e8f54c7c1851a30e2fc24ff1220cdb5a85abe85ac786f9759f",[6037,298335,0,136545,159816,21,285,1668,0,3428,12195],[283,1079,234],[]],"5:9":["f4f3c142c649743009c1a637f6e16a2bcd6adb6def8f5cf1f10586d3bf69ca84",[1533,86877,0,40030,46204,9,128,506,0,3598,5660],[302,542,246],[]],"6:1":["a88bcf7611d169f1187cd05ba851df0df7ffee56e2e346447eb9b2f28db73a21",[5032,296309,0,125907,168015,26,447,1914,0,4208,16364],[352,1497,329],[]],"6:2":["b1eeb4ea79c04c8f75c9b9a1d519e67b137fa7de363dd9576b75dc0762a255c5",[4928,297134,0,80952,211971,33,639,3539,0,2879,15477],[452,1434,332],[]],"6:3":["6c28c5b7fe8d12dc3eab2f78c471e49f2ea19c5dad2df70e68ca2fcc7fcc1335",[3640,293989,0,72825,214810,6,889,5459,0,3437,6740],[554,1008,334],[]],"6:4":["8bedb9dce16d3d4dc486c299b279d69e6313c405e75c4e7bb67219881ef34f96",[3317,291641,0,61081,222539,19,1120,6882,0,4047,21910],[661,1856,336],[]],"6:5":["e09ccf20d9bcdef8abfc4e23b82e58791a530dfb2f68b6a313b07b0e65c87889",[2544,284828,0,43302,232957,21,1309,7239,0,4865,26703],[787,2248,337],[]],"6:6":["71a29b735f71daa0cd7b45ba8aa523907745bd682ece6be3bc03f90824288d30",[2039,288829,0,20521,257483,8,1931,8886,0,5522,18760],[901,1738,338],[]],"6:7":["3a070d94bd6536553b7185c0e73c93e1e233595db39d342b4f3b280b2c865eea",[1818,297093,0,9884,274165,1,3029,10014,0,5741,10966],[940,2106,344],[]],"6:8":["5652f3a7a4c8bfe3144cba725aed383431b53bc2a405fc1c635c9caa2d9837e9",[1745,292509,0,12640,267916,0,5820,6133,0,4580,14868],[1145,2855,345],[]],"6:9":["816d03a6e67c61ad123f954d9c1ed42db6230ad08d555068266e961c944266a2",[1685,293255,0,23853,258316,0,7487,3599,0,4605,22120],[1743,4247,347],[]],"6:10":["35ef6a1e1e65e72afa62cad4516303cd5bdfb418488f8b3577a2f7fe3731ccca",[1611,297871,0,108805,180595,0,7992,479,0,4632,22474],[6714,4315,349],[]],"6:11":["658a8e948fbe3dc3710c1c713a0772c215b97666aac76e6b51bdee2f95c62c64",[2920,91015,0,43598,46690,46,167,514,0,4633,4560],[8889,558,349],[]],"7:1":["13891635ec298e803f19a299480c65e6ccef6af62be50360f4092e3078298206",[7719,298045,0,135632,160122,72,448,1771,0,2769,9972],[232,924,194],[]],"7:2":["da1948754cd5efd9c66dde57f649ac140e83c45287037e5d0dfb35aa8b60cc67",[5639,291864,0,134387,155057,39,526,1855,0,3508,25334],[294,2346,240],[]],"7:3":["e5e7abe07280c7d70eb83a7cab2a92c28e7f3be93d3fefc18b302135b18be07f",[4771,294803,0,134947,156439,12,661,2744,0,4220,30704],[350,2843,328],[]],"7:4":["6945922bcb8db08540ad7995022966e98bfc9c484ba5786dd97d92e8aedc3cf8",[5137,293818,0,81224,206874,13,1305,4402,0,2822,15417],[439,1428,331],[]],"7:5":["17ba51efd86ddd44c84741585cdba964bdba29918cea5837c8ffe944892c7afe",[3805,296548,0,74862,216280,2,1591,3813,0,3396,29353],[548,2718,334],[]],"7:6":["e574da9afdfdfef1d8db898dd982cbb6584d771985cea167b93f31e08d5ca644",[3274,285466,0,61498,218793,12,1996,3167,0,3959,6335],[648,1217,335],[]],"7:7":["f1aad682215c3115bbaa031a3cf5edc4b729e60070279e57fc5c7ef3b87b3b8b",[2754,296633,0,48336,241336,10,2169,4782,0,4796,25799],[785,2389,337],[]],"7:8":["db6a937093bfd47f9a7e11379e63a2179c2a735761860046b09223913f01550c",[2074,287594,0,22716,256715,5,1806,6352,0,5229,14120],[850,1676,338],[]],"7:9":["4228e8e7ceeab4f2afb3bb141f5e57d9948086d38ad29c3d7267a3a54efd5f90",[1822,295002,0,9830,273914,0,1626,9632,0,5803,10211],[950,1961,344],[]],"7:10":["3cdba753a5e1263d41c463200854720045ffa7b9d0464041436655ba6657cb7c",[223,37211,0,1242,34890,0,157,922,0,4567,10404],[873,1998,344],[]],"8:1":["d1d3b3a84f19f70812bd4f11ea6b6497bd69294ea4d9c44d77f6d0ac2fca4cc2",[1742,292031,0,13038,269471,0,2951,6571,0,4581,14066],[1174,2701,345],[]],"8:2":["5f37b26dc92c775e17899dbf5bed0429407e2d1df2d3ef7de21dae7bc92d8836",[1677,292477,0,24615,258890,0,4858,4114,0,4595,21781],[1779,4182,346],[]],"8:3":["6c4eb3f5741ff6b1c9a451b755ac71ed242ed54aeaf66111f1eb73eaf14b777f",[2174,298844,0,112745,177474,10,8448,167,0,4633,22537],[8542,4327,349],[]],"8:4":["e8de1a3441c9ef06cc0492c34c96caa3bffa2dcbd3b6da48dff0297e252ebd89",[8335,296187,0,133780,160604,42,318,1443,0,2649,15020],[212,1361,179],[]],"8:5":["39906eb1ee2a51548f9b3849509864e3c6a5fe466ce269da6a6224ecd98423ed",[5997,294911,0,135545,157478,30,319,1539,0,3327,11361],[284,1002,232],[]],"8:6":["9e69c97970f24e8fa9131d67dded3a6cd2c020969e345a5ca02aac8c6e0bb7c6",[4851,294769,0,137726,155115,39,428,1461,0,4082,15138],[347,1402,282],[]],"8:7":["e29c5e84283a276d59e0717d7ec7c49df67026cab1003dd3b5e7565b855e96e2",[5378,295208,0,84949,204964,25,649,4621,0,4112,21751],[432,2014,331],[]]};
const expect=resultMap[blockId+':'+selector];
const plan=[],runs=[],sums={first:0,cut:0,slots:0};
function rss(){checkRss();}
uniformVertexBounds();
const support=domain(),bare=support.map(V=>V.slice(1).map(Number));
chk(support.length===SUPPORTS&&digest(bare)===SUPPORT_DIGEST&&support.every(V=>V[0]===37n),'p37 exact symbolic support catalog');
const fs=require('node:fs'),path=require('node:path');
const fn=process.env.P37_BLOCK_FILE||path.join(__dirname,'v2-thirtyfive-fixed-p37-block'+blockId+'.json');
const packed=JSON.parse(process.env.P37_BLOCK_DATA||fs.readFileSync(fn,'utf8'));
chk(crypto.createHash('sha256').update(JSON.stringify(packed)+'\n').digest('hex')===BLOCK_HASHES[blockId-1],'pinned block line hash');
const offset=(blockId-1)*BLOCK_SIZE;
chk(packed.schema===1&&packed.p===37&&packed.block===blockId&&packed.a===offset&&packed.b===offset+BLOCK_SIZE&&packed.supportDigest===SUPPORT_DIGEST&&packed.rows.length===BLOCK_SIZE,'exact block header');
chk(digest(packed.rows.map(r=>r.slice(0,2)))===digest(bare.slice(offset,offset+BLOCK_SIZE)),'exact block support order');
const sh=cutIntoShards(packed.rows).map(x=>{
 const z=shardSummary(packed.rows,x);
 z[0]+=offset;z[1]+=offset;return z;
});
chk(sh.length===BLOCK_COUNTS[blockId-1]&&digest(sh)===digest(packed.shards),'all pinned block shard delimiters');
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
