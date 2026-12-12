'use strict';
// A245212 v2=36: fixed p=71 exact remainder, nineteen authenticated disjoint selectors.
// Pilot (71,79,1823) and off-selector rows rejected before any raw support arithmetic.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0];
if(argv.length!==1||!/^71-(?:[1-9]|1[0-9])$/.test(selector))throw Error('scope is exactly one of the nineteen authorized p71 remainder selectors');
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
const META=[{"range":[0,80],"supports":80,"first":[71,79,83],"last":[71,79,557],"counts":[1554,38,2607,17955],"ceilings":[564,631,6300],"bytes":18141,"inputDigest":"bc376f017313015555a15dec69c46327516aefc5873150da6c02e53d0910cc2f"},{"range":[80,131],"supports":51,"first":[71,79,563],"last":[71,79,883],"counts":[2538,32,3929,54168],"ceilings":[1746,1132,11310],"bytes":11934,"inputDigest":"2485c0844c2b871dbf244c287a621bb786eb441eb0f7b5bdaa79ffd91c6afa67"},{"range":[131,153],"supports":22,"first":[71,79,887],"last":[71,79,1039],"counts":[1724,8,2576,52569],"ceilings":[2951,1498,16379],"bytes":5265,"inputDigest":"e1f0a969caf7c9fd52505630b9b0a320c81df30d0a8713d3412a71341d0f731d"},{"range":[153,168],"supports":15,"first":[71,79,1049],"last":[71,79,1151],"counts":[1367,3,2190,52734],"ceilings":[4068,1814,19943],"bytes":3588,"inputDigest":"3e23f96f9f0d5107edcfde0bb3acd0a51a08fc9e71b966878f698bf62fcc1bf5"},{"range":[168,180],"supports":12,"first":[71,79,1153],"last":[71,79,1231],"counts":[973,0,1527,52851],"ceilings":[4626,2244,24673],"bytes":2868,"inputDigest":"7381182212ffa7f88717fb4516bc575aaea31005e064cdd271bc560764954266"},{"range":[180,192],"supports":12,"first":[71,79,1237],"last":[71,79,1307],"counts":[832,0,1226,53693],"ceilings":[4640,2506,27555],"bytes":2862,"inputDigest":"49b9cc6c4383c187feaa5111b9b0dc019ccd427c998ea9b8934aebc485792f36"},{"range":[192,206],"supports":14,"first":[71,79,1319],"last":[71,79,1439],"counts":[752,0,1113,54156],"ceilings":[4170,1825,12768],"bytes":3321,"inputDigest":"1a50d367ff21abeb6e0f9f1e2c67a41027152ee2222481557465ed4f492290e8"},{"range":[206,220],"supports":14,"first":[71,79,1447],"last":[71,79,1531],"counts":[700,0,965,52443],"ceilings":[3796,1804,12621],"bytes":3318,"inputDigest":"1e0dc9ab70b08a43e909779db4c3be34ed54a810b802d4804d101aafd0c1a137"},{"range":[220,238],"supports":18,"first":[71,79,1543],"last":[71,79,1657],"counts":[888,0,1007,54619],"ceilings":[3550,2088,14609],"bytes":4276,"inputDigest":"e7c5a0aa63477b3c5cbaaaf719297020e69159f3680de3a259f792d1e5b4a4df"},{"range":[238,318],"supports":79,"first":[71,79,1663],"last":[71,83,199],"counts":[2313,2,955,19611],"ceilings":[2020,2048,14329],"bytes":18239,"inputDigest":"d0f55ce05aad623fa91574f83c6ec43ddd292b195cae6ed2d7b6b0a4216d0c99"},{"range":[318,383],"supports":65,"first":[71,83,211],"last":[71,83,607],"counts":[2596,50,4053,52952],"ceilings":[2601,1122,11210],"bytes":15024,"inputDigest":"cd2ff0cb11c8c81d3cf34ec1ac61b31efb0415065a2da8ad825078eb38058ea4"},{"range":[383,397],"supports":14,"first":[71,83,613],"last":[71,83,691],"counts":[1216,3,1873,51009],"ceilings":[4284,1814,18130],"bytes":3318,"inputDigest":"1f6317a49a11e9260878796f216e6634b0c8a4cb823180cbb9a420715655d80f"},{"range":[397,452],"supports":55,"first":[71,83,701],"last":[71,89,223],"counts":[1615,7,1728,54948],"ceilings":[4198,1910,19090],"bytes":12683,"inputDigest":"d7802727789db2e519570ab16e860311200acbc2cfb5f512641af8f185c78e4d"},{"range":[452,490],"supports":38,"first":[71,89,227],"last":[71,89,443],"counts":[1952,25,2980,54806],"ceilings":[4099,1642,14769],"bytes":8803,"inputDigest":"a6f4bfe8a052099f6b8923475215366a4b7f52c4519cf3f828893eb19587530e"},{"range":[490,543],"supports":53,"first":[71,89,449],"last":[71,97,317],"counts":[1910,17,2645,54619],"ceilings":[4048,1673,13437],"bytes":12203,"inputDigest":"a2f6d49e2d09950c693f25d4b973d0a53da1e2898c450a503ab67399c0aca32b"},{"range":[543,609],"supports":66,"first":[71,97,331],"last":[71,103,241],"counts":[2241,33,3404,51798],"ceilings":[4020,1552,13212],"bytes":15192,"inputDigest":"a551ec4eef7d453fe2d0b74b25c3cd03382bea784035f59dbcd5aeddefb3bb34"},{"range":[609,662],"supports":53,"first":[71,103,251],"last":[71,109,211],"counts":[2011,35,2960,51643],"ceilings":[4000,1545,13536],"bytes":12290,"inputDigest":"5681f7bca62e436db7baa131236c107851749da5e4b6f0fc5ad65af7e2efebd6"},{"range":[662,705],"supports":43,"first":[71,109,223],"last":[71,131,163],"counts":[1930,26,2860,51848],"ceilings":[3873,1451,10672],"bytes":10024,"inputDigest":"8b10352ae96313d7a7fb8171104a4c706d77085c18e6d7305bf74d0e9eb7d6da"},{"range":[705,720],"supports":15,"first":[71,131,167],"last":[71,149,151],"counts":[721,4,964,22676],"ceilings":[3884,1517,11024],"bytes":3500,"inputDigest":"731dd05e151f05349b657b624ae8ad6866a53b52d91810e6496ac5378154c8f3"}];
const meta=META[Number(selector.split("-")[1])-1];
const PILOT_Q=79n,PILOT_R=1823n;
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
 check(rows.every((r,i)=>r.V.length===3&&r.V.every(Number.isSafeInteger)&&r.V[0]===71&&r.V[1]>71&&r.V[2]>r.V[1]&&(r.V[1]!==79||r.V[2]!==1823)&&(i===0||r.V[1]>rows[i-1].V[1]||(r.V[1]===rows[i-1].V[1]&&r.V[2]>rows[i-1].V[2]))),'off-selector, pilot, or order failure before any r-specific calculation');
 check(['first','honly','windows','slots'].every((key,k)=>rows.reduce((n,r)=>n+r[key],0)===meta.counts[k]),'authenticated selector quotas');
 return rows;
}
const isPrime=v=>{if(v<2n)return false;for(let j=2n;j*j<=v;j++)if(v%j===0n)return false;return true;};
function rawRow(Bd){
 const [p,q,r]=Bd.V.map(BigInt);
 check(p===71n&&(q!==PILOT_Q||r!==PILOT_R),'unexpected selector/pilot before raw arithmetic');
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
 check(row.V[0]===71n&&(row.V[1]!==PILOT_Q||row.V[2]!==PILOT_R),'physical pilot omission');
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


check(10n*G<361n*t&&361n*71n**3n<400n*70n**3n&&71n**3n<2n*70n**3n,'fresh A37 coefficient bounds');
const expected=loadBounds();
const plans=expected.map(Bd=>plan(rawRow(Bd),Bd));
const ownerPlanDigest=sha(plans.map(x=>JSON.stringify([x.Bd.V,x.ownerDigest])+'\n').join(''));
const OWNER={"71-1":"a4ca71367b72e0e6cfbd2318930e76d1b8779e0a746ea7b22d3a6b886354dc0c","71-2":"92a45c6339364889e6bb50cbef47dd57012e9a5e7da7878e38797b1b0383b655","71-3":"09c2c24947bb2ac6be2d0d0ad8e74ba89ccfb22e8674d57b51dd26c4bee4d94f","71-4":"a17e7cac9dfcf7d85c759fd3a2105b98c35360b48f769f758b48a77fc4fb9e11","71-5":"c0357ccaac5035935b8a700cda330ed5e2be4e8432a76907e8727afb073a7028","71-6":"530b583fc29cb65060922762ed32d374ee86064f3eb9da5426921e3d88eb5abc","71-7":"72634b4208ac756051ef483c08ab6f35973a809822d944a18a3d39e88375e4fc","71-8":"f84fedc8d5ef42d14b8d5760871bc6d41ab7c1fc29b5d4c9c3a73ec5baca91ad","71-9":"27ff7e62a42e2be782368afc2fd6bc6066286ecfff6c33d6950d594c3eac4256","71-10":"930e536b3af95cb3a95416c7cb5e6bf332939ae1a8f1c7471edcfbd139ffbe26","71-11":"2a074d4e67f978b0b3ea13417dd9ac7e408a7bfb5356921514fe956173161a52","71-12":"3a5f9b497bbfc232dac0883f0d0fd00d10d57a83a971387cccff0767225e871a","71-13":"abb5717d91c183c06196cd90f3ae66de42bb48b438b1c87c0168ed21a4d6cd4b","71-14":"6ed3e5607ea0f6f8d0be6006f211eba5c23c7cc44e4d627bb1f50f3aa0e47c7a","71-15":"0e7bd578d623c382b4367959f9284f9ca2ccbf6df8124527a3691c2bf3528c62","71-16":"44e10c10d00448044904f6bb6ddb21fc8b8b405a9149e8cf93385762f00b8df6","71-17":"b5ac1ed62486486f22b95fe30c2ee1efc93050e910e255720eadd434fe0fb197","71-18":"560e4ed425d96b1e3be636e16c5f85bc621c0b1d9f391bfbcee4aad20d4e5646","71-19":"de39189717f874c3ba8c76ed0b32a0449247ce01ae7e9dc11d0e37e44c8a53c9"};
check(ownerPlanDigest===OWNER[selector],'immutable owner-plan mismatch before any terminal evaluation');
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
guard();
console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
