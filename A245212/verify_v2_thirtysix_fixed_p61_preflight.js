'use strict';
// A245212 v2=36: arithmetic-only fixed negative-mixed p=61.
// Nonfixed cases are classified only. This program has no terminal mode.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=4999, maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0],blockArg=argv[2];
if(selector!=='61'||!(argv.length===1||(argv.length===3&&argv[1]==='block'&&/^(?:[1-9]|1[0-3])$/.test(blockArg))))throw Error('scope is arithmetic-only, exactly p61, optional fixed block 1–13');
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
const PIN={"selector":"61","supportCount":982,"lastQ":181,"mixed":{"ordinary":[67,71,73,79,83],"positiveNear":[89],"negativeNear":[],"thresholds":[[67,8,-612],[71,16,-516],[73,16,-468],[79,16,-324],[83,32,-228],[89,128,-84]]},"summary":{"first":42670,"honly":394,"windows":59799,"slots":1366559,"zeroFirst":23,"zeroSlots":73,"maxZBits":2544,"maxPowerBits":27973,"maxPerSupportSlots":4955,"maxPerSupportWindows":159,"maxPairCap":226,"maxSecondCap":356,"maxAxisFloor":194570},"suggested":[{"V":[61,101,1013],"nominal":[204,222000,1088,15348],"gap":"2109413064129349","m":[243,146,14],"F":[243,146,14],"T":54,"caps":[54,54,54],"first":40,"honly":0,"windows":1,"slots":3,"zMax":1993,"powerBits":11952,"pairMax":202,"secondMax":202}],"overForecast":[],"supportDigest":"b1afccfb292198a50b166e15751746ef98e2b1bcc9bc890d962d502f5e80913d","rowDigest":"992e394cc3d94f3802fe9b4e78f1ae1d02db4ea1d65ad7a41d4332ebc6c2fad6","powerMax":1576,"blocks":[{"lo":0,"hi":80,"first":[61,97,101],"last":[61,97,571],"counts":[1637,38,2727,19776],"ceilings":[622,5970,624],"rowDigest":"409ac6f87a7de001e7fec28278724ae025f745ac08a8d1a2080533688e22751a","bytes":18502,"receipt":"48644455aa4235b9dc8abf565857c13d71bdacb53c180303c1c6cf35e26f614d"},{"lo":80,"hi":160,"first":[61,97,577],"last":[61,97,1103],"counts":[5236,45,8035,146473],"ceilings":[1797,19756,3909],"rowDigest":"7be459597f4dcac98b26fb14130bf3497a3111f450d984e93d96abd5bbb4f363","bytes":19201,"receipt":"516314e5e5e3bb41f4a986c2c2207c1068829f25b75efc2ca5c23a6fe234b83c"},{"lo":160,"hi":240,"first":[61,97,1109],"last":[61,97,1697],"counts":[4972,0,6620,302087],"ceilings":[2544,27973,4955],"rowDigest":"bcf4e268daf805a55a2f65cb95a1424597b07e25deb0620a63b3c29bbb29ccfd","bytes":19408,"receipt":"a8bd9446ef7cab33be11bc38c6eb8a1d970acd7294c9197a5d894683b87eff1a"},{"lo":240,"hi":320,"first":[61,97,1699],"last":[61,101,367],"counts":[1961,19,1408,10455],"ceilings":[2204,13218,674],"rowDigest":"f899e50b2382ff13c107dedbd262528136660730b92627d361759d1354a9db23","bytes":18686,"receipt":"5044a1bdd8253224b839db89b0c0a885c643278a450ae4887e2339bb0cae08de"},{"lo":320,"hi":400,"first":[61,101,373],"last":[61,101,883],"counts":[4843,36,7370,176522],"ceilings":[1974,19730,4699],"rowDigest":"c5999349dfbb81fc894164e20b8e14d2ad37e9949edc654ce7f87cea237ab77b","bytes":19164,"receipt":"3113cf8dba9b95a4be9b4b6c58334abdb2f376297009ec46d301a660ebae97ae"},{"lo":400,"hi":480,"first":[61,101,887],"last":[61,103,401],"counts":[2067,19,2323,43933],"ceilings":[1993,13041,4029],"rowDigest":"5e8d9205382568ad2d2500a7dab59a085768143633a38592b2d2ac0b57c51451","bytes":18733,"receipt":"de81558b72720eed8fa86e8b08408c65a240f6aaad9a9d343e432a1152a92441"},{"lo":480,"hi":560,"first":[61,103,409],"last":[61,107,137],"counts":[4355,29,5963,156373],"ceilings":[2109,21080,4669],"rowDigest":"16cfefd809e4fbec48d115897c41e17eacab678de7fb194224b547ae9a0937e5","bytes":19054,"receipt":"d931c05978e8afc3c6e4c1b8f3160c7565bfa12231b7fe0244c4e6597791f81e"},{"lo":560,"hi":640,"first":[61,107,139],"last":[61,107,617],"counts":[3417,39,5104,107414],"ceilings":[1847,18460,4471],"rowDigest":"598111703625102a46e777d694de736a7e302b73b0cb140149b7d34dcaccfe10","bytes":18829,"receipt":"50ec5fec2ae10e4702082c26710d078c16b3236aaa2873270ed23ee6ae3b3b3a"},{"lo":640,"hi":720,"first":[61,107,619],"last":[61,109,541],"counts":[3161,37,4562,86192],"ceilings":[1844,18240,4403],"rowDigest":"c4a6dc4fbd856c36d64af4f228d1c75757cab9ab8b999d7a0ebcfbfd12068a2e","bytes":18769,"receipt":"b6e723bf7c69f43d5d57e19a727c60db87f30c6d94572742052ed203a8c4971c"},{"lo":720,"hi":800,"first":[61,109,547],"last":[61,127,149],"counts":[2913,39,3997,83331],"ceilings":[1814,15021,4406],"rowDigest":"93467fefe73726971fdabcc28b76b02414836ad46c030ca07d7451eef4a26080","bytes":18785,"receipt":"8e1f95a47c0547427b25fbc817a9d9da696394d235b81dd7e9b215b39f080e06"},{"lo":800,"hi":880,"first":[61,127,151],"last":[61,137,223],"counts":[3136,46,4730,82267],"ceilings":[1754,13440,4186],"rowDigest":"2afc08414911ae9b3e1e0b5ba714221efe7e740eb57e3327f92b2a2c8d685c92","bytes":18749,"receipt":"12a0b6b3b4c94ab39a81c0830fbc10a78770e67248e8d1d11d5353a60f4ef833"},{"lo":880,"hi":960,"first":[61,137,227],"last":[61,157,223],"counts":[3667,43,5200,105224],"ceilings":[1765,12648,4036],"rowDigest":"773eef08e79dd6866ff5a46c97ccdd121e2a3573fdc511382bfb88e8f1f4360c","bytes":18909,"receipt":"72e0396a2291cbd855622afe9f5b849b6a9a935784815f58e721a5f457db2593"},{"lo":960,"hi":982,"first":[61,163,167],"last":[61,179,181],"counts":[1305,4,1760,46512],"ceilings":[1654,11504,3971],"rowDigest":"4d3ec024cd6030f91518ce070067d69ccd65b1ebd7b46ccb7dd52e01067f2ea7","bytes":5427,"receipt":"6e35802f324a777dd7bca8cabc4223d8e5f06e94a00429989404bdea8f1d5004"}]};
const budget=PIN.summary;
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

