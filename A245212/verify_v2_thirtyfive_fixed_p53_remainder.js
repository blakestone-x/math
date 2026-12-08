'use strict';
// A35: exact fixed p=53 shards 1–12; shard 13 is frozen separately.
const A=36n,T=1n<<A,G=(A-1n)*T+1n,J=T-1n;
const PR=[53], SMAX=4999, ECAP=20000, SYMBOLIC_FLOOR_CAP=1000000n;
const selector=Number(process.argv[2]);
if(process.argv.length!==3||!Number.isSafeInteger(selector)||selector<1||selector>12)throw Error('only p53 fixed shards 1 through 12');
const crypto=require('node:crypto');
const digest=x=>crypto.createHash('sha256').update(JSON.stringify(x)).digest('hex');
const RSS_CAP=150*1024, MAX_WINDOWS=12000, MAX_SLOTS=300000, MAX_SUPPORTS=176;
const start=process.hrtime.bigint();
const PLAN_DIGEST='03f816e5a20b3ae0a7bae91ab0f4d9970d2c308aa9ae4abecd71bc9308088f34';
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
function bits(x){return x.toString(2).length;}
function loc(p,e){
 chk(e>=1&&e<=ECAP,'loc exponent cap');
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
 const mins=[[53,113,127]], exact=[["102142637350159329","5745841605259263","44351069245994043","48090645731012193"]];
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
 chk(r>0n&&m<=SYMBOLIC_FLOOR_CAP,'axis symbolic floor/pole guard');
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
 chk(z<=BigInt(ECAP),'pair pole envelope');
 for(let a=z,x=q**(a+1n);a<=BigInt(ECAP);a++,x*=q)
  if(x>C*(a+1n))return index(a);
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
   jobs.push({tier,f0:U[j],f1:K[j],p,v,dFloor:j===1?Math.max(U[0],K[0]):U[1],H:G*h,S:J*s,D:T*u,zBits:b});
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

const resultMap={
 "1": [
  "a7800907ef8c466ad8e05954da0646e47716134d1a95a1bf88ef5996d1242620",
  [
   11186,
   235895,
   0,
   109532,
   125184,
   45,
   143,
   990,
   1,
   1205,
   5116
  ]
 ],
 "2": [
  "673271866d5f07d4cb4108ac2f140f59c5300e4de4bf11f15ac602971d308af3",
  [
   7370,
   294471,
   0,
   136747,
   156176,
   16,
   203,
   1329,
   0,
   1665,
   8437
  ]
 ],
 "3": [
  "52dd5d25d0c53ca5334de4d5ae664a72d0246b444f65484c98e55d83bda8cff1",
  [
   6370,
   293262,
   0,
   100806,
   189762,
   18,
   270,
   2406,
   0,
   1916,
   8826
  ]
 ],
 "4": [
  "4ca93591980b4a40fc87f959faffbb0458d07270b968146d80b0d27a6a53d33e",
  [
   4883,
   292817,
   0,
   67254,
   222074,
   5,
   401,
   3083,
   0,
   2250,
   8736
  ]
 ],
 "5": [
  "924feb6fdf474dfb1534ea7ea5223a60e4a488af12362b0ce686bebc6135b885",
  [
   4335,
   295796,
   0,
   43392,
   248509,
   5,
   746,
   3144,
   0,
   2279,
   11771
  ]
 ],
 "6": [
  "f106d4325632513182f658b6651d32a8638cf2670413d79697f623f5d2a642b2",
  [
   4094,
   297275,
   0,
   34445,
   258473,
   1,
   772,
   3584,
   0,
   2486,
   12884
  ]
 ],
 "7": [
  "b5a13798afedb6b7e1a8f7e76138f26205e8a23259c03e1af6448e40c851dccf",
  [
   2854,
   111125,
   0,
   31843,
   77748,
   5,
   685,
   844,
   0,
   2538,
   13770
  ]
 ],
 "8": [
  "8445929d92a6cab0b3322b9fa88dc430ea90642b2ad5fe015ec57a45f9c25618",
  [
   9533,
   298275,
   0,
   121809,
   174187,
   29,
   313,
   1937,
   0,
   2000,
   10001
  ]
 ],
 "9": [
  "535f2a9b1990272b17eff5b3d77783494f06a2abd8e20749218bf1a220cc6147",
  [
   8510,
   296750,
   0,
   123901,
   170798,
   25,
   317,
   1709,
   0,
   1968,
   8993
  ]
 ],
 "10": [
  "e326dc482d564e188822c095a080cf38dbba4cb34eb8ea2698a123624d402a0d",
  [
   8905,
   299945,
   0,
   129769,
   168022,
   19,
   316,
   1819,
   0,
   1892,
   8455
  ]
 ],
 "11": [
  "6b16881c47985531c591a4ce689ec693a19f8ee6687f3d3a06c34608ab8e28c2",
  [
   9908,
   296272,
   0,
   132399,
   161841,
   17,
   283,
   1732,
   0,
   1828,
   8867
  ]
 ],
 "12": [
  "473764123fecdb8fbcb3d6b5efe9346f123c1db70a0c3d90bad2883529ad6bbd",
  [
   8202,
   295738,
   0,
   136606,
   157075,
   19,
   254,
   1784,
   0,
   1771,
   6989
  ]
 ]
};
const plan=[],runs=[],sums={first:0,cut:0,slots:0};
function rss(){checkRss();}

uniformVertexBounds();
const support=domain(), bare=support.map(row=>row.slice(1).map(Number));
chk(support.length===1174&&support.every(row=>row[0]===53n),'p53 exact symbolic catalog size');
const fs=require('node:fs'), path=require('node:path');
const fn=process.env.P53_PLAN||path.join(__dirname,'v2-thirtyfive-fixed-p53-plan.json');
const stem=fn.endsWith('.json')?fn.slice(0,-5):fn;
const parts=()=>fs.readFileSync(stem+'.part1','utf8')+fs.readFileSync(stem+'.part2','utf8');
const packed=JSON.parse(process.env.P53_PLAN_DATA||(fs.existsSync(fn)?fs.readFileSync(fn,'utf8'):parts()));
chk(digest(packed)===PLAN_DIGEST,'frozen p53 packed plan');
chk(packed.schema===1&&packed.p===53&&packed.rows.length===1174&&digest(bare)===packed.supportDigest&&digest(packed.rows.map(row=>row.slice(0,2)))===packed.supportDigest,'literal ordered support list');
const groups=cutIntoShards(packed.rows);
chk(digest(groups.map(x=>shardSummary(packed.rows,x)))===digest(packed.summary)&&selector<=groups.length,'literal disjoint bounds');
const [a,b]=groups[selector-1], R=packed.rows.slice(a,b);
const S0=packed.summary[selector-1];
chk(a===S0[0]&&b===S0[1]&&a>=0&&b<=1159&&b>a&&JSON.stringify([R[0].slice(0,2),R.at(-1).slice(0,2)])===JSON.stringify(S0.slice(2,4)),'predeclared disjoint selected endpoints');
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
console.log(JSON.stringify({phase:'plan',p:53,selector,a,b,supports:b-a,analyticOnly:S0[4],...sums,windows:plan.length,planDigest}));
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
  chk(d>=1n&&d*BigInt(bits(v))<=BigInt(GUARD.powerBits),'power construction cap');
  const Y=v**d, by=bits(Y);
  chk(by<=GUARD.powerBits,'computed power bit cap');max('maxPowerBits',by);
  if(z%Y!==0n){bump('powerDivisibility');continue;}
  bump('terminalEqualityTests');chk(total.terminalEqualityTests<=GUARD.slots,'equality-call guard');
  const Hloc=(v*B*Y-(v*Y-1n)/w)/w, Sloc=(v*Y-1n)/w;
  const identity=(v*Y-1n)*Z===w*B*Y*T0;
  const direct=H2*Hloc+S2*Sloc===A*D2*B*Y;
  chk(identity===direct,'terminal formula cross-check');
  chk(!direct,'A245212 witness '+[tier.support,f,v,d].join(','));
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
rss();
console.log(JSON.stringify({phase:'excluded',p:53,selector,supports:per.length,analyticEmpty:per.filter(x=>x.analyticEmpty).map(x=>x.support),totals:total,planDigest,resultDigest,rssKiB:process.resourceUsage().maxRSS}));
