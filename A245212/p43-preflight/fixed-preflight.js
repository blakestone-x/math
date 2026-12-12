'use strict';
// A245212 v2=36: p43 arithmetic on fixed and separately negative-near q263,269,271.
// Nonfixed cases are classified only. This program has no terminal mode.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=16964, maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0],blockArg=argv[2];
if(!['fixed','negative263','negative269','negative271'].includes(selector)||!(argv.length===1||(argv.length===3&&argv[1]==='block'&&/^(?:[1-9]|[1-4][0-9])$/.test(blockArg))))throw Error('arithmetic-only p47 fixed or negative173 with optional block');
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
 const negativeBands=[];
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
  check(R<=16964n&&(R>=5000n)===[263n,269n,271n].includes(q),'exact finite near classification');
  const baseIndex=ans.length;
  for(const r of primes){
   if(r<=q)continue;
   if(r>R)break;
   const slack=N-D*r;
   check(slack>0n,'strict nominal gap');
   ans.push({V:[p,q,r],D,N,R,slack});
  }
  negativeBands.push([num(q),num(R),ans.length-baseIndex,num(D)]);
 }
 return {ans,negativeBands,conditionalVertices:[num(p),num(primes[qm]),num(primes[qm+1])],conditionalGaps:vertexGaps([p,primes[qm],primes[qm+1]]).map(String)};
}
// Independent raw support pass uses the exact A=37 vertex inequalities only.
// Near and positive cases, were they present, are reported but not planned.
function rawSupports(p){
 const w=p-1n, qcap=[], pos=[], negNear=[], fix=[], near=[];let excluded=0;
 for(const q of primes){
  if(q<=p)continue;
  const x=q-1n,theH=G*p*q, norm=A*t*w*x;
  if(theH*q<=norm*x){excluded=num(q);break;}
  qcap.push(q);
  if(theH>=norm){
   check(theH>norm,'unexpected raw mixed limit equality');
   pos.push(q);continue;
  }
  const raw=(norm-1n)/(norm-theH);
  check(raw<=16964n,'finite independent last bound');
  if(raw>=5000n)negNear.push([q,raw]);
  for(const r of primes){
   if(r<=q)continue;
   if(theH*r<=norm*(r-1n))break;
   (raw>=5000n?near:fix).push([p,q,r]);
  }
 }
 return {lastQ:num(qcap.at(-1)),firstExcludedQ:excluded,positive:pos.map(num),negativeNear:negNear.map(x=>x.map(num)),fix:fix.map(x=>x.map(num)),near:near.map(x=>x.map(num))};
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
  if(width(c)<bestSize&&c.every((e,i)=>e<=floors[i]||e<maxExponent)){check(accepts(c),'invalid harmonic cut');best=c;bestSize=width(c);}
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
const PINS={"fixed":{"sha256":"accb420a91277289f4d5fa994b0c8d841fab67f3fa530edec397267224718158","summary":{"first":229145,"honly":1815,"highFloors":3405,"retiredWindows":2389,"retiredSlots":126389,"windows":310718,"slots":10907703,"zeroFirst":87,"zeroSlots":190,"maxZBits":6203,"maxPowerBits":74424,"maxPerSupportSlots":9328,"maxPerSupportWindows":170,"maxPairCap":304,"maxSecondCap":941,"maxAxisFloor":923562}},"negative263":{"sha256":"2bf696689a8e3af31029666a45cc3f27a07b4790a0f438b7c3e7903a2b97248b","summary":{"first":131101,"honly":405,"highFloors":29631,"retiredWindows":2209,"retiredSlots":240961,"windows":130746,"slots":7906684,"zeroFirst":23,"zeroSlots":288,"maxZBits":9443,"maxPowerBits":122746,"maxPerSupportSlots":9879,"maxPerSupportWindows":180,"maxPairCap":368,"maxSecondCap":1479,"maxAxisFloor":4567312}},"negative269":{"sha256":"e77fa8c6644367b824689d50625711d38b0ab40619aa18184cf511ed982472af","summary":{"first":56024,"honly":309,"highFloors":4789,"retiredWindows":974,"retiredSlots":84815,"windows":67102,"slots":3205449,"zeroFirst":10,"zeroSlots":66,"maxZBits":7234,"maxPowerBits":94029,"maxPerSupportSlots":9669,"maxPerSupportWindows":176,"maxPairCap":327,"maxSecondCap":1112,"maxAxisFloor":47230}},"negative271":{"sha256":"68c919080e0f1394eb6cb2ef03fb809a385f9b45a6ab0bfa5c79be8782c849cd","summary":{"first":46996,"honly":278,"highFloors":3160,"retiredWindows":837,"retiredSlots":71362,"windows":57654,"slots":2624223,"zeroFirst":11,"zeroSlots":57,"maxZBits":6977,"maxPowerBits":83712,"maxPerSupportSlots":9598,"maxPerSupportWindows":175,"maxPairCap":321,"maxSecondCap":1069,"maxAxisFloor":1616692}}};
const PIN=PINS[selector],budget=PIN.summary;
function plan(row){
 const {V,N:N0,D:D0,R,slack}=row;
 const W=V.map(v=>v-1n),N=G*V.reduce((x,v)=>x*v,1n),g=t*slack+V.reduce((x,v)=>x*v,1n);
 check(g===N-A*t*W.reduce((x,v)=>x*v,1n),'native and symbolic gap');
 const axes=V.map(v=>axis(v,N,g,true)),F=axes.map(x=>x[1]),T=prefixTop(V);
 check(F.every(f=>f<=BigInt(budget.maxAxisFloor)),'frozen band symbolic-floor guard');
 const caps=pickCut(W,N,g,F,T,12n);
 let first=0n,honly=0n,windows=0n,slots=0n,zMax=0n,powerBits=0n,pairMax=0n,secondMax=0n,highFloors=0n,retiredWindows=0n,retiredSlots=0n;
 for(let i=0;i<3;i++){
  const ji=[0,1,2].filter(j=>j!==i),Q=ji.map(j=>V[j]);
  const minSecond=ji.map(j=>j<i?max(F[j],caps[j]):F[j]);
  for(let e=F[i];e<caps[i];e++){
   guard();first++;
   check(first<=240n,'per-support arithmetic first-slice guard');
   const [h,s,u]=loc(V[i],e),H=G*h,S=J*s,Den=t*u;
   function lowerAt(v,e0){
    if(e0<1024n)return loc(v,e0);
    highFloors++;
    // A strict rational lower bound for h_v(e0), with no v^e0.
    const C=e0+1n,w=v-1n;
    return [v*(w*C-1n),null,w*w*C];
   }
   const [h0,s0,u0]=lowerAt(Q[0],minSecond[0]),[h1,s1,u1]=lowerAt(Q[1],minSecond[1]);
   if(H*h0*h1>=A*Den*u0*u1){honly++;continue;}
   const ww=Q.map(q=>q-1n),N2=H*Q[0]*Q[1],gap=N2-A*Den*ww[0]*ww[1];
   check(gap>0n,'first-axis necessary condition on retained window');
   const base=pairCut(Q,H,S,Den);pairMax=max(pairMax,base);
   check(pairMax<=BigInt(budget.maxPairCap),'frozen band pair cap');
   const pairFloors=Q.map((v,j)=>{
    const sj=[s0,s1][j],hj=[h0,h1][j],l=minSecond[j];
    const slopes= sj===null? H*l>=S*ww[1-j] : H*hj>S*sj*ww[1-j];
    return slopes?max(l,axis(v,N2,gap)[1]):l;
   });
   const pairCaps=pickCut(ww,N2,gap,pairFloors,base,16n);
   for(let j=0;j<2;j++){
    const count=max(0n,pairCaps[j]-pairFloors[j]);
    if(count===0n)continue;
    const k=1-j,end=pairCaps[j]-1n;
    const qp=bits(Q[j]),upper=bits(2n*max(ww[k]*S,H*(end+1n)))+end*qp;
    const lastFloor=k<j?max(pairFloors[k],pairCaps[k]):pairFloors[k];
    if(lastFloor>=upper){retiredWindows++;retiredSlots+=count;continue;}
    check(end+1n<maxExponent,'strict prospective second-exponent guard');
    windows++;slots+=count;secondMax=max(secondMax,pairCaps[j]);
    zMax=max(zMax,upper);powerBits=max(powerBits,(upper-1n)*bits(Q[k]));
    check(windows<=BigInt(budget.maxPerSupportWindows)&&slots<=BigInt(budget.maxPerSupportSlots)&&zMax<=BigInt(budget.maxZBits)&&powerBits<=BigInt(budget.maxPowerBits)&&secondMax<=BigInt(budget.maxSecondCap),'frozen band per-support and window guards');
   }
  }
 }
 return {V:V.map(num),nominal:[D0,N0,R,slack].map(num),gap:String(g),m:axes.map(x=>num(x[0])),F:F.map(num),T:num(T),caps:caps.map(num),
  first:num(first),honly:num(honly),windows:num(windows),slots:num(slots),zMax:num(zMax),powerBits:num(powerBits),pairMax:num(pairMax),secondMax:num(secondMax),highFloors:num(highFloors),retiredWindows:num(retiredWindows),retiredSlots:num(retiredSlots)};
}

check(10n*G<361n*t&&361n*43n**3n<400n*42n**3n&&43n**3n<2n*42n**3n,'fresh A=37 H and sigma coefficient bounds');
const p=43n,raw=rawSupports(p),{ans:nominalAll,negativeBands,conditionalVertices,conditionalGaps}=supports(p);
const qPick=selector==='fixed'?0:Number(selector.slice(8));
const nominal=nominalAll.filter(r=>qPick?num(r.V[1])===qPick:r.R<5000n);
const rawSelected=qPick?raw.near.filter(r=>r[1]===qPick):raw.fix;
check(JSON.stringify(rawSelected)===JSON.stringify(nominal.map(r=>r.V.map(num))),'independent raw support mismatch');
check(nominalAll.length===7124&&raw.fix.length===3684&&raw.near.length===3440&&raw.positive.join(',')==='47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199,211,223,227,229,233,239,241,251,257'&&JSON.stringify(raw.negativeNear)==='[[263,16964],[269,6941],[271,5827]]'&&nominalPositive.join(',')===raw.positive.join(','),'exact mixed support census');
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
check(ordinary.join(',')==='47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199,211,223,227,229'&&positiveNear.join(',')==='233,239,241,251,257','exact disjoint residual classes');
const local=nominal.map(plan);
const total=k=>local.reduce((s,r)=>{const z=s+r[k];check(Number.isSafeInteger(z),'exact aggregate count');return z;},0);
const maxRow=k=>Math.max(...local.map(r=>r[k]));
const summary={first:total('first'),honly:total('honly'),highFloors:total('highFloors'),retiredWindows:total('retiredWindows'),retiredSlots:total('retiredSlots'),windows:total('windows'),slots:total('slots'),zeroFirst:local.filter(r=>r.first===0).length,zeroSlots:local.filter(r=>r.slots===0).length,maxZBits:maxRow('zMax'),maxPowerBits:maxRow('powerBits'),maxPerSupportSlots:maxRow('slots'),maxPerSupportWindows:maxRow('windows'),maxPairCap:maxRow('pairMax'),maxSecondCap:maxRow('secondMax'),maxAxisFloor:Math.max(...local.flatMap(r=>r.F))};
const hash=lines=>crypto.createHash('sha256').update(lines.map(s=>s+'\n').join('')).digest('hex');
const rowDigest=hash(local.map(r=>JSON.stringify(r))),supportDigest=hash(rawSelected.map(v=>v.join(',')));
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
const suggestedOrdinal=rawSelected.findIndex(v=>v.join(',')===suggested[0].V.join(','));
const out={selector,supportCount:rawSelected.length,lastQ:raw.lastQ,firstExcludedQ:raw.firstExcludedQ,conditionalVertices,conditionalGaps,negativeBands,mixed,summary,suggested,suggestedOrdinal,overForecast,supportDigest,rowDigest,powerMax:num(powerMax),blocks};
check(raw.lastQ===509&&raw.firstExcludedQ===521,'historical largest second base');
check(crypto.createHash('sha256').update(JSON.stringify(out)+'\n').digest('hex')===PIN.sha256,'frozen summary, ordered rows and every review block hash');
guard();
if(blockArg){
 const b=Number(blockArg),pinned=blocks[b-1];
 check(!!pinned,'block beyond exact selector extent');
 const {bytes,receipt,...item}=pinned;
 console.log(JSON.stringify({selector,block:b,item,rows:blockRows[b-1]}));
}else console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
