'use strict';
// A35: fixed p=37 arithmetic-only bounded block catalogs and allocation models.
const A=36n,T=1n<<A,G=(A-1n)*T+1n,J=T-1n;
const PR=[37], SMAX=4999, ECAP=20000, SYMBOLIC_FLOOR_CAP=1000000000n;
const BLOCK_SIZE=256, SUPPORTS=15903, BLOCKS=Math.ceil(SUPPORTS/BLOCK_SIZE);
const mode=process.env.P37_MODE||process.argv[2]||'block';
const blockId=Number(process.env.P37_BLOCK||process.argv[3]||1);
const selector=Number(process.env.P37_SHARD||process.argv[4]||0);
if(!['block','manifest','model','supports'].includes(mode))throw Error('block N | manifest | model BLOCK SHARD | supports');
if((mode==='block'||mode==='model')&&(!Number.isSafeInteger(blockId)||blockId<1||blockId>BLOCKS))throw Error('p37 block id');
if(mode==='model'&&(!Number.isSafeInteger(selector)||selector<1))throw Error('p37 model shard id');
const crypto=require('node:crypto');
const digest=x=>crypto.createHash('sha256').update(JSON.stringify(x)).digest('hex');
const RSS_CAP=150*1024, MAX_WINDOWS=12000, MAX_SLOTS=300000, MAX_SUPPORTS=176;
const start=process.hrtime.bigint();
const SUPPORT_DIGEST='9cf97f7b0a1fff7c7e6f8988fa8774f242b66d062a0c2a4c5be0dfd998340716';
const CATALOG_SHA='b9741633618fe5e728d7ae4d4c0955178325358008f199dddc8f8338d91b90d0';
const MANIFEST_SHA='17f773c235d78f33db711b2b0b0d7d104f0f42bae2becd6c4c42f0f37cf4d97c';
const BLOCK_SHA=["2f5492b09502654ae7fa2c0311033d6e7e712b326a265bbd33e80dce1d91ff56","40d25130b90d11e2c5b62b29502fdefed596d5fdba15092a6f6f84ca825d00b6","7d1463c4d2a8eb75db8d91de9df66e2a5f456c2aba365a3121a60ee66f26642d","a6af68e04585c1d349a495667819cc5a456090bdd26ed6b0ac930f75caa2976b","3511c0ec02faf94cd516c7b2f8c3fcf47afc23f4e41112028a8e798bc2770a51","13731dbbbb1164c4cf0823cc27dadb1cf23d244360d82f56aa83f99799072557","a695e05982833c3679631d37889c48328f98c0f6fc662580d7cc99ba7f38b739","67044df7096cd068ab2ab9d4cac5d51816e6643934d9fc0b95cb89937a9d9218","47d949ade0181ad1210fff97212fe1826682b1f2cf4b9f2482944115e0a0bc5c","3bf5a986916b17a03d988e6cabd3c55d5cc384be4503db3b5e91c59022553ac5","f1f680a65b34ebbc6d7a9b58dcd55fb5580b56f0eda8201a23231f5c7277d5e6","4a21d0340eb54642ff7a58a193ef9b6b991c617e6000da5077e4fdaaf81b077c","be90f83650fd2a9feaac3940155ff978393c7e3f2efc841f20dc08357f6bcb8b","a6fd9587e619bf43184ddfbba63064ac6c04f8cdc7caff467183fc91cb2bdc18","282d0aba92eaf8a8023684fa2d7b199da5801800aa1874b2c489ff882a498a10","d5471e3ee8fd7340de69d20b340e969463865b286fe6810b423507a306a39511","1e24734a17483588a2271f47eae0cb87b0aeffb4db9f542458914adf1f4e3466","fa741f6d8a3cefe03a598ab1aa089d359db2deb67c435b707f5089ff661ea8f7","2ca22c805062f6c6f3281ab3ba56ab543c510ecab6f4e5e178895664863f2f11","93175208e221bf64b8dda43f50cf1126aa575dbc4266c3d31be72902fcbdee07","78442b0076cd10196a4acb4d3d0f1c3ea80458187404921d3c188499fd6974a4","ca959d094a1d690b600996785a927bbbdeda621bd7c7c0a70cff0438f9619100","c382282de9b63ec505f742006bb47a86b20f5c9860466f35856ddc777375ae4b","fc8464e741c6dc4cabadcade9b0d4093020d2810effdb7d7a2cbf18c1db66e50","1c3840c9cfa8c4489f08259d7883ce719c2dc33e6727c5d4dfc38002af4b41ef","ccadefc56a7d50be4160ba99855290136212e0cb5e748621d4bce0c6b67ff406","e735272731085f30d62f0280911e16fce22adaa63553558190a192b8df4822e2","a1350d22fcb98f84474426511deb4bafef292af50a6be9d865aefec6c68205ac","962136c1f6d246edea3525263edce2625ecc7c1a503f5d35b29e883dca8e46da","7dd6bffeeb2265c43a416667429433e26e0f056312e73c5ce1388718914802a0","514f8263ae8ad9cf531085aa130a201d03e98aa950b74c9efb0806ffdf8448e3","e3958e783a271de6645e8c6502f87516e2c62c45682aa752ea13e1df5d2b2358","710cf9bd6ea4db0667b9a05c204601b98227964b8439a8594d207c1c0647ab64","be5986bce8d6e5ff1d74c1faeea0de461ba4cc6e49260f4903d6285f74e8e915","48b53ef0153536241f91172aae78358e176c75faf4d947429084611c3a15a3e1","28d1616c90ca8724226b584a0e8aec76d80ea4df803cc621c0f0fb0c845d4971","d6c448240698b0dac0b17caa27b0995bfc4e6629d4da1f197b8be310720850d6","6d3b544bc195edf0252aa5bb30cfd4793dd44c07b8a5af11e45c2e4e5e10dd9b","354f78340faa620eda5b5d46ceb6b22920ba6db0a6a0a85c8cf5095fba1d1ceb","5201153f03bd7cfbbdb8dd2f4c166d5d356078f4eb3008e26579b8de9a087010","3494dcecdf2891fa00b14c46f3b08b9ef89606bf3511cafa4b789864d29836f3","834871c3b36d15cad7246e03f61d8b456574dbc69898e3ff27ccd2dba0728bb9","020eccf3b11bd46385be1000775e4d43d52f79979261873558c1ed839bf5a0b2","bf8e5ba7dd1ee85125b3018a620ef54409920d79d67083e86cdeeb494c635149","89f1039145487ad7c57f687bcc7803b094d6fd55d72697da2f5eb6d92b7e8a75","e647a4617a145618287f31790e89a18c26231748db82ec754598d808448699af","041b44b1ea0289c83761800bcf1905e5f2c15c94213f668971dc7dd6db99d8d7","6f78f0812ad262caab40b992001c5c8b63df875e13445ee2fb3532f534af4999","83c55e741e4856e959bc117e6272c7071770170a4ace76e88a92a4522af68106","c2ea4c43fd918cda38d47d6151af2e09455980461649b11081fa6d3b8ce15013","23448e347d937b746df5fdc752428cf93c44b5567a3b9e3f01d723dd3e4105c0","6a3181a2a8e04caba71ed4fe00b130f620d317cfd5dbc56cebf44e6fbd044300","c8928e51f068ec2ca8ddc6748d52644abb81dd3aa8ddcd20027ac4406776e2a6","d62806e453be1c655646d7883d151b1f59417ab9d250aa4d9549f85045bd0768","73c0419ab6211aca8f276c01bb88711c61a74f2dfebd94e7968e5f4388c760ce","02ed5e15f67e86e39cf833d94754b30ff633bbb52a631241f05cf19a2347c2e1","d1485bf4597ba4489b06caa36aacc9da42e3b6ef2a907d293f8da77b32aafb47","e52a87c3d9ad5898bc45899140fdbfe91dd5695245f74f63bcfe15e3547912af","03d2abb984aeeeeb17d5395a054479b34860f783e259a6919d2568fe1f86b026","2d0d95559e170a728ccc5ec6c4eda26a908bfcb214e20304f1b15d4e9feb90c6","f573f9715ed461ed863fd311c79282bb0b7e279632743413a5bb3c8becfdfe79","d2ba4f9afadb669c48fd251a25c1d57c91b03cddd6df2c31bfc59c0b9472f674","5cdba13b5769d003905ddc0c9bfadcd9aa29972536a5bb9b090a5200348aeee9"];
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
let maxLocalExponent=0,maxPairProofExponent=0;
function bits(x){return x.toString(2).length;}
function loc(p,e){
 chk(e>=1&&e+1<=ECAP,'loc exponent cap including p*x');
 maxLocalExponent=Math.max(maxLocalExponent,e+1);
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
function firstCount(V,jobs=null){
 const [N,D]=ratio(V),ac=analyticCap(V);
 const F=V.map(v=>axisFloor(v,N,D)), E=chooseTriple(V,N,N-A*D,F,ac);
 chk(E,'top cut unavailable '+[V,F,ac]);
 chk(widths(E,F).every(w=>w===0)===(Math.min(...F)>=ac),'analytic-only support tally');
 chk(Math.max(...F)<ECAP||(Math.min(...F)>=143&&widths(E,F).every(w=>w===0)),'large symbolic floor must be analytic-only');
 const m={maxR:Number(V[2]),maxAxisPowerBits:Math.max(...V.map((v,i)=>bits(v)*F[i])),maxTerminalBits:0,analyticTopOnly:Math.min(...F)>=ac?1:0,maxAc:ac,minFloor:Math.min(...F),maxFloor:Math.max(...F),maxFirst:Math.max(...E),first:0,cut:0,pairWindows:0,pairVolume:0,maxPair:0,maxPairWidth:0,harmonicBeats:0,maxBits:0};
 checkRss();
 const tier=jobs===null?null:{support:V.map(Number),empty:Math.min(...F)>=ac,first:0,windows:0,slots:0};
 for(let i=0;i<3;i++)for(let e=F[i];e<E[i];e++){
  m.first++;
  if(tier)tier.first++;
  const w=[0,1,2].filter(j=>j!==i),Z=w.map(j=>V[j]),U=w.map(j=>j<i?Math.max(F[j],E[j]):F[j]);
  const [h,s,u]=loc(V[i],e),X=G*h*prod(Z),Y=T*u*prod(Z.map(v=>v-1n)),g=X-A*Y;
  chk(g>0n,'first floor failed');
  const hz=Z.map((v,j)=>loc(v,U[j]));
  if(G*h*hz[0][0]*hz[1][0]>=A*T*u*hz[0][2]*hz[1][2]){m.cut++;continue;}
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
   if(tier){
    tier.windows++;tier.slots+=widths0[j];
    chk(jobs.length<MAX_WINDOWS,'allocation window cap');
    jobs.push({tier,f0:U[j],f1:K[j],p,v,dFloor:j===1?Math.max(U[0],K[0]):U[1],H:G*h,S:J*s,D:T*u,zBits:b});
   }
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
function milliseconds(){return Number(process.hrtime.bigint()-start)/1e6;}


function hexText(s){return crypto.createHash('sha256').update(s).digest('hex');}
function ends(id){return [(id-1)*BLOCK_SIZE,Math.min(SUPPORTS,id*BLOCK_SIZE)];}
function blockShards(rows,offset){
 return cutIntoShards(rows).map(x=>{
  const t=shardSummary(rows,x);
  t[0]+=offset;t[1]+=offset;return t;
 });
}
function size(r){return [r[2],r[3],r[4],r[5],r[6]];}
function totals(rows){return rows.reduce((a,x)=>a.map((t,i)=>t+size(x)[i]),[0,0,0,0,0]);}
function largest(rows){return [7,8,9,10,11].map(i=>Math.max(...rows.map(r=>r[i])));}
function validateBlock(block,id){
 chk(hexText(JSON.stringify(block)+'\n')===BLOCK_SHA[id-1],'canonical pinned block digest');
 const [a,b]=ends(id);
 chk(block.schema===1&&block.p===37&&block.block===id&&block.a===a&&block.b===b&&block.supportDigest===supportDigest&&block.rows.length===b-a,'block header');
 for(let j=0;j<block.rows.length;j++){
  const r=block.rows[j];
  chk(r.length===12&&r.every(x=>Number.isSafeInteger(x)&&x>=0)&&r[0]===bare[a+j][0]&&r[1]===bare[a+j][1],'block exact ordered support');
  chk(r[2]===Number(r[3]===0)&&r[4]<=r[3]&&r[5]<=MAX_WINDOWS&&r[6]<=MAX_SLOTS,'block count and analytic-empty accounting');
  if(r[10]>=ECAP)chk(r[2]===1&&r[3]===0&&r[5]===0&&r[6]===0,'large floor analytic-only accounting');
 }
 chk(digest(blockShards(block.rows,a))===digest(block.shards),'block disjoint shard arithmetic');
 chk(block.maxLocalExponent<=ECAP&&block.maxPairProofExponent<=ECAP,'block actual power envelope');
}
function makeBlock(id,jobs=null){
 const [a,b]=ends(id);
 const rows=support.slice(a,b).map(V=>finiteRow(V,firstCount(V,jobs)));
 const out={schema:1,p:37,block:id,a,b,supportDigest,rows,shards:blockShards(rows,a),maxLocalExponent,maxPairProofExponent};
 validateBlock(out,id);checkRss();return out;
}
function assemble(){
 const fs=require('node:fs'), words=fs.readFileSync(0,'utf8');
 chk(words.endsWith('\n')&&hexText(words)===CATALOG_SHA,'canonical pinned full catalog');
 const lines=words.slice(0,-1).split('\n');
 chk(lines.length===BLOCKS,'canonical catalog block count');
 const all=[],allShards=[],blockPins=[],large=[];
 let maximumLocalExponent=0, maximumPairExponent=0;
 for(let i=0;i<lines.length;i++){
  const id=i+1, line=lines[i], row=JSON.parse(line);
  chk(JSON.stringify(row)===line,'canonical block JSON');
  validateBlock(row,id);
  maximumLocalExponent=Math.max(maximumLocalExponent,row.maxLocalExponent);
  maximumPairExponent=Math.max(maximumPairExponent,row.maxPairProofExponent);
  for(const r of row.rows){all.push(r);if(r[10]>=ECAP)large.push(r.slice(0,2).concat(r[10]));}
  blockPins.push([id,row.a,row.b,hexText(line+'\n'),digest(row.rows),row.shards,row.maxLocalExponent,row.maxPairProofExponent]);
  for(let j=0;j<row.shards.length;j++)allShards.push([id,j+1,row.shards[j]]);
 }
 chk(all.length===SUPPORTS,'manifest support count');
 for(let i=1;i<allShards.length;i++)chk(allShards[i-1][2][1]===allShards[i][2][0],'global disjoint shard concatenation');
 chk(allShards[0][2][0]===0&&allShards.at(-1)[2][1]===SUPPORTS,'global shard endpoints');
 const metric=x=>x[2], power=x=>metric(x)[9]*bits(BigInt(metric(x)[14]));
 const max=(xs,fn)=>xs.reduce((a,b)=>fn(a)>=fn(b)?a:b);
 const nonzero=allShards.filter(x=>metric(x)[8]>0);
 chk(nonzero.length>0,'prospective work nonempty');
 const min=nonzero.reduce((a,b)=>metric(a)[8]<=metric(b)[8]?a:b);
 const total=totals(all),maximum=largest(all),maxPower=power(max(allShards,power));
 const output={schema:1,p:37,supportCount:SUPPORTS,supportDigest,catalogSHA:hexText(words),totals:total,maximum,localPowerExponents:[maximumLocalExponent,maximumPairExponent],maxPower,large,shards:allShards.length,smallest:min,stress:[max(allShards,power),max(allShards,x=>metric(x)[7]),max(allShards,x=>metric(x)[8])],blocks:blockPins};
 checkRss();
 chk(hexText(JSON.stringify(output)+'\n')===MANIFEST_SHA,'canonical pinned manifest digest');
 if(process.env.P37_SUMMARY==='1'){
  const encoded=JSON.stringify(output);
  const {blocks,...rest}=output;
  console.log(JSON.stringify({...rest,manifestSHA:hexText(encoded+'\n'),manifestObjectDigest:hexText(encoded),manifestLength:encoded.length+1,manifestRSSKiB:process.resourceUsage().maxRSS}));
 }else if(process.env.P37_FRAGMENT){
  const i=Number(process.env.P37_FRAGMENT),encoded=JSON.stringify(output)+'\n',width=45000;
  chk(Number.isSafeInteger(i)&&i>=1&&(i-1)*width<encoded.length,'manifest fragment selector');
  process.stdout.write(encoded.slice((i-1)*width,i*width));
 }else console.log(JSON.stringify(output));
}
function model(){
 const fs=require('node:fs');
 const packed=JSON.parse(process.env.P37_BLOCK_DATA||fs.readFileSync('v2-thirtyfive-fixed-p37-block'+blockId+'.json','utf8'));
 if(process.env.P37_BLOCK_SHA)chk(hexText(JSON.stringify(packed)+'\n')===process.env.P37_BLOCK_SHA,'supplied immutable block digest');
 validateBlock(packed,blockId);
 chk(selector<=packed.shards.length,'allowed model shard');
 const S0=packed.shards[selector-1],[a,b]=S0,jobs=[];
 const out=support.slice(a,b).map(V=>finiteRow(V,firstCount(V,jobs)));
 chk(digest(out)===S0[15]&&jobs.length===S0[7],'allocation-only shard geometry');
 const powers=new Map();
 for(const x of jobs){
  const key=Number(x.p);let bb=powers.get(key);
  if(!bb){bb=new Uint8Array(S0[11]);powers.set(key,bb);}
  chk(x.f0>=1&&x.f1<=bb.length,'projected exponent interval');
  bb.fill(1,x.f0,x.f1);
 }
 let candidateKeys=0;
 for(const [p,bb] of powers){
  for(let e=1;e<bb.length;e++)if(bb[e]){candidateKeys++;if(hCache.size<10000)loc(BigInt(p),e);}
  checkRss();
 }
 checkRss();
 const rss=process.resourceUsage().maxRSS;
 console.log(JSON.stringify({mode,block:blockId,selector,a,b,jobs:jobs.length,slots:S0[8],candidateKeys,cacheEntries:hCache.size,maxLocalExponent,maxPairProofExponent,modelMS:milliseconds(),peakRSSKiB:rss,rssForecastKiB:rss+32768,timeForecastMS:2500+Math.ceil(S0[8]/50)}));
}
uniformVertexBounds();
const support=domain(),bare=support.map(V=>V.slice(1).map(Number)),supportDigest=digest(bare);
chk(support.length===SUPPORTS&&supportDigest===SUPPORT_DIGEST&&support.every(V=>V[0]===37n),'exact p37-only fixed support list');
if(mode==='block'){
 const out=makeBlock(blockId);
 if(process.env.P37_LOG==='1')console.error(JSON.stringify({block:blockId,ms:milliseconds(),rssKiB:process.resourceUsage().maxRSS}));
 console.log(JSON.stringify(out));
}else if(mode==='manifest')assemble();
else if(mode==='supports')console.log(JSON.stringify({p:37,count:SUPPORTS,blocks:BLOCKS,supportDigest,first:bare[0],last:bare.at(-1)}));
else model();
