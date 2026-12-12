'use strict';
// A245212 v2=36: fixed p=67 exact remainder, 31 authenticated disjoint selectors.
// Pilot (67,83,3347) and off-selector rows rejected before raw support arithmetic.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0];
if(argv.length!==1||!/^67-(?:[1-9]|[12][0-9]|3[01])$/.test(selector))throw Error('scope is exactly one of the 31 authorized p67 remainder selectors');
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
const META=[{"range":[0,80],"supports":80,"first":[67,83,89],"last":[67,83,563],"counts":[1424,56,2391,15332],"ceilings":[435,566,5650],"bytes":18135,"inputDigest":"89fbfab31c0196d9bd53f6a64b0dcb85bb9409f7fcc7c7918c6ced591a57c7d6"},{"range":[80,147],"supports":67,"first":[67,83,569],"last":[67,83,1013],"counts":[2883,42,4624,54520],"ceilings":[1337,1133,11320],"bytes":15571,"inputDigest":"0b7184c935a5be6522e5cbace3691492e95b7e1cf0fc769d3040b2935f13849c"},{"range":[147,180],"supports":33,"first":[67,83,1019],"last":[67,83,1237],"counts":[2134,52,3239,54042],"ceilings":[2007,1461,16060],"bytes":7896,"inputDigest":"3d12467e85c3a3ad176feeed0582776965fae4e20c3b4353f54cc2961e3a3cf9"},{"range":[180,202],"supports":22,"first":[67,83,1249],"last":[67,83,1427],"counts":[1742,33,2633,52737],"ceilings":[2850,1871,20570],"bytes":5280,"inputDigest":"c263a88c4dbab4b02b9f5bfca72a58f643a6d6b858c31fbeb2c8acf1b8ba08df"},{"range":[202,219],"supports":17,"first":[67,83,1429],"last":[67,83,1531],"counts":[1539,25,2328,52996],"ceilings":[3426,2031,22330],"bytes":4080,"inputDigest":"c12da67bb931bd8c1a29cf18beb7dc59f075eff69991c09a0f9d66a9509b321f"},{"range":[219,232],"supports":13,"first":[67,83,1543],"last":[67,83,1613],"counts":[1202,0,1985,51638],"ceilings":[4165,2217,24376],"bytes":3120,"inputDigest":"b6584402a2c237f126ce9d4e5d285dc34a494e248147c8f04f2a37672f78c5ba"},{"range":[232,244],"supports":12,"first":[67,83,1619],"last":[67,83,1709],"counts":[1037,0,1675,52567],"ceilings":[4558,2461,27060],"bytes":2880,"inputDigest":"27963a2b82a7026aec92d4f52962e5f4fd8203973b4f027b4a8b1f46b807c867"},{"range":[244,255],"supports":11,"first":[67,83,1721],"last":[67,83,1789],"counts":[870,0,1363,51185],"ceilings":[4695,2739,30118],"bytes":2640,"inputDigest":"df039312af1b5363eac711588e6abefaa7b0d4c888830663af3b6d237690d6a7"},{"range":[255,266],"supports":11,"first":[67,83,1801],"last":[67,83,1879],"counts":[782,0,1204,51069],"ceilings":[4687,3009,33088],"bytes":2640,"inputDigest":"52cde6f41189651ba86c49de72cd99bed35cb53ddf452be0aae01c987f7b943a"},{"range":[266,278],"supports":12,"first":[67,83,1889],"last":[67,83,1993],"counts":[765,0,1163,54406],"ceilings":[4581,3161,34760],"bytes":2872,"inputDigest":"ec071054c92c6d7d3c2fcb7a348127ddaed2cb39b1d1dfecac48f8de5e6891f6"},{"range":[278,290],"supports":12,"first":[67,83,1997],"last":[67,83,2081],"counts":[710,0,1071,52967],"ceilings":[4487,2026,14175],"bytes":2868,"inputDigest":"00cdc57324ae1ead2bbd90ab861a62db6cceb3ca6a04d0d7fd82f07bbff0ca7c"},{"range":[290,302],"supports":12,"first":[67,83,2083],"last":[67,83,2153],"counts":[660,0,1010,51603],"ceilings":[4377,2057,14392],"bytes":2858,"inputDigest":"b9686e3bff2c9011c3031f57731c5e710ed057244d5ec2f9a9646b27c967118b"},{"range":[302,314],"supports":12,"first":[67,83,2161],"last":[67,83,2269],"counts":[637,0,958,52308],"ceilings":[4390,1744,12201],"bytes":2856,"inputDigest":"1c1eea430a4109a00b1008e06027a0a02977085822b8e7d06f38e86d34f76f7e"},{"range":[314,326],"supports":12,"first":[67,83,2273],"last":[67,83,2351],"counts":[636,0,920,52833],"ceilings":[4409,1845,12908],"bytes":2856,"inputDigest":"ab58c8318224807db233f79df4fba2048ee3b4531d0d57b2c5908c828b4a6c0f"},{"range":[326,338],"supports":12,"first":[67,83,2357],"last":[67,83,2437],"counts":[636,0,880,52641],"ceilings":[4402,1953,13664],"bytes":2856,"inputDigest":"24603e75d920e326e0c2b3f4819bf6e517a80a48e9aa8683fc7dc9a183a03ac1"},{"range":[338,350],"supports":12,"first":[67,83,2441],"last":[67,83,2549],"counts":[636,0,828,51195],"ceilings":[4352,2117,14812],"bytes":2856,"inputDigest":"9aff6715e54ade9bb1378006da611a9b4751aa9e868a6371a616e1155a8cb4e7"},{"range":[350,364],"supports":14,"first":[67,83,2551],"last":[67,83,2671],"counts":[742,0,885,54942],"ceilings":[4158,2317,16212],"bytes":3354,"inputDigest":"ce6b19cbf559cea4d178a930f87ade48f69ae00ddbd97f2bbd2f63b0ec0f9e6a"},{"range":[364,380],"supports":16,"first":[67,83,2677],"last":[67,83,2767],"counts":[848,0,921,54920],"ceilings":[3666,2409,16856],"bytes":3826,"inputDigest":"606459b9a634f52b19cd86ae3427aed92904e787231db8569db75aa837ae69d6"},{"range":[380,402],"supports":22,"first":[67,83,2777],"last":[67,83,2953],"counts":[1145,0,1051,53806],"ceilings":[3019,2269,15876],"bytes":5302,"inputDigest":"7c0da73bef99334bcf8cab013911200948d8d171cfc185cf526f3893154dd91f"},{"range":[402,482],"supports":79,"first":[67,83,2957],"last":[67,83,3613],"counts":[4023,0,895,29402],"ceilings":[1741,2299,16086],"bytes":18554,"inputDigest":"00c137f3acf36af67d0fe8594e2c7d2b9f94d5929e09a23e19e9a3df4ed878f8"},{"range":[482,562],"supports":80,"first":[67,83,3617],"last":[67,89,151],"counts":[2416,3,190,670],"ceilings":[73,246,1776],"bytes":18348,"inputDigest":"3978e00cd63302e35342025b41fd2bba1948fd6cd791ca91758aad8b45d12804"},{"range":[562,638],"supports":76,"first":[67,89,157],"last":[67,89,613],"counts":[2724,46,4284,53083],"ceilings":[2467,1166,11650],"bytes":17507,"inputDigest":"45fab5aa6865ceef373e042ec30c550d4939e27d51d5882a2534ee727649bc75"},{"range":[638,653],"supports":15,"first":[67,89,617],"last":[67,89,709],"counts":[1319,6,2013,53320],"ceilings":[4338,1784,17830],"bytes":3557,"inputDigest":"ccdd7331e34c1ce7f4dc5d28ce9aa9a5475da201fbe1852faa28f4a0c25923e8"},{"range":[653,668],"supports":15,"first":[67,89,719],"last":[67,89,821],"counts":[832,0,1110,53107],"ceilings":[4300,2124,21230],"bytes":3541,"inputDigest":"c36f5c9142442a7504b4380e00897900d1615c118135cab314d06bc06a70c24a"},{"range":[668,742],"supports":74,"first":[67,89,823],"last":[67,97,419],"counts":[2552,32,3300,53514],"ceilings":[4118,1887,13202],"bytes":17017,"inputDigest":"515338fda36bb01fe07c47e0a6a79398371e2dde79fb75204eed7dd671264af2"},{"range":[742,799],"supports":57,"first":[67,97,421],"last":[67,101,347],"counts":[1970,23,2824,54152],"ceilings":[4122,1787,16074],"bytes":13153,"inputDigest":"55c0284952def4eb72286e97e41b4bba17c513f8d871693d762a2dcefd466f71"},{"range":[799,850],"supports":51,"first":[67,101,349],"last":[67,103,331],"counts":[1946,19,2857,53773],"ceilings":[4072,1711,15156],"bytes":11789,"inputDigest":"e0f10782b9bb0973e35cb5efdfa581f82068b524b5db15e995deb514956b054e"},{"range":[850,914],"supports":64,"first":[67,103,337],"last":[67,109,193],"counts":[2044,31,2992,54740],"ceilings":[4026,1617,12915],"bytes":14778,"inputDigest":"15ec1b66e63e3d42d7e0ee18e8a8206357b2bd905b51fb439d699e646d0e54e3"},{"range":[914,961],"supports":47,"first":[67,109,197],"last":[67,113,257],"counts":[2064,24,3158,54399],"ceilings":[3928,1601,11502],"bytes":10873,"inputDigest":"cb53ba544376f51627bb58dd965d03edced00cfa7cc41ebd4c24bcaa06618c4f"},{"range":[961,1006],"supports":45,"first":[67,113,263],"last":[67,137,173],"counts":[1953,20,2912,52809],"ceilings":[3731,1638,13096],"bytes":10457,"inputDigest":"f8ff77c523750b9717ec0412bbd485fb34c1e0b21c3fb3a50ca61fa22b633bdd"},{"range":[1006,1033],"supports":27,"first":[67,137,179],"last":[67,157,167],"counts":[1327,11,1813,41502],"ceilings":[3884,1589,12128],"bytes":6319,"inputDigest":"050a307c73c63dd5628e1703d3cf6f9caa1238351b6bc7ef1a8136d006db2ee8"}];
const meta=META[Number(selector.split("-")[1])-1];
const PILOT_Q=83n,PILOT_R=3347n;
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
 check(rows.every((r,i)=>r.V.length===3&&r.V.every(Number.isSafeInteger)&&r.V[0]===67&&r.V[1]>67&&r.V[2]>r.V[1]&&(r.V[1]!==83||r.V[2]!==3347)&&(i===0||r.V[1]>rows[i-1].V[1]||(r.V[1]===rows[i-1].V[1]&&r.V[2]>rows[i-1].V[2]))),'off-selector, pilot, or order failure before any r-specific calculation');
 check(['first','honly','windows','slots'].every((key,k)=>rows.reduce((n,r)=>n+r[key],0)===meta.counts[k]),'authenticated selector quotas');
 return rows;
}
const isPrime=v=>{if(v<2n)return false;for(let j=2n;j*j<=v;j++)if(v%j===0n)return false;return true;};
function rawRow(Bd){
 const [p,q,r]=Bd.V.map(BigInt);
 check(p===67n&&(q!==PILOT_Q||r!==PILOT_R),'unexpected selector/pilot before raw arithmetic');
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

const residualRows=[];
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
 residualRows.push([Bd.V,i,num(e),num(u),num(f),num(v),num(B-1n),String(direct),String(scaled)]);
 if(direct===0n){
  state.confirmed++;rec('witness',direct,scaled);
  throw Error('verified witness: '+JSON.stringify(residualRows.at(-1)));
 }
 return rec('different',direct,scaled);
}

