'use strict';
// A245212 v2=36: exact p=79 fixed remainder only, four authenticated selectors.
// Bounds are inert stdin data. Exact pilot (79,103,197) and off-selector rows rejected before raw math.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0];
if(argv.length!==1||!['79-1','79-2','79-3','79-4'].includes(selector))throw Error('scope is exactly one of the four authorized p79 remainder selectors');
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
const fs=require('node:fs');
const META=[{"range":[0,80],"supports":80,"first":[79,83,89],"last":[79,89,229],"counts":[2424,37,3621,51492],"ceilings":[3922,1524,11502],"bytes":18289,"inputDigest":"7693a246fe486556251f9f28667cad71834086156ea277510f8fe4637169c15d"},{"range":[80,120],"supports":40,"first":[79,89,233],"last":[79,101,107],"counts":[1486,15,2145,38825],"ceilings":[3849,1433,10836],"bytes":9239,"inputDigest":"27c5f44ad4715bcfcf6293af3497e2e7e66f32d1ae279ac7f416b453e85c946e"},{"range":[120,160],"supports":39,"first":[79,101,109],"last":[79,107,113],"counts":[1498,20,2258,37198],"ceilings":[3771,1399,10184],"bytes":9028,"inputDigest":"9c43b1e680d8b6ab997b1a9815e05a69a2a8ed44fa5f64a47b41bb3499269e10"},{"range":[160,200],"supports":40,"first":[79,107,127],"last":[79,131,139],"counts":[1876,21,2694,49032],"ceilings":[3730,1384,10832],"bytes":9317,"inputDigest":"9cba99fac5c947de58f486ce761ac4656a0fecb9c4641248cbae7d0bde4056b8"}];
const meta=META[Number(selector.at(-1))-1];
const PIN={"79-1":{"selector":"79-1","range":[0,80],"catalog":{"supports":80,"first":2424,"honly":37,"windows":3621,"slots":51492},"authenticatedInput":"7693a246fe486556251f9f28667cad71834086156ea277510f8fe4637169c15d","supportDigest":"2eb0d8829f4effa0d36f05e2fc749f41d68b13718504c067d6218b44a7f66929","ownerPlanDigest":"3f360ad87e862d763da5c360cd5433e8153b6ad8aa304426694bf1f200e85a20","gateDigest":"1a9f7fefec9d09a5efe09d20776db8ca4af470ce678a0d7ae45ed5abb2a015f7","rayDigest":"5c2f2130309381ceee4410c010f897728af128d6efcc209a745ff8b07ac639dd","windowsDigest":"0eb83df181c48bf2bc8ad9b270e4e0bf1585cdb3ed3b890fa277cb9ddb1396bc","digest":"452b086a36769b670de308b05eed98b1215a5489ddfc2d0f963ae738f3971e23","aggregate":{"entered":51492,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":676,"valuationBit":4971,"notDivisible":45845,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1428,"largestTestExponent":1382,"largestTestPowerBits":8712},"powerMax":1382,"receiptRowsDigest":"b496f38f84b84d73c37e434bf6d43328f6f259c4656c0b881ef52fc2de91f94f"},"79-2":{"selector":"79-2","range":[80,120],"catalog":{"supports":40,"first":1486,"honly":15,"windows":2145,"slots":38825},"authenticatedInput":"27c5f44ad4715bcfcf6293af3497e2e7e66f32d1ae279ac7f416b453e85c946e","supportDigest":"9dbc27ea2fef0cba7637a4b40f31925ab70223afdecf2a0cb42ed8c8a66152ef","ownerPlanDigest":"94109cef8b382cf434ad0d4c7d1d58071e39dd74e2e4df2427e05f1f346a8a77","gateDigest":"0bd0d4f74888826498813071c62a09d60e421129540975aa292e36b4f391cfe2","rayDigest":"a4373bda5422cc1ac4ac5e78a392a9de64944c1ca4968937b06ff2f0d84971c9","windowsDigest":"5c496ee2917fca01feea4b5e95a4f5d1b55eb607d612be7639d0c07f2ae7b62a","digest":"00d1d43ce2fc81c75ba00917fd6f54e8228f2066748faf5c211eb76b938b4201","aggregate":{"entered":38825,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":365,"valuationBit":3911,"notDivisible":34549,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1358,"largestTestExponent":1259,"largestTestPowerBits":8165},"powerMax":1259,"receiptRowsDigest":"4d5ac3d35ac8b812a05c9a172b9441dd30042f4d2615819204c70747c411deef"},"79-3":{"selector":"79-3","range":[120,160],"catalog":{"supports":39,"first":1498,"honly":20,"windows":2258,"slots":37198},"authenticatedInput":"9c43b1e680d8b6ab997b1a9815e05a69a2a8ed44fa5f64a47b41bb3499269e10","supportDigest":"6b88ddd79cfa1329c3bc83fa2235e61abce5475c0ff0ae23a337ea79a41bc427","ownerPlanDigest":"c49e6951542cfb9fc94fb4a411a018b9c48ef37b7442fca68b9f6fa80b19ebab","gateDigest":"ea869d6421eb31b9f69f7834cffa3ed789f645dc3747430054e84701bc29ce2a","rayDigest":"edbaa38bb7a5bfedecdad2db758b81d85025973e16e84c765deafee650800217","windowsDigest":"5e0715246bae329b9713ce86fd3b2b78fadf7528ef442eaa713e849114c0c7ca","digest":"e5130f9cf8cac06ee1f3c5544d898463ebb4ffa4571fda1c0dfa5d7f3d157705","aggregate":{"entered":37198,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":351,"valuationBit":3569,"notDivisible":33278,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1298,"largestTestExponent":1161,"largestTestPowerBits":7920},"powerMax":1161,"receiptRowsDigest":"4afddecfc853d4a028e2de2412029c3d7795ede02b221b5b274c04399833f968"},"79-4":{"selector":"79-4","range":[160,200],"catalog":{"supports":40,"first":1876,"honly":21,"windows":2694,"slots":49032},"authenticatedInput":"9cba99fac5c947de58f486ce761ac4656a0fecb9c4641248cbae7d0bde4056b8","supportDigest":"faa99b3c164f0ae253c011ba5cc8661b6083d0f7d3273d81304a98390172583f","ownerPlanDigest":"88480e09a08366abebe37e67b8830149b7b9e0dcfb75dd42f2cee4ee1bbf483b","gateDigest":"55a4915e64aabc76edaab254f594ec636d835757e61760dafef2757703054444","rayDigest":"3840fe7e7fa67333fac8bddf7ee319db17c4127e26e50eb19f32ad1eb946161a","windowsDigest":"b53f4a11b9474929179af4ae09e16be8ca2ccde4a0be9b9ae63633544dd68193","digest":"597538acac5273e3ea18f8bf0bd5ede3b61f1b2db578a0387e827e73f2d56a98","aggregate":{"entered":49032,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":402,"valuationBit":4758,"notDivisible":43872,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":1304,"largestTestExponent":1196,"largestTestPowerBits":8157},"powerMax":1196,"receiptRowsDigest":"5082a7e5a31b926e2f173ec2a3af5f7d4117d7579673f82606853bc6154aa960"}};
const PILOT_Q=103n,PILOT_R=197n;
const sha=z=>crypto.createHash('sha256').update(z).digest('hex');
function loadBounds(){
 check(meta.bytes<=26000,'authenticated data exceeds fixed input limit');
 const data=Buffer.alloc(meta.bytes+1);
 let seen=0,n;
 while((n=fs.readSync(0,data,seen,data.length-seen,null))>0){
  seen+=n;check(seen<=meta.bytes,'oversize or off-selector input');guard();
 }
 check(seen===meta.bytes&&sha(data.subarray(0,seen))===meta.inputDigest,'input mismatch before any r-specific calculation');
 const input=data.subarray(0,seen).toString('utf8');
 check(input.endsWith('\n'),'canonical NDJSON terminator');
 const rows=input.slice(0,-1).split('\n').map(x=>JSON.parse(x));
 check(rows.length===meta.supports&&rows[0].V.join(',')===meta.first.join(',')&&rows.at(-1).V.join(',')===meta.last.join(','),'authenticated support extent mismatch');
 check(rows.every((r,i)=>r.V.length===3&&r.V.every(Number.isSafeInteger)&&r.V[0]===79&&r.V[1]>79&&r.V[2]>r.V[1]&&(r.V[1]!==103||r.V[2]!==197)&&(i===0||r.V[1]>rows[i-1].V[1]||(r.V[1]===rows[i-1].V[1]&&r.V[2]>rows[i-1].V[2]))),'off-selector, pilot, or order failure before any r-specific calculation');
 check(['first','honly','windows','slots'].every((key,k)=>rows.reduce((n,r)=>n+r[key],0)===meta.counts[k]),'authenticated selector quotas');
 return rows;
}
const isPrime=v=>{if(v<2n)return false;for(let j=2n;j*j<=v;j++)if(v%j===0n)return false;return true;};
function rawRow(Bd){
 const [p,q,r]=Bd.V.map(BigInt);
 check(p===79n&&(q!==PILOT_Q||r!==PILOT_R),'unexpected selector/pilot before raw arithmetic');
 check([p,q,r].every(isPrime),'authenticated triple primality');
 const w=p-1n,v=q-1n,B=A*w,delta=p-A;
 const D=delta*q-B,N=B*v,h=G*p*q,Nstar=A*t*w*v,d=Nstar-h,R=(N-1n)/D;
 check(h<Nstar&&h*q>Nstar*v&&h*r>Nstar*(r-1n)&&D>0n,'exact raw support');
 check(delta*q<2n*(B+1n)&&B*(2n*q-1n)>=delta*q*q&&d===D*t-p*q&&d>0n&&(N+1n)*p*q<t*D,'exact nominal conditions');
 const slack=N-D*r;
 check(R<5000n&&r<=R&&slack>0n&&vertexGaps([p,q,r]).every(z=>z>0n),'fixed support/strict small vertices');
 return {V:[p,q,r],D,N,R,slack};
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

const GATES=['oneZero','oppositeSign','shiftTooSmall','outsideOwner','valuationBit','notDivisible','different'];
function rayState(){
 return {hash:crypto.createHash('sha256'),counts:Object.fromEntries(GATES.map(k=>[k,0])),
  entered:0,comparisonOriginal:0,comparisonScaled:0,confirmed:0,largestZ:0,largestTestExponent:0,largestTestPowerBits:0};
}
function terminal(state,i,e,j,f,Q,H,S,Den,Bd,zBound,powerBound,lastFloor){
 guard();
 check(++state.entered<=Bd.slots,'frozen per-support terminal quota');
 const u=Q[j],v=Q[1-j],w=v-1n;
 const [hs,ss,us]=loc(u,f),hh=H*hs,sy=S*ss,dy=Den*us;
 const z=w*sy-hh,theta=A*dy*w-v*hh;
 const ab=z<0n?-z:z;
 const zBits=z?bits(ab):0n;
 check(zBits<=zBound&&zBits<=BigInt(Bd.zMax),'frozen per-window and support terminal coefficient size');
 state.largestZ=Math.max(state.largestZ,num(zBits));
 let B=0n;
 function rec(g,original='',scaled=''){
  if(g!=='witness')state.counts[g]++;
  state.hash.update([i,e,j,u,f,v,z,theta,B,g,original,scaled].join(',')+'\n');
 }
 check(z!==0n||theta!==0n,'both terminal coefficients vanished: unexpected candidate state');
 if(!z||!theta)return rec('oneZero');
 if((z>0n)!==(theta>0n))return rec('oppositeSign');
 B=(v*z)/(w*theta);
 if(B<2n)return rec('shiftTooSmall');
 if(B-1n<lastFloor)return rec('outsideOwner');
 if(B-1n>=zBits)return rec('valuationBit');
 check(B<maxExponent&&B<=zBound&&B<=BigInt(Bd.zMax),'strict last exponent limit');
 const y=pow(v,B-1n),yBits=bits(y);
 check(yBits<=powerBound&&yBits<=BigInt(Bd.powerBits),'frozen per-window and support power size');
 state.largestTestExponent=Math.max(state.largestTestExponent,num(B-1n));
 state.largestTestPowerBits=Math.max(state.largestTestPowerBits,num(yBits));
 if(z%y!==0n)return rec('notDivisible');
 // Direct divisor-function form and independent signed ray residual.
 const [ht,st,ut]=loc(v,B-1n);
 state.comparisonOriginal++;const direct=hh*ht+sy*st-A*dy*ut;
 state.comparisonScaled++;const scaled=(v*y-1n)*z-w*B*y*theta;
 check(w*w*direct===scaled,'direct and scaled terminal forms disagree');
 if(direct===0n){
  state.confirmed++;rec('witness',direct,scaled);
  throw Error('verified witness: '+[Bd.V.join('/'),i,e,u,f,v,B-1n].join(','));
 }
 return rec('different',direct,scaled);
}

function plan(row,Bd){
 check(row.V[0]===79n&&(row.V[1]!==PILOT_Q||row.V[2]!==PILOT_R),'physical pilot omission');
 const jobs=[],ownerHash=crypto.createHash('sha256');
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
    const owner=[i,e,ji[j],Q[j],pairFloors[j],pairCaps[j],ji[k],Q[k],lastFloor,upper,powerBound].join(',');
    ownerHash.update(owner+'\n');
    jobs.push({owner,i,e,j,Q,H,S,Den,lo:pairFloors[j],hi:pairCaps[j],upper,powerBound,lastFloor});
   }
  }
 }
 const bounds={V:V.map(num),nominal:[D0,N0,R,slack].map(num),gap:String(g),m:axes.map(x=>num(x[0])),F:F.map(num),T:num(T),caps:caps.map(num),
  first:num(first),honly:num(honly),windows:num(windows),slots:num(slots),zMax:num(zMax),powerBits:num(powerBits),pairMax:num(pairMax),secondMax:num(secondMax)};
 check(JSON.stringify(bounds)===JSON.stringify(Bd),'frozen exact plan row discrepancy');
 check(jobs.length===Bd.windows,'all owned windows reproduced');
 return {Bd,jobs,ownerDigest:ownerHash.digest('hex')};
}
function run(plan){
 const {Bd,jobs,ownerDigest}=plan,state=rayState(),windowHash=crypto.createHash('sha256');
 for(const job of jobs){
  const {owner,i,e,j,Q,H,S,Den,lo,hi,upper,powerBound,lastFloor}=job;
  const before=GATES.map(g=>state.counts[g]),oldEntered=state.entered;
  for(let f=lo;f<hi;f++)terminal(state,i,e,j,f,Q,H,S,Den,Bd,upper,powerBound,lastFloor);
  const delta=GATES.map((g,a)=>state.counts[g]-before[a]);
  check(state.entered-oldEntered===num(hi-lo)&&delta.reduce((a,b)=>a+b,0)===num(hi-lo),'exact owner window accounting');
  windowHash.update(owner+','+delta.join(',')+'\n');
 }
 check(state.entered===Bd.slots&&GATES.reduce((n,k)=>n+state.counts[k],0)===state.entered&&state.comparisonOriginal===state.counts.different&&state.comparisonScaled===state.comparisonOriginal,'exact terminal gate accounting');
 const {hash,...stats}=state;
 return {V:Bd.V,boundsDigest:sha(JSON.stringify(Bd)+'\n'),ownerDigest,rayDigest:hash.digest('hex'),windowDigest:windowHash.digest('hex'),stats};
}


check(10n*G<361n*t&&361n*79n**3n<400n*78n**3n&&79n**3n<2n*78n**3n,'fresh A37 coefficient bounds');
const expected=loadBounds();
const plans=expected.map(Bd=>plan(rawRow(Bd),Bd));
const ownerPlanDigest=sha(plans.map(x=>JSON.stringify([x.Bd.V,x.ownerDigest])+'\n').join(''));
check(ownerPlanDigest===PIN[selector].ownerPlanDigest,'immutable owner-plan mismatch before any terminal evaluation');
const receipts=plans.map(run);
const [first,honly,windows,slots]=meta.counts;
const catalog={supports:meta.supports,first,honly,windows,slots};
const sums=Object.fromEntries(GATES.map(k=>[k,receipts.reduce((n,r)=>n+r.stats.counts[k],0)]));
const aggregate={entered:receipts.reduce((n,r)=>n+r.stats.entered,0),gates:sums};
for(const k of ['comparisonOriginal','comparisonScaled','confirmed'])aggregate[k]=receipts.reduce((n,r)=>n+r.stats[k],0);
for(const k of ['largestZ','largestTestExponent','largestTestPowerBits'])aggregate[k]=Math.max(...receipts.map(r=>r.stats[k]));
check(aggregate.entered===slots&&GATES.reduce((n,k)=>n+sums[k],0)===slots&&aggregate.confirmed===0,'selector receipt arithmetic');
const supportDigest=sha(receipts.map(r=>r.V.join(',')+'\n').join(''));
const gateDigest=sha(receipts.map(r=>JSON.stringify([r.V,r.stats])+'\n').join(''));
const rayDigest=sha(receipts.map(r=>JSON.stringify([r.V,r.rayDigest])+'\n').join(''));
const windowsDigest=sha(receipts.map(r=>JSON.stringify([r.V,r.windowDigest])+'\n').join(''));
const digest=sha(receipts.map(r=>JSON.stringify(r)+'\n').join(''));
const rows=receipts.map(r=>[r.V,r.boundsDigest,r.ownerDigest,r.rayDigest,r.windowDigest,r.stats.entered,GATES.map(k=>r.stats.counts[k]),r.stats.comparisonOriginal,r.stats.comparisonScaled,r.stats.confirmed,r.stats.largestZ,r.stats.largestTestExponent,r.stats.largestTestPowerBits]);
const receiptRowsDigest=sha(rows.map(r=>JSON.stringify(r)+'\n').join(''));
const out={selector,range:meta.range,catalog,authenticatedInput:meta.inputDigest,supportDigest,ownerPlanDigest,gateDigest,rayDigest,windowsDigest,digest,aggregate,powerMax:num(powerMax),receiptRowsDigest,rows};
const {rows:printedRows,...verified}=out;
check(JSON.stringify(verified)===JSON.stringify(PIN[selector]),'immutable full terminal receipt discrepancy');
guard();
console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
