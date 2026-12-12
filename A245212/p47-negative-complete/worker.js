'use strict';
// Exact p47 fixed and negative173 remainder worker. No pilot or positive family.
const BRANCHES={
 fixed:{count:103,bytes:29406,sha:'60cd7d4e49797ee2aeb226e8d362c5b996c3cb9c0cd3fd7419df56eacbd7d4a8',cut:405,pilot:[47,179,3163]},
 negative173:{count:81,bytes:23016,sha:'20d09c4fa1648311e9761c0962423e522a10935f2b9597bcc7fb9b48e25db0eb',cut:1036,pilot:[47,173,8647]}
};
const kind=process.argv[2],BR=BRANCHES[kind];
if(!BR)throw Error('only p47 fixed or negative173');
const SEL_COUNT=BR.count,SEL_BYTES=BR.bytes,SEL_SHA=BR.sha,ROW_CAP=80;
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=10455, maxExponent=20000n;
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
 check(e+1n<maxExponent,'inclusive local prime-power guard before multiplication');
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
function rawNominalBound(V){
 const [p,q,r]=V,w=p-1n;
 check(p===47n&&(q===173n)===(kind==='negative173')&&p<q&&q<r&&r<=10455n&&V.every(v=>v>2n&&sieve[num(v)]===0),'exact authorized ordered primes');
 const B=A*w,delta=p-A,D=delta*q-B,N=B*(q-1n);
 check(delta>=4n&&D>0n&&p*(B+1n)<delta*t,'negative mixed nominal condition');
 check(delta*q<2n*(B+1n)&&B*(2n*q-1n)>=delta*q*q,'nominal ordered second bound');
 const theH=G*p*q, norm=A*t*w*(q-1n),d=t*D-p*q,R=(N-1n)/D;
 check(theH<norm&&theH*q>norm*(q-1n)&&theH*r>norm*(r-1n),'raw three strict support tests');
 check(d>0n&&d===norm-theH&&(N+1n)*p*q<t*D&&(N*t-1n)/d===N/D,'nominal last floor');
 const slack=N-D*r;
 check(R<=10455n&&(R>=5000n)===(q===173n)&&r<=R&&slack>0n&&vertexGaps(V).every(x=>x>0n),'fixed scope and four strict vertices');
 return {V,D,N,R,slack};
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



const fs=require('node:fs');
const argv=process.argv.slice(3),[mode,id0,manifestFile,expectedModel]=argv,id=Number(id0);
check((mode==='model'&&argv.length===3||mode==='exact'&&argv.length===4&&/^[a-f0-9]{64}$/.test(expectedModel))&&/^[1-9]\d{0,2}$/.test(id0)&&id<=SEL_COUNT,'one immutable selector');
const sha=x=>crypto.createHash('sha256').update(x).digest('hex');
const bsize=fs.statSync(manifestFile).size;
check(bsize===SEL_BYTES,'manifest size');
const manifest=fs.readFileSync(manifestFile);
check(manifest.length===SEL_BYTES&&sha(manifest)===SEL_SHA,'immutable whole selector manifest');
const all=manifest.toString('ascii').trimEnd().split('\n').map(JSON.parse), packetPlan=all[id-1];
check(all.length===SEL_COUNT&&packetPlan.id===id&&packetPlan.rows>0&&packetPlan.rows<=ROW_CAP&&0<=packetPlan.slots&&packetPlan.slots<=55000&&0<packetPlan.bytes&&packetPlan.bytes<=60000,'selector guard shape');
if(mode==='exact')check(packetPlan.slots>0,'zero-slot packets are analytic only');
const buf=Buffer.alloc(packetPlan.bytes+1);
let used=0,read;
while((read=fs.readSync(0,buf,used,buf.length-used,null))>0){
 used+=read;check(used<=packetPlan.bytes,'packet byte limit');guard();
}
const data=buf.subarray(0,used);
check(used===packetPlan.bytes&&sha(data)===packetPlan.packetSHA&&data[used-1]===10,'immutable full owner packet before arithmetic');
const rawRows=data.toString('ascii').slice(0,-1).split('\n');
check(rawRows.length===packetPlan.rows,'exact packet row count');
function attachModel(model){
 const modelDigest=sha(JSON.stringify(model)+'\n');
 guard();
 if(mode==='model'){
  console.log(JSON.stringify({model,modelDigest,terminalTests:0,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
  process.exit(0);
 }
 check(modelDigest===expectedModel,'guarded exact model recovery matches separately executed digest');
 return modelDigest;
}
let outBytes=0;
function stdout(row){
 const line=JSON.stringify(row)+'\n';
 outBytes+=line.length; check(outBytes<=2000000,'bounded receipt stdout');
 fs.writeSync(1,line);
}

const GATES=['oneZero','oppositeSign','shiftTooSmall','outsideOwner','valuationBit','notDivisible','different'];
const zero=()=>Object.fromEntries(GATES.map(k=>[k,0]));
function own(row,Bd,ordinal){
 const windowsData=[];
 const {V,N:N0,D:D0,R,slack}=row;
 const W=V.map(v=>v-1n),N=G*V.reduce((x,v)=>x*v,1n),g=t*slack+V.reduce((x,v)=>x*v,1n);
 check(g===N-A*t*W.reduce((x,v)=>x*v,1n),'native and symbolic gap');
 const axes=V.map(v=>axis(v,N,g,true)),F=axes.map(x=>x[1]),T=prefixTop(V);
 const caps=pickCut(W,N,g,F,T,12n);
 let first=0n,honly=0n,windows=0n,slots=0n,zMax=0n,powerBits=0n,pairMax=0n,secondMax=0n;
 for(let i=0;i<3;i++){
  const ji=[0,1,2].filter(j=>j!==i),Q=ji.map(j=>V[j]);
  const minSecond=ji.map(j=>j<i?max(F[j],caps[j]):F[j]);
  for(let e=F[i];e<caps[i];e++){
   guard();first++;
   check(first<=BigInt(Bd.first),'frozen per-support first quota');
   const [h,s,u]=loc(V[i],e),H=G*h,S=J*s,Den=t*u;
   const [h0,s0,u0]=loc(Q[0],minSecond[0]),[h1,s1,u1]=loc(Q[1],minSecond[1]);
   if(H*h0*h1>=A*Den*u0*u1){honly++;check(honly<=BigInt(Bd.honly),'frozen H-only quota');continue;}
   const ww=Q.map(q=>q-1n),N2=H*Q[0]*Q[1],gap=N2-A*Den*ww[0]*ww[1];
   check(gap>0n,'first-axis necessary condition on retained window');
   const base=pairCut(Q,H,S,Den);pairMax=max(pairMax,base);
   check(pairMax<=BigInt(Bd.pairMax),'frozen pair cap');
   const pairFloors=Q.map((v,j)=>H*[h0,h1][j]>S*[s0,s1][j]*ww[1-j]?max(minSecond[j],axis(v,N2,gap)[1]):minSecond[j]);
   const pairCaps=pickCut(ww,N2,gap,pairFloors,base,16n);
   for(let j=0;j<2;j++){
    const count=max(0n,pairCaps[j]-pairFloors[j]);
    if(count===0n)continue;
    const k=1-j,end=pairCaps[j]-1n;
    windows++;slots+=count;secondMax=max(secondMax,pairCaps[j]);
    const qp=bits(Q[j]),upper=bits(2n*max(ww[k]*S,H*(end+1n)))+end*qp;
    zMax=max(zMax,upper);powerBits=max(powerBits,(upper-1n)*bits(Q[k]));
    const powerBound=(upper-1n)*bits(Q[k]);
    check(upper-1n<maxExponent&&windows<=BigInt(Bd.windows)&&slots<=BigInt(Bd.slots)&&upper<=BigInt(Bd.zMax)&&powerBound<=BigInt(Bd.powerBits)&&pairCaps[j]<=BigInt(Bd.secondMax),'frozen window/slot/bit/exponent quota');
    const lastFloor=k<j?max(pairFloors[k],pairCaps[k]):pairFloors[k];
    const owner=[i,e,ji[j],Q[j],pairFloors[j],pairCaps[j],ji[k],Q[k],lastFloor,upper,powerBound].map(x=>num(BigInt(x)));
    windowsData.push({owner,i,e,j,k,Q,H,S,Den,Bd,lo:pairFloors[j],hi:pairCaps[j],upper,powerBound,lastFloor,ordinal});
   }
  }
 }
 const bounds={V:V.map(num),nominal:[D0,N0,R,slack].map(num),gap:String(g),m:axes.map(x=>num(x[0])),F:F.map(num),T:num(T),caps:caps.map(num),
  first:num(first),honly:num(honly),windows:num(windows),slots:num(slots),zMax:num(zMax),powerBits:num(powerBits),pairMax:num(pairMax),secondMax:num(secondMax)};
 check(JSON.stringify(bounds)===JSON.stringify(Bd),'frozen exact plan row discrepancy');
 return windowsData;
}

check(10n*G<361n*t&&361n*47n**3n<400n*46n**3n&&47n**3n<2n*46n**3n,'fresh A=37 coefficient bounds');
const ords=Array.from({length:packetPlan.range[1]-packetPlan.range[0]},(_,i)=>packetPlan.range[0]+i).filter(i=>i!==BR.cut);
check(packetPlan.q===0&&ords.length===packetPlan.rows&&packetPlan.omitted.join(',')===(packetPlan.range[0]<=BR.cut&&BR.cut<packetPlan.range[1]?String(BR.cut):''),'exact ordinal pilot omission');
const jobs=[],ownerHash=crypto.createHash('sha256'),groupsHash=crypto.createHash('sha256');
let previous=[0,0],planSlots=0,maxZ=0,maxPower=0,first=0,hOnly=0;
for(let p0=0;p0<rawRows.length;p0++){
 guard();
 const Bd=JSON.parse(rawRows[p0]),[p,q,r]=Bd.V,ord=ords[p0];
 check(ord!==BR.cut&&p===47&&(q===173)===(kind==='negative173')&&!BR.pilot.every((x,i)=>x===Bd.V[i])&&p<q&&q<r&&(q>previous[0]||q===previous[0]&&r>previous[1]),'physical authorized scope/order before support work');
 if(!p0)check(Bd.V.join(',')===packetPlan.first.join(','),'exact first supported triple');
 if(p0+1===rawRows.length)check(Bd.V.join(',')===packetPlan.last.join(','),'exact last supported triple');
 previous=[q,r];
 const wd=own(rawNominalBound(Bd.V.map(BigInt)),Bd,ord);
 const local=crypto.createHash('sha256');
 for(const w of wd){
  const line=[ord,p,q,r,...w.owner].join(',')+'\n';
  ownerHash.update(line);local.update(line);jobs.push(w);
 }
 groupsHash.update([ord,p,q,r,Bd.slots,wd.length,local.digest('hex')].join(',')+'\n');
 planSlots+=Bd.slots;first+=Bd.first;hOnly+=Bd.honly;
 maxZ=Math.max(maxZ,Bd.zMax);maxPower=Math.max(maxPower,Bd.powerBits);
 check(planSlots<=packetPlan.slots&&jobs.length<=packetPlan.windows,'live owner totals before exact');
}
check(planSlots===packetPlan.slots&&jobs.length===packetPlan.windows&&maxZ===packetPlan.maxZBits&&maxPower===packetPlan.maxPowerBits&&Math.max(0,maxZ-1)===packetPlan.maxKnownLastExponent,'exact immutable owner totals');
const model={branch:kind,selector:id,packetPlan,first,hOnly,ownSlots:planSlots,ownWindows:jobs.length,
 maxFixedExponent:num(powerMax),ownerDigest:ownerHash.digest('hex'),supportOwnerDigest:groupsHash.digest('hex')};
const modelDigest=attachModel(model);
let slots=0,comparisons=0,peakZ=0,peakPow=0;
const gates=zero(),rayHash=crypto.createHash('sha256'),groupRays=crypto.createHash('sha256'),resHash=crypto.createHash('sha256');
let priorOrd=-1,localHash=null,localSlots=0,localGates=null;
function closeLocal(){
 if(localHash!==null)groupRays.update(JSON.stringify([priorOrd,localSlots,localGates,localHash.digest('hex')])+'\n');
}
for(const x of jobs){
 guard();
 const {i,e,j,k,Q,H,S,Den,Bd,lo,hi,upper,powerBound,lastFloor,ordinal,owner}=x;
 if(priorOrd!==ordinal){
  closeLocal();priorOrd=ordinal;localHash=crypto.createHash('sha256');localSlots=0;localGates=zero();
 }
 const u=Q[j],v=Q[k],w=v-1n;
 for(let f=lo;f<hi;f++){
  guard();slots++;localSlots++;
  check(slots<=planSlots&&localSlots<=Bd.slots,'live terminal slot guard');
  const [hs,ss,us]=loc(u,f),P=H*hs,Q0=S*ss,W=A*Den*us;
  const Z=w*Q0-P,T=W*w-v*P,zb=Z===0n?0n:bits(Z<0n?-Z:Z);
  check(zb<=upper&&zb<=BigInt(maxZ)&&!(Z===0n&&T===0n),'bounded nonresonant ray coefficients');
  peakZ=Math.max(peakZ,num(zb));
  let B=0n,gate,a='',b='';
  if(Z===0n||T===0n)gate='oneZero';
  else if((Z>0n)!==(T>0n))gate='oppositeSign';
  else {
   B=(v*Z)/(w*T);
   if(B<2n)gate='shiftTooSmall';
   else if(B-1n<lastFloor)gate='outsideOwner';
   else if(B-1n>=zb)gate='valuationBit';
   else {
    check(B<maxExponent&&B<=upper&&B-1n<=BigInt(packetPlan.maxKnownLastExponent),'strict actual last exponent and live forecast cap');
    const Y=pow(v,B-1n),yb=bits(Y);
    check(yb<=powerBound&&yb<=BigInt(maxPower),'per-window and selector last power bits');
    peakPow=Math.max(peakPow,num(yb));
    if(Z%Y!==0n)gate='notDivisible';
    else {
     const [ht,st,ut]=loc(v,B-1n),direct=P*ht+Q0*st-W*ut,scaled=(v*Y-1n)*Z-w*B*Y*T;
     const E=[0,0,0];E[i]=num(e);E[owner[2]]=num(f);E[owner[6]]=num(B-1n);
     const exact=[...Bd.V,...E,String(direct),String(scaled),num(v)];
     stdout({residual:exact});resHash.update(JSON.stringify(exact)+'\n');comparisons++;
     check(w*w*direct===scaled,'inconsistent signed residuals '+JSON.stringify(exact));
     check(direct!==0n,'exact possible witness '+JSON.stringify(exact));
     a=String(direct);b=String(scaled);gate='different';
    }
   }
  }
  gates[gate]++;localGates[gate]++;
  const line=[ordinal,i,e,j,u,f,v,Z,T,B,gate,a,b].join(',')+'\n';
  rayHash.update(line);localHash.update(line);
 }
}
closeLocal();
check(slots===planSlots&&Object.values(gates).reduce((a,b)=>a+b,0)===slots&&comparisons===gates.different,'full exact disjoint fixed gate accounting');
const receipt={model,modelDigest,slots,gates,comparisons,peakZ,peakPow,actualExponent:num(powerMax),
 rayDigest:rayHash.digest('hex'),nonemptySupportRayDigest:groupRays.digest('hex'),exactResidualDigest:resHash.digest('hex')};
const receiptDigest=sha(JSON.stringify(receipt)+'\n');
guard();stdout({...receipt,receiptDigest,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started});