function plan(row,Bd){
 check(row.V[0]===67n&&(row.V[1]!==PILOT_Q||row.V[2]!==PILOT_R),'physical pilot omission');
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


check(10n*G<361n*t&&361n*67n**3n<400n*66n**3n&&67n**3n<2n*66n**3n,'fresh A37 coefficient bounds');
const expected=loadBounds();
const plans=expected.map(Bd=>plan(rawRow(Bd),Bd));
const ownerPlanDigest=sha(plans.map(x=>JSON.stringify([x.Bd.V,x.ownerDigest])+'\n').join(''));
const OWNER={"67-1":"94a56742f73725a36f5eaf829f9058eeed975b52c1c1c2d1effeb5e17bc726a7","67-2":"e1272fdc4520ed8c845797237bed17857c8301c0cd2292a5d8a58dea353bec8c","67-3":"42602e04c88aef963808a30a43e69c35b5cd03a544508240c0a4b91f0fcda850","67-4":"0cdfcf24fb1141c48e0ac86385c173b8fc690ad97bf5b1c23c42f6ee6d8f83eb","67-5":"d8dfb53c049fc47bacf8e50be1548005aec72554da35e5e4ee73911122739962","67-6":"eb036544e7eec0e88167f04cc00c03cd75e673b88f6f3a29c153c82a68980085","67-7":"da55747657bd9ce7e3ec18554728e2fd75dc5d51f2896a68753029901a3afa6f","67-8":"77427749ab9a3816d80af8cd85daf049563d8a5bc879de58f910a01d0d311bfe","67-9":"eb4a4536a883ce2c8619210d7371ed96fcd969930c1fcd5f234c30999ff34a36","67-10":"cc1b178508681d603328c112932ae8e06c839708065fd7a0fcba6f8d9a8cf3e3","67-11":"c875f44a720c06b87eef2eb9425356883b08d9023601cb2e044b0c2b172092e2","67-12":"35420c39a1e10fc304885592aa22edf7d86324a3ef8ec640dde46e81d38b2406","67-13":"97e3d2539a72539729f47ee18b343ccb3f8f3110aa9eb62e6e80a5d66a29db2f","67-14":"805745a77aa5f22d38fc54ac7c55c0967ba9c098b7589ce4e69547790f6d92f6","67-15":"6becc9fd492253331cbdb8edaf0031c0b522b61e37d4a832186271d35682cef5","67-16":"95f0406d582a8312c5062d5d210b732d674a77e111c5cb589893d94e8b0c6899","67-17":"bb80f7ddf1e53de83ae236c9d30c1dc30020396bb3121049c0873d7e6f89f5eb","67-18":"e1fcd1261819df2daf87c9b431261483bdc0d24046460091b1e587c56aee299f","67-19":"bc2d94ed4b72bb6af2bab25f6c8bd65e4027b997b38c154bad05130d54b77f4d","67-20":"f190b55debddcb0e0e07b653517cd5d73bca2e7443908ce5495b6cbf98ff433b","67-21":"7f84aee21310c610209d37baf0dd2a4938beeef44ff7c721384432fcd9e18737","67-22":"dace7d524e7a0441653824824f286a9383dd3126c28b09b6d53d7e094bcf53f0","67-23":"16179d771e1a26f0eb67973745afafa4cfafd2a1b306933332f3e93ec4f8d556","67-24":"dfa0e76fc5a42f01239027d2747cbd2a7b8cbd0cd5865ae139c88f15b151d292","67-25":"a4c081ec54dbcc22ab046de1537a86e29ae8d6498ed4fa102a3a9f61d8580569","67-26":"58e975e224bb2427ba3ff84c0a2f93fbae927133ec4d19b497f72f89f3551c73","67-27":"8ae537ed0fde1ecdf80cf1c8887be8d424f6a10a616069e8ee165a4a6bad27ab","67-28":"76a3faf05f5511eefcec6955b11686a6f420b302a3c60d5a25ec266a1c312520","67-29":"73b1e6b0b2db010fcd00e00858b8130f0084bdb2bbe704d34a90f36748a3b5f0","67-30":"bc34f65fbbaf22a7d4dc1377d4bada6a3f79318aa4d2cfc0a8e05d4f5f6e1b2f","67-31":"23f610d7295e08fb422fe7a7d3926ab8a2186c93a84e773d6bf21db2afe3ff94"};
check(ownerPlanDigest===OWNER[selector],'immutable owner plan mismatch before terminal');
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
console.log(JSON.stringify({...out,residualRows,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
