'use strict';
// A245212 v2=36: fixed p=61 exact remainder, 27 authenticated disjoint selectors.
// Pilot (61,101,1013) and off-selector rows rejected before any raw support arithmetic.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0];
if(argv.length!==1||!/^61-(?:[1-9]|1[0-9]|2[0-7])$/.test(selector))throw Error('scope is exactly one of the 27 authorized p61 remainder selectors');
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
const META=[{"range":[0,80],"supports":80,"first":[61,97,101],"last":[61,97,571],"counts":[1637,38,2727,19776],"ceilings":[624,622,5970],"bytes":18267,"inputDigest":"409ac6f87a7de001e7fec28278724ae025f745ac08a8d1a2080533688e22751a"},{"range":[80,128],"supports":48,"first":[61,97,577],"last":[61,97,883],"counts":[2493,19,3854,54902],"ceilings":[1869,1150,11490],"bytes":11272,"inputDigest":"1e58e169aea4817e3dd34ed8ce8ce85b828038ad0745fe893281dbc4ba01692d"},{"range":[128,149],"supports":21,"first":[61,97,887],"last":[61,97,1033],"counts":[1706,15,2552,52649],"ceilings":[3164,1580,17369],"bytes":5046,"inputDigest":"c927733cf8d02f298a158f1bb4cce791612a78998b71114af426124b9d3b8ed0"},{"range":[149,163],"supports":14,"first":[61,97,1039],"last":[61,97,1123],"counts":[1314,11,2083,51038],"ceilings":[4136,1886,20735],"bytes":3361,"inputDigest":"b43f4be2c82f9b236a9b1d47dc988cdb9469cbbd078f90c5d2f86b9f82a9bc71"},{"range":[163,175],"supports":12,"first":[61,97,1129],"last":[61,97,1223],"counts":[1010,0,1603,52955],"ceilings":[4497,2019,22198],"bytes":2880,"inputDigest":"c0de303b84e7e14248ec5ebb1e0f68e58ca147561f7f83df4725aecec88f411f"},{"range":[175,186],"supports":11,"first":[61,97,1229],"last":[61,97,1297],"counts":[791,0,1224,52272],"ceilings":[4918,2433,26752],"bytes":2640,"inputDigest":"d76686105573a1e0e06f79fd3717c305289f720000a47e9ea478c99b408dff4b"},{"range":[186,197],"supports":11,"first":[61,97,1301],"last":[61,97,1399],"counts":[704,0,1020,53044],"ceilings":[4955,2544,27973],"bytes":2621,"inputDigest":"fb3435bf90667f32f18cf2b07b6c823906ca4a855731914c7c6de80f9929423a"},{"range":[197,210],"supports":13,"first":[61,97,1409],"last":[61,97,1483],"counts":[685,0,922,54177],"ceilings":[4391,2008,12313],"bytes":3094,"inputDigest":"0bd3fec1c51f4d086ad32cc220aee2bbae65d20c20bbcab65ded042774c07358"},{"range":[210,226],"supports":16,"first":[61,97,1487],"last":[61,97,1597],"counts":[813,0,917,54742],"ceilings":[4021,2144,14441],"bytes":3840,"inputDigest":"43282d986b7a8812283ee8b288cc204221fffbf18b97517e2b5b15d1f4c50d3a"},{"range":[226,306],"supports":80,"first":[61,97,1601],"last":[61,101,277],"counts":[2316,12,1324,29190],"ceilings":[2390,2204,13552],"bytes":18594,"inputDigest":"316849f2326dd992b70d41ea2577c8e56625f40021217c8d75cbbebc9d2b4bef"},{"range":[306,368],"supports":62,"first":[61,101,281],"last":[61,101,661],"counts":[2649,39,4155,54362],"ceilings":[2185,1104,11030],"bytes":14492,"inputDigest":"1fb4276e2efd6237ca2788f4ff102ac1ca4298f2ece54de007103ec49a706b9f"},{"range":[368,384],"supports":16,"first":[61,101,673],"last":[61,101,773],"counts":[1437,4,2186,54503],"ceilings":[4246,1562,15610],"bytes":3832,"inputDigest":"e2d963124de3a0590b6b260ed6d5015fbdb3e132ab7b3f5a4d3b3af9403e5ecf"},{"range":[384,396],"supports":12,"first":[61,101,787],"last":[61,101,859],"counts":[859,0,1279,54505],"ceilings":[4699,1974,19730],"bytes":2864,"inputDigest":"8d8a8c46a51d2df3cdffdbd4330daff3e865d59dad027c5aebc2d9efc5f96d6c"},{"range":[396,466],"supports":69,"first":[61,101,863],"last":[61,103,313],"counts":[1832,13,1940,54980],"ceilings":[4551,1993,13041],"bytes":15977,"inputDigest":"4a3fada7098517015bee7c34eb893b3934f866e97cc860148e6d3e5842770401"},{"range":[466,513],"supports":47,"first":[61,103,317],"last":[61,103,613],"counts":[2304,32,3574,52490],"ceilings":[2852,1187,11670],"bytes":10979,"inputDigest":"c8e8a0bbd0e6cf819bc04b17b1eb92aecdc74d34af5bfa1f13b983637fbd81fa"},{"range":[513,527],"supports":14,"first":[61,103,617],"last":[61,103,701],"counts":[1241,3,1896,53507],"ceilings":[4447,1731,17300],"bytes":3332,"inputDigest":"3c6a2c984bb4f3667aa502f4f87fde6f68d71f6d91f88ad8d4ef898f612af60b"},{"range":[527,543],"supports":16,"first":[61,103,709],"last":[61,103,821],"counts":[882,0,1053,54484],"ceilings":[4669,2109,21080],"bytes":3809,"inputDigest":"1589718f8282563a7c13b5436d8df42745dab3c40e6fb9880d015d213d8d10ba"},{"range":[543,623],"supports":80,"first":[61,103,823],"last":[61,107,503],"counts":[2648,38,3734,48877],"ceilings":[3042,1944,11658],"bytes":18455,"inputDigest":"52ccab5ce426debc58d340cde67dfd7e30c34fe7bd15f85f008299b13081c8f8"},{"range":[623,637],"supports":14,"first":[61,107,509],"last":[61,107,601],"counts":[998,1,1385,54579],"ceilings":[4471,1847,18460],"bytes":3325,"inputDigest":"608ba5fd23135950e9fd2f376ae07fb974dd72cda9637d3ae045af4ca8d3e626"},{"range":[637,710],"supports":73,"first":[61,107,607],"last":[61,109,463],"counts":[2513,36,3569,52361],"ceilings":[3096,1844,12747],"bytes":16868,"inputDigest":"5e1c6574ea5559c44b2830af1585e604570920d4d4cddc197be33319a4dc6731"},{"range":[710,764],"supports":54,"first":[61,109,467],"last":[61,113,311],"counts":[1784,20,2471,54575],"ceilings":[4403,1839,18240],"bytes":12487,"inputDigest":"9d96b3150b82e1be421716398ac3bc46f72607802e4e6c0a0146f97835ca3811"},{"range":[764,786],"supports":22,"first":[61,113,313],"last":[61,113,443],"counts":[1517,17,2265,53497],"ceilings":[4406,1670,15021],"bytes":5176,"inputDigest":"e377ad479ea97b2dd4053c9d666e1d4aa2ea959648215f2e8a18cc63ae9e8150"},{"range":[786,839],"supports":53,"first":[61,113,449],"last":[61,131,163],"counts":[1867,24,2574,54899],"ceilings":[4186,1773,13230],"bytes":12267,"inputDigest":"d3af369a54a6759c31fa670095077d9b283d1d631e5d830c99f3550b5db86a0b"},{"range":[839,885],"supports":46,"first":[61,131,167],"last":[61,137,241],"counts":[2005,30,3051,51724],"ceilings":[4098,1754,13440],"bytes":10663,"inputDigest":"9a57603203634fdb5b7af06e460afc06fd56cfb29105b7205f939437f3905476"},{"range":[885,929],"supports":44,"first":[61,137,251],"last":[61,149,223],"counts":[1918,22,2744,54792],"ceilings":[4036,1765,11824],"bytes":10257,"inputDigest":"09e321ca849ffbbdacc68d8ecc8f02555fcfe451ccd556ca7e9199046646201c"},{"range":[929,966],"supports":37,"first":[61,149,227],"last":[61,163,193],"counts":[1806,18,2543,52516],"ceilings":[3835,1722,12648],"bytes":8642,"inputDigest":"40030cb07f4e2069573d351e5edb402ad9dda6084e3029d17548876e2295d7f7"},{"range":[966,982],"supports":16,"first":[61,163,197],"last":[61,179,181],"counts":[901,2,1153,35160],"ceilings":[3971,1654,11504],"bytes":3779,"inputDigest":"3e3a9a51dd08656fbcf224b5c2b077157b4bc803944d9aabdbdd0fff56a73b78"}];
const meta=META[Number(selector.split("-")[1])-1];
const PILOT_Q=101n,PILOT_R=1013n;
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
 check(rows.every((r,i)=>r.V.length===3&&r.V.every(Number.isSafeInteger)&&r.V[0]===61&&r.V[1]>61&&r.V[2]>r.V[1]&&(r.V[1]!==101||r.V[2]!==1013)&&(i===0||r.V[1]>rows[i-1].V[1]||(r.V[1]===rows[i-1].V[1]&&r.V[2]>rows[i-1].V[2]))),'off-selector, pilot, or order failure before any r-specific calculation');
 check(['first','honly','windows','slots'].every((key,k)=>rows.reduce((n,r)=>n+r[key],0)===meta.counts[k]),'authenticated selector quotas');
 return rows;
}
const isPrime=v=>{if(v<2n)return false;for(let j=2n;j*j<=v;j++)if(v%j===0n)return false;return true;};
function rawRow(Bd){
 const [p,q,r]=Bd.V.map(BigInt);
 check(p===61n&&(q!==PILOT_Q||r!==PILOT_R),'unexpected selector/pilot before raw arithmetic');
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
 check(row.V[0]===61n&&(row.V[1]!==PILOT_Q||row.V[2]!==PILOT_R),'physical pilot omission');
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


check(10n*G<361n*t&&361n*61n**3n<400n*60n**3n&&61n**3n<2n*60n**3n,'fresh A37 coefficient bounds');
const expected=loadBounds();
const plans=expected.map(Bd=>plan(rawRow(Bd),Bd));
const ownerPlanDigest=sha(plans.map(x=>JSON.stringify([x.Bd.V,x.ownerDigest])+'\n').join(''));
const OWNER={"61-1":"57767f58addbe5953f423eccd513cb2557bb06d0aff10a026cedb2fb974a5d1a","61-2":"2880ed5108380c16e9bee4f4c2eb5389a6fd4946ed3aae2ab253c55de4b9a8c6","61-3":"e02978dbad7e6158e743ad6fadb42492dc55176163ea7444fcdd52b4366ecfa4","61-4":"c24eaddcf1f739d177ca5349893ac0e16ecdefe8fb8ebc66049e423c4ab83c45","61-5":"f48720c160fedfe2b7214317d31bcf1e5dcfc88c5d80fe10371689cc0fd23e59","61-6":"0c8b2cadcc028e052377755e6891ea7a2a3b1f95e7a63fd84363ab44d4261d32","61-7":"64915918ed7531dab5e13d7fa219e3d9ae407c62904e61345d963817165982df","61-8":"fb21dfa70f4d933340cb426783cf367b2ac1adf735a6ce4cf834539619716c6b","61-9":"a6a2cd2da9a1bc02378f0afaa7f3ccfa8a9d57c9a2d407827515ba2316f1f4b5","61-10":"683f5e69ee29e61d70e3b07d1e293821d017552e0bd715f37ac70d4a5bb16b47","61-11":"fed06deeaeec44a5bb36268a1f3ddc58afd4930a9db02576113f97d29617a8d0","61-12":"c47bc278f413d824a5ae992afcd9477ff4befd2447a9ad59b897a51afcd3b64a","61-13":"3688b26d9571fedc430557d2ddea042b42797db243ebe09040f9a4af5cbef7a8","61-14":"d056d7973ba1fbbe45233f2d39e8bed0fb9eb28f3f1cedb9a830dd334a9f24f9","61-15":"c7c9a948a6fa76767d62e8a426186e55726cf3bd1855dbabbb3355148ffd54ef","61-16":"6b84eb1610c882fd308a58787e2407e7f880fe7b195c72ff112924d42ed4ca14","61-17":"60d7836792b671c469cc7e3280ff2b00f50864c942cc79a2da711d99e339cd6a","61-18":"51f4a1294b8d02fc5c22f7318397112fe5179cda905de4cc49ffea4a46437c67","61-19":"4d9fb78868ea573b4ad912635b766f76e9b7cf1f91309380bb9bdbddcd524279","61-20":"739bb8567f1e20cd662069eab8bbbaaba18b02c96dea22025ff7d3da9f40ff8f","61-21":"595e30fd5a9616df3df7687b790f4fd47c54fd587630d7e245b1ba8adf746479","61-22":"30edb14a6f3149ee8960129a46cd6a84026fbc2e035464ed6b0029b50aedee39","61-23":"628714671456b0458928301b7689f356c28b65208a9a8d66e9b53878aee44a8e","61-24":"2c734f6870a8cfc2a86babe5411039b47bffe221a082b198a67032349edc7d26","61-25":"f1e13f44e0bccb424faac38c473a4e98ee4e062a2820a648ace1826b08d6eae9","61-26":"49a398cea364673f5c2b12b7308d7e884d47fc56308ea240614f5e804aa62a51","61-27":"0296d01b9b0a72c833ef22d32b431cbc3789eaa590e675d7418707ce2d5980f2"};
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
