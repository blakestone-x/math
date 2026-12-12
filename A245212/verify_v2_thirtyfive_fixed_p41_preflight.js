'use strict';
// A35: arithmetic-only fixed p=41 catalog and allocation models.
const A=36n,T=1n<<A,G=(A-1n)*T+1n,J=T-1n;
const PR=[41], SMAX=4999, ECAP=20000, SYMBOLIC_FLOOR_CAP=1000000n;
const mode=process.argv[2]||'catalog', selector=Number(process.argv[3]||0);
if(mode==='catalog'?process.argv.length>3:mode!=='model'||process.argv.length!==4||!Number.isSafeInteger(selector)||selector<1)throw Error('use catalog or model N');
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
 return Number(m<BigInt(bits(N))&&v**m*r<N?m-1n:m);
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
function firstCount(V,jobs=null){
 const [N,D]=ratio(V),ac=analyticCap(V);
 const F=V.map(v=>axisFloor(v,N,D)), E=chooseTriple(V,N,N-A*D,F,ac);
 chk(E,'top cut unavailable '+[V,F,ac]);
 chk(widths(E,F).every(w=>w===0)===(Math.min(...F)>=ac),'analytic-only support tally');
 chk(Math.max(...F)<=ECAP||widths(E,F).every(w=>w===0),'large symbolic floor must be analytic-only');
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

uniformVertexBounds();
const support=domain();
chk(support.length===4827&&support.every(row=>row[0]===41n),'exact p41 fixed support count');
const bare=support.map(row=>row.slice(1).map(Number));
if(mode==='catalog'){
 const rows=support.map(V=>finiteRow(V,firstCount(V))),groups=cutIntoShards(rows),summary=groups.map(x=>shardSummary(rows,x));
 const plan={schema:1,p:41,supportDigest:digest(bare),rows,summary};
 checkRss();
 chk(digest(plan)===PLAN_DIGEST,'frozen p41 plan digest');
 const encoded=JSON.stringify(plan);
 if(process.env.P41_SUMMARY==='1'){
  console.log(JSON.stringify({digest:digest(plan),shaNewline:crypto.createHash('sha256').update(encoded+'\n').digest('hex'),len:encoded.length,supportDigest:plan.supportDigest,summary:plan.summary,totals:[2,3,4,5,6].map(i=>rows.reduce((a,t)=>a+t[i],0)),max:[7,8,9,10,11].map(i=>Math.max(...rows.map(t=>t[i]))),large:rows.filter(t=>t[10]>20000),rss:process.resourceUsage().maxRSS,maxLocalExponent,maxPairProofExponent}));
 }else if(process.env.P41_FRAGMENT){
  const i=Number(process.env.P41_FRAGMENT),width=45000;
  chk(Number.isSafeInteger(i)&&i>=1&&(i-1)*width<encoded.length,'p41 catalog fragment index');
  process.stdout.write((encoded+'\n').slice((i-1)*width,i*width));
 }else console.log(encoded);
}else{
 const fs=require('node:fs'), path=require('node:path');
 const fn=process.env.P41_PLAN||path.join(__dirname,'v2-thirtyfive-fixed-p41-plan.json');
 const stem=fn.endsWith('.json')?fn.slice(0,-5):fn;
 const fragments=[1,2,3,4,5,6,7,8];
 const parts=()=>fragments.filter(i=>fs.existsSync(stem+'.part'+i)).map(i=>fs.readFileSync(stem+'.part'+i,'utf8')).join('');
 const envParts=fragments.map(i=>process.env['P41_PLAN_DATA'+i]||'').join('');
 const plan=JSON.parse(process.env.P41_PLAN_DATA||envParts||(fs.existsSync(fn)?fs.readFileSync(fn,'utf8'):parts()));
 chk(digest(plan)===PLAN_DIGEST,'frozen workspace plan digest');
 chk(plan.schema===1&&plan.p===41&&plan.rows.length===4827&&digest(bare)===plan.supportDigest&&digest(plan.rows.map(row=>row.slice(0,2)))===plan.supportDigest,'literal plan support list');
 const groups=cutIntoShards(plan.rows);
 chk(digest(groups.map(x=>shardSummary(plan.rows,x)))===digest(plan.summary)&&selector<=groups.length,'literal shard boundaries');
 const [a,b]=groups[selector-1],jobs=[];
 const out=support.slice(a,b).map(V=>finiteRow(V,firstCount(V,jobs)));
 chk(digest(out)===digest(plan.rows.slice(a,b))&&jobs.length===plan.summary[selector-1][7],'allocator geometric coverage');
 // Model only the future cache keys. Merge windows by a dense bounded e mask;
 // no second-slot or ray loops, and no coefficient or equality computation.
 const powers=new Map();
 for(const x of jobs){
  const key=Number(x.p),max=plan.summary[selector-1][11];
  let bb=powers.get(key);
  if(!bb){bb=new Uint8Array(max);powers.set(key,bb);}
  chk(x.f0>=1&&x.f1<=bb.length,'allocator power interval');
  bb.fill(1,x.f0,x.f1);
 }
 let candidateKeys=0;
 for(const [p,bb] of powers){
  for(let e=1;e<bb.length;e++)if(bb[e]){
   candidateKeys++;
   // Materialize the local-power cache only, retaining plans and cache with
   // the same caps as production. No Z,T0 or target identity is formed.
   if(hCache.size<10000)loc(BigInt(p),e);
  }
  checkRss();
 }
 const rss=process.resourceUsage().maxRSS, slots=plan.summary[selector-1][8];
 console.log(JSON.stringify({mode,selector,jobs:jobs.length,slots,candidateKeys,cacheEntries:hCache.size,modelMS:milliseconds(),maxLocalExponent,maxPairProofExponent,peakRSSKiB:rss,rssEnvelopeKiB:rss+32768,timeEnvelopeMS:2500+Math.ceil(slots/50)}));
}
