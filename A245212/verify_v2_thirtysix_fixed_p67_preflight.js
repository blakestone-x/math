'use strict';
// A245212 v2=36: arithmetic-only fixed negative-mixed p=67.
// Nonfixed cases are classified only. This program has no terminal mode.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=4999, maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0],blockArg=argv[2];
if(selector!=='67'||!(argv.length===1||(argv.length===3&&argv[1]==='block'&&/^(?:[1-9]|1[0-3])$/.test(blockArg))))throw Error('scope is arithmetic-only, exactly p67, optional fixed block 1–13');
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
const PIN={"selector":"67","supportCount":1033,"lastQ":157,"mixed":{"ordinary":[71,73],"positiveNear":[79],"negativeNear":[],"thresholds":[[71,16,-312],[73,32,-252],[79,128,-72]]},"summary":{"first":46248,"honly":423,"windows":59478,"slots":1522182,"zeroFirst":28,"zeroSlots":136,"maxZBits":3161,"maxPowerBits":34760,"maxPerSupportSlots":4695,"maxPerSupportWindows":158,"maxPairCap":240,"maxSecondCap":396,"maxAxisFloor":36605},"suggested":[{"V":[67,83,3347],"nominal":[48,200244,4171,39588],"gap":"5440933308662203","m":[256,206,5],"F":[256,206,5],"T":55,"caps":[55,55,55],"first":50,"honly":0,"windows":1,"slots":4,"zMax":2300,"powerBits":16093,"pairMax":231,"secondMax":231}],"overForecast":[],"supportDigest":"1f7883a7d3053add01659794012110b62615a6f923e2430f5945e42101c100aa","rowDigest":"79bc75bc96d2b5586c23cd1d2aa26bd271c94787ae70a5c059cdf0cc96cc9091","powerMax":3285,"blocks":[{"lo":0,"hi":80,"first":[67,83,89],"last":[67,83,563],"counts":[1424,56,2391,15332],"ceilings":[566,5650,435],"rowDigest":"89fbfab31c0196d9bd53f6a64b0dcb85bb9409f7fcc7c7918c6ced591a57c7d6","bytes":18369,"receipt":"4c98917e36adb0222e63afc6b9e923f354cdab0f019a1a7cd53091908a804a05"},{"lo":80,"hi":160,"first":[67,83,569],"last":[67,83,1093],"counts":[3665,61,5816,73020],"ceilings":[1253,13772,1527],"rowDigest":"94eeb1487b88ba4cd5f614d009720608c468f4d2501649539aa4c8d9af68a860","bytes":18914,"receipt":"b3d202eb64c26586d44396fda090648af939bae99c11622fe9185ddee5353dc1"},{"lo":160,"hi":240,"first":[67,83,1097],"last":[67,83,1669],"counts":[6537,91,10135,227377],"ceilings":[2405,26444,4430],"rowDigest":"1d6e7ea357390cb40b0033f2b47a0a166e31d95897fe9a32e3255f192d34eb8c","bytes":19439,"receipt":"156205cda828b3947919c48c8f6f21f200aa2a1f57e0c2e8e0c8e688d03e9654"},{"lo":240,"hi":320,"first":[67,83,1693],"last":[67,83,2309],"counts":[5077,0,7767,358033],"ceilings":[3161,34760,4695],"rowDigest":"9178af9acff3a5f132332d2113ce026d8eca5b69fc2c8a15d2bdf66cd42db705","bytes":19365,"receipt":"46e44e86a75e1a2cfbacd9ff3260a9bb231b5161f4267e0cc1d5ee83c70f9cf9"},{"lo":320,"hi":400,"first":[67,83,2311],"last":[67,83,2927],"counts":[4221,0,4939,290308],"ceilings":[2409,16856,4409],"rowDigest":"770b52f00a1b5d2f70be7f9ba4c70bf940ebde59deea55564bd54daa5ee28f72","bytes":19383,"receipt":"4551c4fe75cf06bd2698b49bb1d3bc7c1f0cf059db87febce291daae2b2cab5f"},{"lo":400,"hi":480,"first":[67,83,2939],"last":[67,83,3593],"counts":[4079,0,977,33043],"ceilings":[2300,16093,1868],"rowDigest":"bbe151f32c94483c5d61476f5ea2b4c29bf1dc6088f88b27db1cdae6e1ab9563","bytes":19058,"receipt":"7f1bdd4846c1e4e051e893b3866b0ccb8e218f73e7b97d8fb82c28bec21badab"},{"lo":480,"hi":560,"first":[67,83,3607],"last":[67,89,139],"counts":[2492,2,152,524],"ceilings":[232,1672,70],"rowDigest":"9b7980b00dc06dc8161cb1aec58705d55a27232475b285d8988a1045039ef718","bytes":18588,"receipt":"486c289af16a940594eb1882142ec877cabf3b4a1e5255652bfffd16605a131c"},{"lo":560,"hi":640,"first":[67,89,149],"last":[67,89,619],"counts":[2908,48,4562,58368],"ceilings":[1168,11670,2597],"rowDigest":"aae9fccba3098f7ca9edd9a04d66d87a892d88ef4120b9ea416e9de2d5d057e4","bytes":18674,"receipt":"be7eb6ce1ed041b06cbc0a747ddb3198859cfd19f5ceb18f2b52e41563de8afd"},{"lo":640,"hi":720,"first":[67,89,631],"last":[67,97,277],"counts":[3184,20,4136,117091],"ceilings":[2124,21230,4338],"rowDigest":"2acce7a8e0811b87ee0439b4b3cc5cebe113dda2ec3dae434a7b1d55e0a0ce63","bytes":18761,"receipt":"7e9c22223939942b67c7ca6de872bf5a3ecee086296cb5793318b22eaee146d0"},{"lo":720,"hi":800,"first":[67,97,281],"last":[67,101,349],"counts":[3420,40,5018,95672],"ceilings":[1787,16074,4122],"rowDigest":"8f07b6b7e6dd2b58200054d493f83b851a176d99d2b00e191e28437a6dbe496d","bytes":18754,"receipt":"54988521bdcf8e8e9a2a3c4533874d90ed6c199108a34954a2fc2e531b2ffe3c"},{"lo":800,"hi":880,"first":[67,101,353],"last":[67,107,227],"counts":[2605,30,3759,69732],"ceilings":[1711,15156,4072],"rowDigest":"1028ce649f60938ff058fb2aa8fe945492a20bf0db15b784354510b78d009593","bytes":18699,"receipt":"f5ab55dea5d5be92f722054bdfff04dc5ca3922a482cbd305ed84a3bcda28181"},{"lo":880,"hi":960,"first":[67,107,229],"last":[67,113,251],"counts":[3270,44,4973,85453],"ceilings":[1603,11502,3942],"rowDigest":"60375ad8a17f1975b73451c692bc855f931611415deed37e968fa49acf91e1dd","bytes":18753,"receipt":"f80ec25b5e8f12ff2c176cc3e66b9600bdb747668967ffaf742a8278dff4f106"},{"lo":960,"hi":1033,"first":[67,113,257],"last":[67,157,167],"counts":[3366,31,4853,98229],"ceilings":[1638,13096,3918],"rowDigest":"340663b5bedb7343c8278668a7ed20fd0134d7674f46ea5fafba0db3567e1da8","bytes":17259,"receipt":"9676e2e1fd89c714b57f25d2871360c717da61a1f0d6947adb194bc0fc06be04"}]};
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

check(10n*G<361n*t&&361n*67n**3n<400n*66n**3n&&67n**3n<2n*66n**3n,'fresh A=37 H and sigma coefficient bounds');
const p=BigInt(selector), raw=rawSupports(p), nominal=supports(p);
check(JSON.stringify(raw.fix)===JSON.stringify(nominal.map(r=>r.V.map(num))),'independent raw support mismatch');
check(nominal.length===1033&&raw.positive.join(',')==='71,73,79'&&raw.negativeNear.length===0&&nominalPositive.join(',')===raw.positive.join(','),'exact mixed support census');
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
check(ordinary.join(',')==='71,73'&&positiveNear.join(',')==='79','exact disjoint residual classes');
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
check(raw.lastQ===157,'historical largest second base');
check(JSON.stringify(out)===JSON.stringify(PIN),'frozen summary, ordered rows and every review block hash');
guard();
if(blockArg){
 const b=Number(blockArg),pinned=blocks[b-1];
 check(!!pinned,'block beyond exact selector extent');
 const {bytes,receipt,...item}=pinned;
 console.log(JSON.stringify({selector,block:b,item,rows:blockRows[b-1]}));
}else console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
