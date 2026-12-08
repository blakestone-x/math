'use strict';
// A35 fixed intermediate p=71 and p=73; p=79 is a separate immutable pilot.
const A=36n,T=1n<<A,G=(A-1n)*T+1n,J=T-1n;
const SMAX=4999, ECAP=20000, selector=Number(process.argv[2]);
if(process.argv.length!==3||![71,73].includes(selector))throw Error('usage: node checker.js 71|73');
const crypto=require('node:crypto');
const digest=x=>crypto.createHash('sha256').update(JSON.stringify(x)).digest('hex');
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
 const lo=[71n,73n,79n], bad=[67n,71n,73n];
 const i=ps.indexOf(71);
 chk(ps.slice(i-1,i+3).join(',')==='67,71,73,79','consecutive threshold primes');
 const pass=vertexGaps(lo), fail=vertexGaps(bad);
 chk(pass.map(String).join(',')==='35425646168735997,3398521720319397,4197179478944871,6349061173455117','vertex threshold');
 chk(fail.map(String).join(',')==='22309022205622773,-2406075040365975,-930805313798115,-254193345855729','preceding vertex obstruction');
 const v=71n;
 chk(G*10n<351n*T,'alpha bound');
 chk(351n*v**3n<400n*(v-1n)**3n&&v**3n<2n*(v-1n)**3n,'upper coeffs');
 chk(3n*(40n+2n*(v-1n))<8n*(v-1n),'reciprocal error constant');
 console.log(JSON.stringify({threshold:71,pass:pass.map(String),preceding:67,fail:fail.map(String)}));
}
function domain(){const rows=[];
 for(const p0 of [selector]){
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
 const e=index(m-1n), r=N%( (v-1n)*g );
 chk(r>0n,'axis rational pole parity');
 return m<BigInt(bits(N))&&v**m*r<N?e:index(m);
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
// Literal columns established by the pinned bounds-only preflight.
const budgetMap={
 71:[71,390,797,12082,1783,9,51,1,1726,67,14809,193,26275,738712,179,202,8902,486,7570],
 73:[73,318,607,26320,1678,13,50,1,3760,63,11656,163,20941,557763,181,199,7241,458,7500],
};
const outcomeMap={
 "71": [
  "f38903b3f2fb0c274530e207e402d66f96f3bf660a7468c3fbb5506bfa17f9a9",
  "4d067f5048bc1575215515ac9256fce66eae533ae5f489ea3e546b9bcad87b5f",
  [
   26275,
   738712,
   0,
   342888,
   378848,
   210,
   2102,
   14664,
   0,
   1649,
   8229
  ]
 ],
 "73": [
  "c06715b44928a67d3639800f065ac5d9b5f277f8da008a418e809121c6fa1432",
  "b8157fb76493a1ec428424ff4030a64b586559cb8fc110099256a1fc02301756",
  [
   20941,
   557763,
   0,
   265897,
   288214,
   68,
   408,
   3176,
   0,
   1551,
   7286
  ]
 ]
};
const observed=outcomeMap[selector];
const E0=budgetMap[selector];
const GUARD={supports:E0[1],first:E0[10],cut:E0[11],windows:E0[12],slots:E0[13],zBits:E0[4],maxBase:E0[2],maxK:E0[14],maxFirst:E0[9],oneSupportSlots:E0[18],powerBits:E0[4]*bits(BigInt(E0[2])),rss:150*1024};
const plan=[],runs=[];
const guardTotals={first:0,cut:0,windows:0,slots:0};
function rss(){chk(process.resourceUsage().maxRSS<=GUARD.rss,'RSS cap exceeded');}
function firstCount(V){
 const [N,D]=ratio(V),ac=analyticCap(V);
 const F=V.map(v=>axisFloor(v,N,D)), E=chooseTriple(V,N,N-A*D,F,ac);
 chk(E,'top cut unavailable '+[V,F,ac]);
 chk(widths(E,F).every(w=>w===0)===(Math.min(...F)>=ac),'analytic-only support tally');
 const tier={support:V.map(Number),empty:Math.min(...F)>=ac, first:0, windows:0, slots:0};
 runs.push(tier);
 const m={maxR:Number(V[2]),maxAxisPowerBits:Math.max(...V.map((v,i)=>bits(v)*F[i])),maxTerminalBits:0,analyticTopOnly:Math.min(...F)>=ac?1:0,maxAc:ac,minFloor:Math.min(...F),maxFloor:Math.max(...F),maxFirst:Math.max(...E),first:0,cut:0,pairWindows:0,pairVolume:0,maxPair:0,maxPairWidth:0,harmonicBeats:0,maxBits:0};
 for(let i=0;i<3;i++)for(let e=F[i];e<E[i];e++){
  m.first++;tier.first++;chk(++guardTotals.first<=GUARD.first&&e<GUARD.maxFirst,'first slot guard');rss();
  const w=[0,1,2].filter(j=>j!==i),Z=w.map(j=>V[j]),U=w.map(j=>j<i?Math.max(F[j],E[j]):F[j]);
  const [h,s,u]=loc(V[i],e),X=G*h*prod(Z),Y=T*u*prod(Z.map(v=>v-1n)),g=X-A*Y;
  chk(g>0n,'first floor failed');
  const hz=Z.map((v,j)=>loc(v,U[j]));
  if(G*h*hz[0][0]*hz[1][0]>=A*T*u*hz[0][2]*hz[1][2]){m.cut++;chk(++guardTotals.cut<=GUARD.cut,'first cut guard');continue;}
  const k=pairExactCap(Z,G*h,J*s,T*u),K=pairCap(Z,X,g,U,k);
  if(K[0]!==k||K[1]!==k)m.harmonicBeats++;
  const widths0=widths(K,U),v=widths0[0]+widths0[1];
  m.pairVolume+=v;m.pairWindows+=widths0.filter(x=>x>0).length;
  chk(Math.max(...K)<=GUARD.maxK&&(tier.slots+=v)<=GUARD.oneSupportSlots,'pair cap guard');
  m.maxPair=Math.max(m.maxPair,...K);
  m.maxPairWidth=Math.max(m.maxPairWidth,v);
  m.maxBits=Math.max(m.maxBits,bits(h));
  for(let j=0;j<2;j++)if(widths0[j]>0){
   const f=K[j]-1,v=Z[1-j],p=Z[j];
   // Plan this disjoint second window before entering any terminal loops.
   const b=bits(G)+bits(h+s)+(f*bits(p)+1)+bits(BigInt(f+2))+bits(v)+2;
   m.maxTerminalBits=Math.max(m.maxTerminalBits,b);
   chk(++guardTotals.windows<=GUARD.windows&&(guardTotals.slots+=widths0[j])<=GUARD.slots&&b<=GUARD.zBits,'second-stage guard');
   tier.windows++;
   plan.push({tier,f0:U[j],f1:K[j],p,v,dFloor:j===1?Math.max(U[0],K[0]):U[1],H:G*h,S:J*s,D:T*u,zBits:b});
  }
 }
 return m;
}

uniformVertexBounds();
const rows=domain();
chk(rows.length===GUARD.supports&&rows.every(V=>V[0]===BigInt(selector)&&V[2]<=BigInt(GUARD.maxBase)),'pilot support guard');
const ms=rows.map(firstCount),totals={};
for(const k of Object.keys(ms[0])){
 if(k.startsWith('max'))totals[k]=Math.max(...ms.map(x=>x[k]));
 else if(k.startsWith('min'))totals[k]=Math.min(...ms.map(x=>x[k]));
 else totals[k]=ms.reduce((v,x)=>v+x[k],0);
}
const budget={p:selector,triples:rows.length,...totals,maxTripleVolume:Math.max(...ms.map(x=>x.pairVolume))};
chk(JSON.stringify(Object.values(budget))===JSON.stringify(E0),'frozen high-band preflight mismatch');
chk(JSON.stringify(Object.values(guardTotals))===JSON.stringify([GUARD.first,GUARD.cut,GUARD.windows,GUARD.slots]),'preflight guard equality');
const planDigest=digest(runs.map(x=>[...x.support,Number(x.empty),x.first,x.windows,x.slots]));
chk(planDigest===observed[0],'literal selector plan digest');
console.log(JSON.stringify({phase:'plan',budget,planDigest}));
if(process.env.BOUNDS_ONLY==='1')process.exit(0);

function abs(x){return x<0n?-x:x;}
function stats(){return{windows:0,slots:0,zero:0,sign:0,mod:0,belowFloor:0,exponentBits:0,powerDivisibility:0,terminalEqualityTests:0,maxZBits:0,maxPowerBits:0};}
const total=stats(), per=runs.map(x=>({support:x.support,analyticEmpty:x.empty,counts:stats()}));
for(const job of plan){
 const {tier,f0,f1,p,v,dFloor,H,S,D,zBits}=job;
 const row=per[runs.indexOf(tier)].counts;
 function bump(k){total[k]++;row[k]++;}
 function max(k,x){total[k]=Math.max(total[k],x);row[k]=Math.max(row[k],x);}
 rss();bump('windows');chk(total.windows<=GUARD.windows&&row.windows<=tier.windows,'entered second window cap');
 for(let f=f0;f<f1;f++){
  bump('slots');chk(total.slots<=GUARD.slots&&row.slots<=tier.slots&&f<GUARD.maxK,'entered second slot cap');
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
chk(resultDigest===observed[1]&&JSON.stringify(Object.values(total))===JSON.stringify(observed[2]),'literal support and aggregate counters');
rss();
console.log(JSON.stringify({phase:'excluded',p:selector,supports:per.length,analyticEmpty:per.filter(x=>x.analyticEmpty).map(x=>x.support),totals:total,planDigest,resultDigest,rssKiB:process.resourceUsage().maxRSS}));
