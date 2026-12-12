'use strict';
// A245212 v2=36: arithmetic-only fixed negative-mixed p=53.
// Nonfixed cases are classified only. This program has no terminal mode.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=4999, maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0],blockArg=argv[2];
if(selector!=='53'||!(argv.length===1||(argv.length===3&&argv[1]==='block'&&/^(?:[1-9]|1[0-6])$/.test(blockArg))))throw Error('scope is arithmetic-only, exactly p53, optional fixed block 1–16');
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
  check(R<5000n,'fixed support only');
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
const PIN={"selector":"53","supportCount":1260,"lastQ":239,"conditionalVertices":[53,127,131],"conditionalGaps":["241135544348732653","10765868099814259","111657055064520557","113851680273561025"],"negativeBands":[[127,2244,303,108],[131,1454,199,172],[137,976,131,268],[139,885,119,300],[149,619,79,460],[151,586,70,492],[157,510,60,588],[163,455,49,684],[167,426,43,748],[173,392,37,844],[179,364,31,940],[181,356,29,972],[191,322,23,1132],[193,317,22,1164],[197,307,18,1228],[199,302,16,1260],[211,278,12,1452],[223,259,7,1644],[227,254,5,1708],[229,252,4,1740],[233,247,2,1804],[239,241,1,1900]],"mixed":{"ordinary":[59,61,67,71,73,79,83,89,97,101,103,107,109,113],"positiveNear":[],"negativeNear":[],"thresholds":[[59,4,-980],[61,4,-948],[67,8,-852],[71,8,-788],[73,8,-756],[79,8,-660],[83,8,-596],[89,16,-500],[97,16,-372],[101,32,-308],[103,32,-276],[107,32,-212],[109,32,-180],[113,64,-116]]},"summary":{"first":59589,"honly":529,"windows":83388,"slots":2106150,"zeroFirst":37,"zeroSlots":83,"maxZBits":3360,"maxPowerBits":36949,"maxPerSupportSlots":6180,"maxPerSupportWindows":154,"maxPairCap":246,"maxSecondCap":486,"maxAxisFloor":282013},"suggested":[{"V":[53,131,1361],"nominal":[172,250120,1454,16028],"gap":"2202871555698639","m":[408,163,15],"F":[408,163,15],"T":57,"caps":[57,57,57],"first":42,"honly":0,"windows":1,"slots":4,"zMax":2456,"powerBits":14730,"pairMax":228,"secondMax":228}],"suggestedOrdinal":488,"overForecast":[],"supportDigest":"a378970bc1e7433b5f4944c62234653d52f80cf58d75677cbd2c9ea1c02756f4","rowDigest":"2d7864931b030a37afca2b66bbdfb58d604d6376bcc231d03eb80797dd719f41","powerMax":2282,"blocks":[{"lo":0,"hi":80,"first":[53,127,131],"last":[53,127,607],"counts":[1681,49,2818,20662],"ceilings":[631,6050,602],"rowDigest":"1d5b0a479ac19925a7f37522b79fa3104ffbdc5c89854fb2af828e90b8ca644d","bytes":18618,"receipt":"8667fb90f846c4caa278b62db4bb4d9f5a5d997988ffaa18d0ea935402533bee"},{"lo":80,"hi":160,"first":[53,127,613],"last":[53,127,1153],"counts":[4873,42,7603,127350],"ceilings":[1594,17523,3219],"rowDigest":"3fafe39a30e7434156641939f5cd6cbf572295ae38979ba70e5774eff32f0dfc","bytes":19236,"receipt":"b90ea4a89bfebf229d70765b2ea6c285af6c8af9e7c6b0a7bcf8be83cec2108b"},{"lo":160,"hi":240,"first":[53,127,1163],"last":[53,127,1741],"counts":[6280,4,9214,396876],"ceilings":[3360,36949,6180],"rowDigest":"608efe637b224e4d221da17f6df520e8bbf55607224a4a54c15183303218f0b7","bytes":19550,"receipt":"25d2342eb59f4144077e68d1cb0d9dd99570432a91b38fe62a2bd5a8a5457ec7"},{"lo":240,"hi":320,"first":[53,127,1747],"last":[53,131,227],"counts":[2881,9,1538,81291],"ceilings":[2386,16037,4387],"rowDigest":"6b5b5f5e9a902f8709e5c386363347223f7709dbc2330b383f088da9c84c5508","bytes":19107,"receipt":"5d3de7cdbb497ee481d882ca8d3d332d48343be4a9885b60333a7a5b217f07c9"},{"lo":320,"hi":400,"first":[53,131,229],"last":[53,131,727],"counts":[2647,60,4289,45840],"ceilings":[967,9660,1515],"rowDigest":"7603244be90572594d839a3f49731cdff0a4ad49ed16829953fe722771b2d9b7","bytes":18795,"receipt":"664b87cbbb546cab1cfcf27a09003854e83d3b6e9e54b4b06eb896789607a2a5"},{"lo":400,"hi":480,"first":[53,131,733],"last":[53,131,1289],"counts":[5963,16,8530,300328],"ceilings":[2862,31471,5896],"rowDigest":"05780b858a820751cdabe0d6f2097f6b11efe042cf1c5c445d7a951eb18f978f","bytes":19486,"receipt":"dd3e2c877c4493abbcfdbd9c9192a0753bcf9ed4abe020197302029d8549b2fa"},{"lo":480,"hi":560,"first":[53,131,1291],"last":[53,137,467],"counts":[1957,29,2394,28082],"ceilings":[2456,14730,1836],"rowDigest":"9e4c44d4ace62770ddd2038e1a30cfdbe871ce50f56bf1cd307ca627314295e4","bytes":18734,"receipt":"dbd01fd85ed8b292ba558b05fec485392e65bb58c128afabdc629757af19c832"},{"lo":560,"hi":640,"first":[53,137,479],"last":[53,139,179],"counts":[4641,28,6376,187840],"ceilings":[2372,23710,5629],"rowDigest":"3c7933e802ee1df4f422e4d828fa85b58337c117ed2c3084edabed8b18668c15","bytes":19117,"receipt":"1b72dc735978ee7f170c0c7895c96a3e5d0f76a539251fd59a0773aa63238aff"},{"lo":640,"hi":720,"first":[53,139,181],"last":[53,139,661],"counts":[3508,48,5487,85876],"ceilings":[1516,15150,3862],"rowDigest":"618a4a5e355fc9202c2af69405c7b7752cc31166f9d2513a85d0af67c8167c4b","bytes":18856,"receipt":"f4ec151a22b4735bd8a4a7b683643592a240a75423b482d35ee4fb11169fa6da"},{"lo":720,"hi":800,"first":[53,139,673],"last":[53,149,431],"counts":[3126,35,4246,115520],"ceilings":[2399,23980,5609],"rowDigest":"0494395afb80c55c6a15f21fcb4221ae4aba5712b087290aadcf443a2f3b4fae","bytes":18855,"receipt":"0787871e12add303ec5abc0cbf203092d400b124c9562c5948b2247c5dc1ea24"},{"lo":800,"hi":880,"first":[53,149,433],"last":[53,151,439],"counts":[3495,48,5040,105550],"ceilings":[2180,21790,5331],"rowDigest":"f82c4a5a7127ee7af92c14b494fa08712d269eff811c64dfaa487801b3648ef5","bytes":18881,"receipt":"e3540967c318dec0961bda234cc041613be644c73c4862938962442b226eb672"},{"lo":880,"hi":960,"first":[53,151,443],"last":[53,157,503],"counts":[3997,38,5600,145264],"ceilings":[2118,21140,5294],"rowDigest":"41eeac613c81ccc45436b1a4d98c0d0c4ef57506973cbb1dcc98dc2283dd1bcc","bytes":18940,"receipt":"2770c0c2e57a2b385c106edb4aa83f7675cd63fcfb0c3c19c3e8c9fc0be56fa0"},{"lo":960,"hi":1040,"first":[53,157,509],"last":[53,167,347],"counts":[3226,37,4721,85325],"ceilings":[2043,15255,5193],"rowDigest":"4de876ba8a9c4113ba884dc12fcc34b5631387f5e9ff7382f8f171814f73fd9d","bytes":18783,"receipt":"026fad1ee63de16eca68a9db8aef3fadba7e6c06b8e89bb5888cf262c25d4cda"},{"lo":1040,"hi":1120,"first":[53,167,349],"last":[53,179,353],"counts":[3898,30,5355,130723],"ceilings":[2022,16956,5253],"rowDigest":"56dfdc5ce9fbaaf9c113fef0949689354c5543e223c1c115cbf8137eeb03b10f","bytes":18930,"receipt":"6b5bfbdcd996a200e39a29aff240f19239633ceb65cbedab4f814d3752b171b7"},{"lo":1120,"hi":1200,"first":[53,179,359],"last":[53,197,229],"counts":[3750,38,5300,105529],"ceilings":[1943,13806,4952],"rowDigest":"e143d45ed986fce8456bbcd86dfd553204ca6f83c6faa472668fb71ab1d89159","bytes":18898,"receipt":"af3722ecb2163bbb7ba29c20d7d0784de807a953895eed4e6665cf0c28b030b3"},{"lo":1200,"hi":1260,"first":[53,197,233],"last":[53,239,241],"counts":[3666,18,4877,144094],"ceilings":[1969,16551,4983],"rowDigest":"a5dfae2cda10ffcf9f65e74814355ab6bbfeff797273e8541c91422dee394526","bytes":14435,"receipt":"e28bb1f8bbc8bd9706783d54b86f8553c3c1fd7ba10901ca07355b94ede6eb8e"}]};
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