check(10n*G<361n*t&&361n*61n**3n<400n*60n**3n&&61n**3n<2n*60n**3n,'fresh A=37 H and sigma coefficient bounds');
const p=BigInt(selector), raw=rawSupports(p), nominal=supports(p);
check(JSON.stringify(raw.fix)===JSON.stringify(nominal.map(r=>r.V.map(num))),'independent raw support mismatch');
check(nominal.length===982&&raw.positive.join(',')==='67,71,73,79,83,89'&&raw.negativeNear.length===0&&nominalPositive.join(',')===raw.positive.join(','),'exact mixed support census');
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
check(ordinary.join(',')==='67,71,73,79,83'&&positiveNear.join(',')==='89','exact disjoint residual classes');
const local=nominal.map(plan);
const total=k=>local.reduce((s,r)=>{const z=s+r[k];check(Number.isSafeInteger(z),'exact aggregate count');return z;},0);
const maxRow=k=>Math.max(...local.map(r=>r[k]));
const summary={first:total('first'),honly:total('honly'),windows:total('windows'),slots:total('slots'),zeroFirst:local.filter(r=>r.first===0).length,zeroSlots:local.filter(r=>r.slots===0).length,maxZBits:maxRow('zMax'),maxPowerBits:maxRow('powerBits'),maxPerSupportSlots:maxRow('slots'),maxPerSupportWindows:maxRow('windows'),maxPairCap:maxRow('pairMax'),maxSecondCap:maxRow('secondMax'),maxAxisFloor:Math.max(...local.flatMap(r=>r.F))};
const hash=lines=>crypto.createHash('sha256').update(lines.map(s=>s+'\n').join('')).digest('hex');
const rowDigest=hash(local.map(r=>JSON.stringify(r))),supportDigest=hash(raw.fix.map(v=>v.join(',')));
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
const out={selector,supportCount:raw.fix.length,lastQ:raw.lastQ,mixed,summary,suggested,overForecast,supportDigest,rowDigest,powerMax:num(powerMax),blocks};
check(raw.lastQ===181,'historical largest second base');
check(JSON.stringify(out)===JSON.stringify(PIN),'frozen summary, ordered rows and every review block hash');
guard();
if(blockArg){
 const b=Number(blockArg),pinned=blocks[b-1];
 check(!!pinned,'block beyond exact selector extent');
 const {bytes,receipt,...item}=pinned;
 console.log(JSON.stringify({selector,block:b,item,rows:blockRows[b-1]}));
}else console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
