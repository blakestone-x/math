'use strict';
// A245212 v2=36: exact terminal continuation of fixed p=101 or p=103 only.
// The frozen arithmetic plan is unchanged. No p97/p107/resonance mode.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=4999, maxExponent=20000n;
const argv=process.argv.slice(2),selector=argv[0];
if(argv.length!==1||!['101','103'].includes(selector))throw Error('scope is exactly one of p101 or p103');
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

const frozenRows=[{"V":[101,103,107],"nominal":[2892,377400,130,67956],"gap":"9339801523256353","m":[5,5,5],"F":[5,5,5],"T":44,"caps":[17,17,16],"first":35,"honly":1,"windows":54,"slots":511,"zMax":330,"powerBits":2303,"pairMax":52,"secondMax":34},{"V":[101,103,109],"nominal":[2892,377400,130,62172],"gap":"8544854616395111","m":[6,6,6],"F":[6,6,6],"T":44,"caps":[19,19,18],"first":38,"honly":1,"windows":63,"slots":611,"zMax":364,"powerBits":2541,"pairMax":57,"secondMax":37},{"V":[101,103,113],"nominal":[2892,377400,130,50604],"gap":"6954960802672627","m":[8,8,7],"F":[8,8,7],"T":44,"caps":[25,24,22],"first":48,"honly":1,"windows":74,"slots":915,"zMax":441,"powerBits":3080,"pairMax":68,"secondMax":45},{"V":[101,103,127],"nominal":[2892,377400,130,10116],"gap":"1390332454643933","m":[47,46,37],"F":[47,46,37],"T":44,"caps":[44,44,44],"first":7,"honly":0,"windows":0,"slots":0,"zMax":0,"powerBits":0,"pairMax":111,"secondMax":0},{"V":[101,107,109],"nominal":[3148,392200,124,49068],"gap":"6743854570142059","m":[8,8,8],"F":[8,8,8],"T":44,"caps":[25,24,24],"first":49,"honly":1,"windows":78,"slots":963,"zMax":435,"powerBits":3038,"pairMax":68,"secondMax":44},{"V":[101,107,113],"nominal":[3148,392200,124,36476],"gap":"5013223268065863","m":[12,11,10],"F":[12,11,10],"T":44,"caps":[36,34,32],"first":69,"honly":2,"windows":108,"slots":1680,"zMax":581,"powerBits":4060,"pairMax":90,"secondMax":59},{"V":[101,109,113],"nominal":[3276,399600,121,29412],"gap":"4042354500762481","m":[15,14,13],"F":[15,14,13],"T":44,"caps":[45,42,40],"first":85,"honly":1,"windows":133,"slots":2487,"zMax":694,"powerBits":4851,"pairMax":107,"secondMax":70},{"V":[103,107,109],"nominal":[3288,400044,121,41652],"gap":"5724607291217033","m":[10,9,9],"F":[10,9,9],"T":44,"caps":[30,29,28],"first":59,"honly":1,"windows":95,"slots":1304,"zMax":498,"powerBits":3479,"pairMax":78,"secondMax":50},{"V":[103,107,113],"nominal":[3288,400044,121,28500],"gap":"3917010175197373","m":[15,14,14],"F":[15,14,14],"T":44,"caps":[44,44,44],"first":89,"honly":2,"windows":139,"slots":2642,"zMax":713,"powerBits":4984,"pairMax":108,"secondMax":71},{"V":[103,109,113],"nominal":[3420,407592,119,21132],"gap":"2904359966038955","m":[21,20,19],"F":[21,20,19],"T":44,"caps":[44,44,44],"first":72,"honly":0,"windows":101,"slots":3307,"zMax":950,"powerBits":6643,"pairMax":109,"secondMax":95}];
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
 const state=rayState();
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
    for(let f=pairFloors[j];f<pairCaps[j];f++)
     terminal(state,i,e,j,f,Q,H,S,Den,Bd,upper,powerBound,lastFloor);
   }
  }
 }
 const bounds={V:V.map(num),nominal:[D0,N0,R,slack].map(num),gap:String(g),m:axes.map(x=>num(x[0])),F:F.map(num),T:num(T),caps:caps.map(num),
  first:num(first),honly:num(honly),windows:num(windows),slots:num(slots),zMax:num(zMax),powerBits:num(powerBits),pairMax:num(pairMax),secondMax:num(secondMax)};
 check(JSON.stringify(bounds)===JSON.stringify(Bd),'frozen exact plan row discrepancy');
 check(state.entered===Bd.slots&&GATES.reduce((n,k)=>n+state.counts[k],0)===state.entered&&state.comparisonOriginal===state.counts.different&&state.comparisonScaled===state.comparisonOriginal,'exact terminal gate accounting');
 const {hash,...stats}=state;return {V:bounds.V,bounds,stats,rayDigest:hash.digest('hex')};
}