check(10n*G<361n*t&&361n*53n**3n<400n*52n**3n&&53n**3n<2n*52n**3n,'fresh A=37 H and sigma coefficient bounds');
const p=BigInt(selector),raw=rawSupports(p),{ans:nominal,negativeBands,conditionalVertices,conditionalGaps}=supports(p);
check(JSON.stringify(raw.fix)===JSON.stringify(nominal.map(r=>r.V.map(num))),'independent raw support mismatch');
check(nominal.length===1260&&raw.positive.join(',')==='59,61,67,71,73,79,83,89,97,101,103,107,109,113'&&raw.negativeNear.length===0&&nominalPositive.join(',')===raw.positive.join(','),'exact mixed support census');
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
check(ordinary.join(',')==='59,61,67,71,73,79,83,89,97,101,103,107,109,113'&&positiveNear.length===0,'exact disjoint residual classes');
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
const suggestedOrdinal=raw.fix.findIndex(v=>v.join(',')===suggested[0].V.join(','));
const out={selector,supportCount:raw.fix.length,lastQ:raw.lastQ,conditionalVertices,conditionalGaps,negativeBands,mixed,summary,suggested,suggestedOrdinal,overForecast,supportDigest,rowDigest,powerMax:num(powerMax),blocks};
check(raw.lastQ===239,'historical largest second base');
check(JSON.stringify(out)===JSON.stringify(PIN),'frozen summary, ordered rows and every review block hash');
guard();
if(blockArg){
 const b=Number(blockArg),pinned=blocks[b-1];
 check(!!pinned,'block beyond exact selector extent');
 const {bytes,receipt,...item}=pinned;
 console.log(JSON.stringify({selector,block:b,item,rows:blockRows[b-1]}));
}else console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
