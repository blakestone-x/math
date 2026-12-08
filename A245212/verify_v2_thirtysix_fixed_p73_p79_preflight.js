'use strict';
// A245212 v2=36: arithmetic-only fixed negative-mixed p=73 or p=79.
// No terminal code, near work or other first-prime selector.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=4999, maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0],blockArg=argv[2];
if(!['73','79'].includes(selector)||!(argv.length===1||(argv.length===3&&argv[1]==='block'&&/^[1-9]$/.test(blockArg))))throw Error('scope is arithmetic-only, exactly p73 or p79, optional fixed block 1–9');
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
 const vPower=pow(v,e),U=(e+1n)*vPower,S=(v*vPower-1n)/(v-1n);
 check(e+1n<maxExponent,'inclusive local prime-power cap');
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
  if(D<0n)throw Error('high-prime slice has an unexpected positive mixed support');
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
const PINS={"73":{"selector":"73","supportCount":509,"lastQ":139,"positive":[],"negativeNear":[],"summary":{"first":19553,"honly":243,"windows":28052,"slots":541704,"zeroFirst":16,"zeroSlots":39,"maxZBits":1998,"maxPowerBits":19970,"maxPerSupportSlots":4337,"maxPerSupportWindows":155,"maxPairCap":189,"maxSecondCap":235,"maxAxisFloor":13193},"suggested":[{"V":[73,83,631],"nominal":[324,218448,674,14004],"gap":"1924695108245117","m":[136,119,15],"F":[136,119,15],"T":51,"caps":[51,51,51],"first":36,"honly":0,"windows":1,"slots":1,"zMax":1726,"powerBits":12075,"pairMax":173,"secondMax":173}],"overForecast":[],"supportDigest":"f3f75fd941e209c2cc336364d7323a96fb62b38cb8bef5f64483e6937a5060fd","rowDigest":"989f6cec2e415a6673e4b642167f901aeaee42331364045e54f3f96048e8881f","powerMax":713,"blocks":[{"lo":0,"hi":80,"first":[73,79,83],"last":[73,79,557],"counts":[1891,49,3112,26199],"ceilings":[810,8090,1055],"rowDigest":"4536f0beca3d1a22821de592348f22ae0902398ec9a5669d2912695ec97b8f97","bytes":18530,"receipt":"84d72ce3ba5d3f2cb8fb8b81008aa7805fd13d7ab10567fb17e0a6f181ec690e"},{"lo":80,"hi":160,"first":[73,79,563],"last":[73,79,1091],"counts":[4872,23,6358,184716],"ceilings":[1998,19970,4337],"rowDigest":"08d25a6e73da38cd1e401cd3f7c87396bb5d8aa0b58df4c1b3473e1618d39b18","bytes":19217,"receipt":"e3a3cc6fe3810818e1a14e1feb9489436b90b18efbc82167118d2beefe54c5d9"},{"lo":160,"hi":240,"first":[73,79,1093],"last":[73,83,491],"counts":[2432,42,3583,43405],"ceilings":[1115,10026,2742],"rowDigest":"3b4adb3b132b9a5f44d256c1232fcdc8cc2999460580b483fc8d4b2cce758098","bytes":18567,"receipt":"73ead65bb678a5b7a2946c4e2939709190b4d3509fd8e0b554289bd1534e24f3"},{"lo":240,"hi":320,"first":[73,83,499],"last":[73,89,383],"counts":[3241,28,4487,103493],"ceilings":[1771,16350,4287],"rowDigest":"45df690b5f8ea5d5585c8b9c9dad0b969d41cd04db327255f5e8371903f9c77f","bytes":18721,"receipt":"3c0bd96962cb554b8ebc82adec6deda560a089f5dd17f4eb8d5585182223956a"},{"lo":320,"hi":400,"first":[73,89,389],"last":[73,103,109],"counts":[2706,36,3953,68468],"ceilings":[1642,12879,3863],"rowDigest":"6ab9e615a3de635e0064205ff2bdfe24a74b18a9838e7b8fab7d485352f24223","bytes":18649,"receipt":"bfdc0aa270dc20c989dc7f66b519487781a391f798b0c9ebbeabd4399f31fc3d"},{"lo":400,"hi":480,"first":[73,103,113],"last":[73,113,179],"counts":[2912,53,4456,65532],"ceilings":[1477,11808,3896],"rowDigest":"d3b55a8a6a77053cf6bccf89d4747b7b7a77471596aa2b1b2e4ac16c9b7c1c2e","bytes":18741,"receipt":"d856e624976e91104965754eb13b05595e93409d44c58b86263b56a3e5483775"},{"lo":480,"hi":509,"first":[73,113,181],"last":[73,139,157],"counts":[1499,12,2103,49891],"ceilings":[1497,11968,3826],"rowDigest":"a2847314f271ee5fec91ccef71e5b9ff74317d5dab7c530fe8466dcefe2db280","bytes":7039,"receipt":"eb44ed38fb6e1d6c25910979b1983a818f38c6269e5358a987211106d8534f5d"}]},"79":{"selector":"79","supportCount":200,"lastQ":131,"positive":[],"negativeNear":[],"summary":{"first":7305,"honly":93,"windows":10720,"slots":176565,"zeroFirst":7,"zeroSlots":12,"maxZBits":1524,"maxPowerBits":11502,"maxPerSupportSlots":3922,"maxPerSupportWindows":151,"maxPairCap":153,"maxSecondCap":152,"maxAxisFloor":3270},"suggested":[{"V":[79,103,197],"nominal":[1440,294372,204,10692],"gap":"1469497292125613","m":[69,52,27],"F":[69,52,27],"T":48,"caps":[48,48,48],"first":21,"honly":0,"windows":2,"slots":18,"zMax":1360,"powerBits":9513,"pairMax":136,"secondMax":136}],"overForecast":[],"supportDigest":"9bfc61d0c8c06185cab7393c0387225554236860e9ae0497412191f016f99d9c","rowDigest":"0f07b330571be78ab63e4cd92e6561d9c9778a25522cca4741cdcb4b0f743c48","powerMax":405,"blocks":[{"lo":0,"hi":80,"first":[79,83,89],"last":[79,89,229],"counts":[2424,37,3621,51492],"ceilings":[1524,11502,3922],"rowDigest":"7693a246fe486556251f9f28667cad71834086156ea277510f8fe4637169c15d","bytes":18526,"receipt":"8eff873ad3de89fd3638a69e836b7d6eac573a9bd7d345b5304ba95657b49587"},{"lo":80,"hi":160,"first":[79,89,233],"last":[79,107,113],"counts":[3005,35,4405,76041],"ceilings":[1433,10836,3849],"rowDigest":"271962976646825243c865c0a8adafeb74089a6900d3cf4df8029710de950e93","bytes":18744,"receipt":"fe8f1605c9d0a92af684dab4cd20791cc8255b590e2da991eab75a4b47417a03"},{"lo":160,"hi":200,"first":[79,107,127],"last":[79,131,139],"counts":[1876,21,2694,49032],"ceilings":[1384,10832,3730],"rowDigest":"9cba99fac5c947de58f486ce761ac4656a0fecb9c4641248cbae7d0bde4056b8","bytes":9560,"receipt":"d352028d8f8f6b537ae5f0255594f026457ada443d521f7c9e9d1e3c32c91a72"}]}};
function plan(row,budget){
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

check(10n*G<361n*t&&361n*73n**3n<400n*72n**3n&&73n**3n<2n*72n**3n,'fresh A=37 H and sigma coefficient bounds');
const p=BigInt(selector), raw=rawSupports(p), nominal=supports(p);
check(JSON.stringify(raw.fix)===JSON.stringify(nominal.map(r=>r.V.map(num))),'independent raw support mismatch');
check(nominal.length===(p===73n?509:200)&&raw.positive.length===0&&raw.negativeNear.length===0,'historical fixed and residual cardinality');
const local=nominal.map(r=>plan(r,PINS[selector].summary));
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
const out={selector,supportCount:raw.fix.length,lastQ:raw.lastQ,positive:raw.positive,negativeNear:raw.negativeNear,summary,suggested,overForecast,supportDigest,rowDigest,powerMax:num(powerMax),blocks};
check(raw.lastQ===(p===73n?139:131),'historical largest second base');
check(JSON.stringify(out)===JSON.stringify(PINS[selector]),'frozen summary, ordered rows and every review block hash');
guard();
if(blockArg){
 const b=Number(blockArg),pinned=blocks[b-1];
 check(!!pinned,'block beyond exact selector extent');
 const {bytes,receipt,...item}=pinned;
 console.log(JSON.stringify({selector,block:b,item,rows:blockRows[b-1]}));
}else console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
