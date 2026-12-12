'use strict';
// A245212 v2=36: arithmetic-only fixed negative-mixed p=59.
// Nonfixed cases are classified only. This program has no terminal mode.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=4999, maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0],blockArg=argv[2];
if(selector!=='59'||!(argv.length===1||(argv.length===3&&argv[1]==='block'&&/^(?:[1-9]|1[0-7])$/.test(blockArg))))throw Error('scope is arithmetic-only, exactly p59, optional fixed block 1–17');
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
const PIN={"selector":"59","supportCount":1284,"lastQ":193,"mixed":{"ordinary":[61,67,71,73,79,83,89],"positiveNear":[97],"negativeNear":[],"thresholds":[[61,8,-804],[67,8,-672],[71,8,-584],[73,8,-540],[79,16,-408],[83,16,-320],[89,32,-188],[97,512,-12]]},"summary":{"first":59215,"honly":519,"windows":80433,"slots":2033554,"zeroFirst":29,"zeroSlots":104,"maxZBits":3082,"maxPowerBits":33891,"maxPerSupportSlots":5306,"maxPerSupportWindows":161,"maxPairCap":241,"maxSecondCap":444,"maxAxisFloor":52092},"suggested":[{"V":[59,101,2477],"nominal":[76,214600,2823,26348],"gap":"3621241560840699","m":[347,201,8],"F":[347,201,8],"T":57,"caps":[57,57,57],"first":49,"honly":0,"windows":1,"slots":3,"zMax":2348,"powerBits":14082,"pairMax":238,"secondMax":238}],"overForecast":[],"supportDigest":"8beaf4ae6741c7db85dbd87dbe0fd187236156a151e1f50a082ba4686d2cd133","rowDigest":"13e608952b81790b3d857e8429e769a5f533365d134d3f50942478872a3c696f","powerMax":2376,"blocks":[{"lo":0,"hi":80,"first":[59,101,103],"last":[59,101,577],"counts":[1544,43,2593,17671],"ceilings":[570,5690,518],"rowDigest":"353c0d11ed55359a5fe74e20552c5542eea4530f9a4359584f57e4346002e2fa","bytes":18490,"receipt":"461da5d6d7b183a3921bbdeeefe840509fa303274bf562fc0fec211d0720465d"},{"lo":80,"hi":160,"first":[59,101,587],"last":[59,101,1109],"counts":[4230,45,6582,95639],"ceilings":[1395,15334,2154],"rowDigest":"2e39b0397eda7e3ae25a552ae67796adf5d9bd430351251b5e4a1f4b5bca1251","bytes":19076,"receipt":"7ff5eadca6649180eb29ec00127cbd4dbf9936e3bd79ff7d64fc9aa3c7aea2df"},{"lo":160,"hi":240,"first":[59,101,1117],"last":[59,101,1699],"counts":[6621,52,10412,322254],"ceilings":[2985,32824,5306],"rowDigest":"cc8ea4fdb4a8702a18b90a3c59af645196dbe664ac873221c9d3d9310b919685","bytes":19500,"receipt":"bb4bbda54e06e335d4b80b1b322cc0829ba5822474701dd254dfbe7ad1d99535"},{"lo":240,"hi":320,"first":[59,101,1709],"last":[59,101,2339],"counts":[4399,0,4850,289374],"ceilings":[3082,33891,5295],"rowDigest":"fdfd427256fa8cd88401c4863a3aca441a9b0263546fb85caaf22fe4ce98034d","bytes":19451,"receipt":"da9c94bd5ed44d58fcff45790452eb2b3fd49baeb3c1b635acda9ddcde685b08"},{"lo":320,"hi":400,"first":[59,101,2341],"last":[59,103,191],"counts":[2591,9,509,9187],"ceilings":[2348,14082,889],"rowDigest":"bb26185c4ec5cece3fe8901b5f6658f074e94606fb88db986368f654237bc379","bytes":18846,"receipt":"1927c2c5b6834f0c9a8db8a70c3a6d450b363f76a8d643449c86f509d709d9f9"},{"lo":400,"hi":480,"first":[59,103,193],"last":[59,103,677],"counts":[2256,48,3676,33640],"ceilings":[758,7340,953],"rowDigest":"296e6a26b588f7b096d02d568c3eb273644baff8a7f771a2ebf28896bb7fbe15","bytes":18701,"receipt":"eeee7cb31342192d2dd0f106e1e8f81b084e7c675465ee58e78aaec98ba0bd21"},{"lo":480,"hi":560,"first":[59,103,683],"last":[59,103,1237],"counts":[6056,22,9292,233509],"ceilings":[2359,25938,5000],"rowDigest":"15b124e710271267512b4069447d15938b5492995c51b1920f5124268456f53c","bytes":19446,"receipt":"7209ca689150be4b5a8c5d53bcdb82ffa97d323e4c1f471cad3477003c7a322e"},{"lo":560,"hi":640,"first":[59,103,1249],"last":[59,107,113],"counts":[3661,0,3061,170787],"ceilings":[2705,29744,5068],"rowDigest":"8639da60295596b6f6d549dfc3e90d505e836cafc796451876680d1a067cf64e","bytes":19288,"receipt":"053a41919236de0a853ec03ff9a77d574838ffb4330c02e70ab6c210c1c98cb6"},{"lo":640,"hi":720,"first":[59,107,127],"last":[59,107,601],"counts":[2279,52,3655,36658],"ceilings":[893,8850,1436],"rowDigest":"03623db2f382cf536ca171bd1592f05ae2982452f10acd28d5315ffa55735d8a","bytes":18725,"receipt":"2bc4d4236edab2f4b58aa5bd14cb2a55a5f109cddcbf62d47d06dad205a6b19b"},{"lo":720,"hi":800,"first":[59,107,607],"last":[59,109,151],"counts":[4496,16,5741,186438],"ceilings":[2227,22260,4834],"rowDigest":"297ccaab773aff4b92612b6b3cb94d554c9d29a6c339d440b086488b658d4841","bytes":19219,"receipt":"7a235fc8554b18e9e1da133a1eada3598088a74053c0d45cb5a5f36e23fa5aa7"},{"lo":800,"hi":880,"first":[59,109,157],"last":[59,109,641],"counts":[3064,53,4790,65349],"ceilings":[1295,12650,3288],"rowDigest":"065ee198872dc21746b10c1a6cf0333a6423559f61ebe878353f7b121206a518","bytes":18777,"receipt":"93c9043e885e6d3ca51bada424d970ad4bac3cfdfbb11005a9a2f67bc440845a"},{"lo":880,"hi":960,"first":[59,109,643],"last":[59,113,347],"counts":[3122,21,4082,117608],"ceilings":[2101,21000,4813],"rowDigest":"f1a6608ed77e417bae0f173f2bbd6f23312d14a3e89afdb8d63932511b7e8edc","bytes":18862,"receipt":"1b93d8862c8f724a6f3ba8abf0bf979c0f5ef47728a2c72d81963aafb3455ac0"},{"lo":960,"hi":1040,"first":[59,113,349],"last":[59,127,251],"counts":[3656,40,5130,121442],"ceilings":[2045,20440,4747],"rowDigest":"e0193e4007041cbd3f96088abfda62f0c0827cf648c303de2207c213d2e621b3","bytes":18907,"receipt":"8a0a2f46c10326f34a392b34c785346cc63cbec02e9c0020a2db0931ac97736e"},{"lo":1040,"hi":1120,"first":[59,127,257],"last":[59,137,193],"counts":[3357,43,4820,98178],"ceilings":[1882,14427,4497],"rowDigest":"f03bd881f541bd2a9a1dc88717c4f6254ae7ca44cdd948f037a07546c87663dd","bytes":18803,"receipt":"273bb9c90ce4393464a68286ad34edf607895b00f1df45b2fc1fce122d909b9e"},{"lo":1120,"hi":1200,"first":[59,137,197],"last":[59,151,157],"counts":[3614,39,5192,99853],"ceilings":[1849,13761,4277],"rowDigest":"311698d8d5998bbb1640ea6e27900dac5def4f2de50103cd2631cc15e55c84b4","bytes":18863,"receipt":"3f3268635e00965520c4b8f659ab18557afa6816705502faf2abaa21147ce3b3"},{"lo":1200,"hi":1280,"first":[59,151,163],"last":[59,181,193],"counts":[4101,36,5860,127600],"ceilings":[1767,12960,4179],"rowDigest":"457dc85658fdb31589f2f761d7751f97db221660545a1d5db3c3cdc21c86c9d7","bytes":18954,"receipt":"036e54919474f669c9e9206f5e88d19107e28bd0fe4b1fc376ebeea7754d2d68"},{"lo":1280,"hi":1284,"first":[59,181,197],"last":[59,191,197],"counts":[168,0,188,8367],"ceilings":[1684,11736,4160],"rowDigest":"64d3b61d20afdf0be32e506596148885ae28b7d24a8b76dc2234f4a3d615864c","bytes":1190,"receipt":"0f78d05e1901772b68bf2605770906a8f5bb73fc7ca4368bc237161d06bfbbaa"}]};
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

check(10n*G<361n*t&&361n*59n**3n<400n*58n**3n&&59n**3n<2n*58n**3n,'fresh A=37 H and sigma coefficient bounds');
const p=BigInt(selector), raw=rawSupports(p), nominal=supports(p);
check(JSON.stringify(raw.fix)===JSON.stringify(nominal.map(r=>r.V.map(num))),'independent raw support mismatch');
check(nominal.length===1284&&raw.positive.join(',')==='61,67,71,73,79,83,89,97'&&raw.negativeNear.length===0&&nominalPositive.join(',')===raw.positive.join(','),'exact mixed support census');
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
check(ordinary.join(',')==='61,67,71,73,79,83,89'&&positiveNear.join(',')==='97','exact disjoint residual classes');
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
check(raw.lastQ===193,'historical largest second base');
check(JSON.stringify(out)===JSON.stringify(PIN),'frozen summary, ordered rows and every review block hash');
guard();
if(blockArg){
 const b=Number(blockArg),pinned=blocks[b-1];
 check(!!pinned,'block beyond exact selector extent');
 const {bytes,receipt,...item}=pinned;
 console.log(JSON.stringify({selector,block:b,item,rows:blockRows[b-1]}));
}else console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