check(10n*G<361n*t&&361n*97n**3n<400n*96n**3n&&97n**3n<2n*96n**3n,'fresh A=37 coefficient bounds');
const pp=BigInt(selector),expected=frozenRows.filter(row=>row.V[0]===Number(selector)),sel=supports(pp);
check(sel.length===expected.length&&sel.length===(pp===101n?7:3),'frozen p support cardinality');
const receipts=sel.map((row,i)=>{
 check(row.V.join(',')===expected[i].V.join(','),'frozen exact support discrepancy');
 return plan(row,expected[i]);
});
const budget=pp===101n?7167:7253;
const sums=Object.fromEntries(GATES.map(k=>[k,receipts.reduce((n,r)=>n+r.stats.counts[k],0)]));
const aggregate={entered:receipts.reduce((n,r)=>n+r.stats.entered,0),gates:sums};
for(const k of ['comparisonOriginal','comparisonScaled','confirmed'])aggregate[k]=receipts.reduce((n,r)=>n+r.stats[k],0);
for(const k of ['largestZ','largestTestExponent','largestTestPowerBits'])aggregate[k]=Math.max(...receipts.map(r=>r.stats[k]));
check(aggregate.entered===budget&&GATES.reduce((n,k)=>n+sums[k],0)===budget&&aggregate.confirmed===0,'selector gate/enumeration discrepancy');
const digest=crypto.createHash('sha256').update(receipts.map(r=>JSON.stringify(r)+'\n').join('')).digest('hex');
const out={selector,receipts,aggregate,digest,powerMax:num(powerMax)};
const pinned={"101":{"aggregate":{"entered":7167,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":110,"valuationBit":526,"notDivisible":6531,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":673,"largestTestExponent":536,"largestTestPowerBits":3569},"digest":"56922dd85c434f1136711574e394421de7de6ec4efc3f1b95c129bbd304e0634","powerMax":536,"perSupport":[[[101,103,107],"094a288c1544e6d7b9651a53e6284d384cb135ec86c4e1c5ef820ec285a2b155"],[[101,103,109],"1caeaa00eeae87a7872819787af09b77ca67e9bbd649683ffae01d2f0a4de460"],[[101,103,113],"631f0d127dea55bfb14310f48210cfadd387ef9cf066c57ffaa54d140a055393"],[[101,103,127],"e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"],[[101,107,109],"8c110f3fddc93e816b51b1554547ceb8d487d5c14364f2154bc0ec9a3f3ee4ff"],[[101,107,113],"1f25404b794c2ea24b60a43f19b156bdbba80558a12cf70560eebc336b6c083d"],[[101,109,113],"38085017360bacc957e6772bf01ea58846e6a8dd4630ab94077d52aeb8fcb72c"]]},"103":{"aggregate":{"entered":7253,"gates":{"oneZero":0,"oppositeSign":0,"shiftTooSmall":0,"outsideOwner":66,"valuationBit":629,"notDivisible":6558,"different":0},"comparisonOriginal":0,"comparisonScaled":0,"confirmed":0,"largestZ":920,"largestTestExponent":712,"largestTestPowerBits":4856},"digest":"d14876510a636230035ff6d675ad125f9b89b4feb27c2c19e0702e031cd3f9b3","powerMax":712,"perSupport":[[[103,107,109],"2b3ded5a75c4b2a50358f0b9e698ff50924049c54c75b7d35ff6543b2e049889"],[[103,107,113],"e930d8e2f9c676c8c06233c76478ee87019b227196344e47e1ad50e5eaf3f4e8"],[[103,109,113],"e8e801017c7eea734be159f160a35272b61b94751073259b20df295d17aac374"]]}};
const observed={aggregate,digest,powerMax:num(powerMax),perSupport:receipts.map(x=>[x.V,x.rayDigest])};
check(JSON.stringify(observed)===JSON.stringify(pinned[selector]),'exact per-support/full terminal replay receipt discrepancy');
guard();
console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
