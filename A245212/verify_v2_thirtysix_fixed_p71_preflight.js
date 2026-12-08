'use strict';
// A245212 v2=36: arithmetic-only fixed negative-mixed p=71.
// Nonfixed cases are classified only. This program has no terminal mode.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=4999, maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0],blockArg=argv[2];
if(selector!=='71'||!(argv.length===1||(argv.length===3&&argv[1]==='block'&&/^[1-9]$/.test(blockArg))))throw Error('scope is arithmetic-only, exactly p71, optional fixed block 1–9');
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
  if(D<0n){check(q===73n,'unexpected nominal positive mixed pair');continue;}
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
const PIN={"selector":"71","supportCount":720,"lastQ":151,"mixed":{"ordinary":[73],"positiveNear":[],"negativeNear":[],"nominalD":-108,"threshold":64},"summary":{"first":29879,"honly":283,"windows":41563,"slots":911101,"zeroFirst":17,"zeroSlots":63,"maxZBits":2506,"maxPowerBits":27555,"maxPerSupportSlots":4640,"maxPerSupportWindows":157,"maxPairCap":212,"maxSecondCap":304,"maxAxisFloor":11734},"suggested":[{"V":[71,79,1823],"nominal":[96,202020,2104,27012],"gap":"3712501021410871","m":[194,174,7],"F":[194,174,7],"T":53,"caps":[53,53,53],"first":46,"honly":0,"windows":1,"slots":3,"zMax":2055,"powerBits":14378,"pairMax":206,"secondMax":206}],"overForecast":[],"supportDigest":"c11af0902fb8603e5e6054910cf529cc9e7bc0f97dbc6b5dce2dcbf9bd84247e","rowDigest":"78fb9c9e6c2c4089380e2ed4bedd3ff9751b85941e37fe4863e6c8e8a1586e20","powerMax":1499,"blocks":[{"lo":0,"hi":80,"first":[71,79,83],"last":[71,79,557],"counts":[1554,38,2607,17955],"ceilings":[631,6300,564],"rowDigest":"bc376f017313015555a15dec69c46327516aefc5873150da6c02e53d0910cc2f","bytes":18375,"receipt":"cb349ebdf0f70a880e6951d1761c0df2a42ba9cc585f484ac7394eaf0b068e4d"},{"lo":80,"hi":160,"first":[71,79,563],"last":[71,79,1091],"counts":[4904,43,7502,129528],"ceilings":[1705,18744,3510],"rowDigest":"7388d485afdd088a39b0a1788bcc1c113b268fffc65392abe15de7f80d886d6a","bytes":19117,"receipt":"e42f7ea4ae98bd4415da0a6097bb18cc45e12d7c60c7867b2fb0d57247d22943"},{"lo":160,"hi":240,"first":[71,79,1093],"last":[71,79,1667],"counts":[4968,0,7120,301675],"ceilings":[2506,27555,4640],"rowDigest":"3395caba4d43e2ae32622938b0c962c8f6f109a152e065141dca4877e77ee5ac","bytes":19282,"receipt":"ef20bfc778c1fb0977317cc27315b28d14506e21a40fe1a4285450c664d810f7"},{"lo":240,"hi":320,"first":[71,79,1669],"last":[71,83,223],"counts":[2295,2,925,15968],"ceilings":[2055,14378,1916],"rowDigest":"6706d9b4b356e349848f111ae825e78592ce339f85d486d8433919c8581ede6c","bytes":18690,"receipt":"ed0b843688646f02a3fa01b4fe637d5dec8c75f7ee9bae242cf7cdc398748227"},{"lo":320,"hi":400,"first":[71,83,227],"last":[71,83,719],"counts":[3978,53,6145,115606],"ceilings":[1910,19090,4284],"rowDigest":"612caf21f30db6d26c80af32ee5749bf2d188bc61b179f8c8867b62ab3cf53a6","bytes":18837,"receipt":"845c36e3dcccf71e1cbf3ce86e172f39fc1913234eeedc31c9071a0f6ccb30fa"},{"lo":400,"hi":480,"first":[71,83,727],"last":[71,89,383],"counts":[2547,28,3229,64231],"ceilings":[1836,12845,3561],"rowDigest":"db26ec568df88911b361fa910627fe312c9c70c0cf9f0161eae6ae2b1076cb49","bytes":18655,"receipt":"30e40847d5c603190f0f86e9038bf825024d2dd19185191d003789cc6411b9c2"},{"lo":480,"hi":560,"first":[71,89,389],"last":[71,101,167],"counts":[2985,26,4198,90640],"ceilings":[1673,14769,4099],"rowDigest":"26d321f912a0afaa1b050666ee4acc5ba047ad69e9725f086f85f310a8d09e96","bytes":18677,"receipt":"2ce18262a802a42f89be51b8574b7844e54da9e469d48c11cd26efdf7a15d71a"},{"lo":560,"hi":640,"first":[71,101,173],"last":[71,107,233],"counts":[3263,48,4916,84547],"ceilings":[1545,13536,4020],"rowDigest":"7ee679cb65cbfe6b8d030f990e81aa7c0564679fee235abaca99483fd615544c","bytes":18765,"receipt":"eaa41e254097f114ff4ce24ddbd4fec94de0b2c9d05078ce5677c702657bff65"},{"lo":640,"hi":720,"first":[71,107,239],"last":[71,149,151],"counts":[3385,45,4921,90951],"ceilings":[1536,12280,3884],"rowDigest":"1beb21e2683bb4e9393cb9d23a548541195b3da9d4339234f58d48e1f9dd9e6d","bytes":18858,"receipt":"7b88eb79bbf5a91782dcf330d497c6f967cbbd2e401efdcabbdf4938c6a610cf"}]};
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

check(10n*G<361n*t&&361n*71n**3n<400n*70n**3n&&71n**3n<2n*70n**3n,'fresh A=37 H and sigma coefficient bounds');
const p=BigInt(selector), raw=rawSupports(p), nominal=supports(p);
check(JSON.stringify(raw.fix)===JSON.stringify(nominal.map(r=>r.V.map(num))),'independent raw support mismatch');
check(nominal.length===720&&raw.positive.join(',')==='73'&&raw.negativeNear.length===0,'frozen census and exact residual prime pair');
const qa=73n,E=64n;
const [hp,,up]=loc(p,E),[hq,,uq]=loc(qa,E);
const ordinary=G*hp*hq>A*t*up*uq;
check(ordinary,'(71,73) positive mixed pair is ordinary, not positive-near');
const mixed={ordinary:[num(qa)],positiveNear:[],negativeNear:raw.negativeNear,nominalD:num((p-A)*qa-A*(p-1n)),threshold:Number(E)};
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
check(raw.lastQ===151,'historical largest second base');
check(JSON.stringify(out)===JSON.stringify(PIN),'frozen summary, ordered rows and every review block hash');
guard();
if(blockArg){
 const b=Number(blockArg),pinned=blocks[b-1];
 check(!!pinned,'block beyond exact selector extent');
 const {bytes,receipt,...item}=pinned;
 console.log(JSON.stringify({selector,block:b,item,rows:blockRows[b-1]}));
}else console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
