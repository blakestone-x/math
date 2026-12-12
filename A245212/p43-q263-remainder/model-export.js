'use strict';
// A245212 exact v2=36: only candidate-free p43 q263 negative-near remainder. No terminal mode exists.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const LIMIT=16964, maxExponent=20000n;

const argv=process.argv.slice(2),mode=argv[0],blockNo=Number(argv[1]),packetNo=Number(argv[2]);
const ORIGIN=[{"lo":0,"hi":80,"bytes":22771,"sha":"359c74b85cf0720ef73a0ff2c5589a79f5606ba43e8de8ed2aa4051832ec9632","rowDigest":"d2e432eeb7d567c92de9eb94caa235cdc6e7ae9c86ea19b2609e13fb99b34ab3"},{"lo":80,"hi":160,"bytes":23017,"sha":"a5436b9ef3311646b807b6cdf88849024168cc011190b120e1c1b6118dccbca3","rowDigest":"65d1ee22a55e1791f7f13194d44ba8c60a117026ff3b29cc20613330df5b50d4"},{"lo":160,"hi":240,"bytes":23449,"sha":"4fcbcea646bed7c009201a3932db0dc9312a8208d79805e90e142c9a2c9f5875","rowDigest":"8d3a50a8a1fa8184e5baf3b374db4837494d0966d929a7ab73e9ad7e7c5185f5"},{"lo":240,"hi":320,"bytes":23681,"sha":"4496fa2e75277466ad43bdc0efbd20c3261f90751c948994b6fc02d7220c92ae","rowDigest":"8e3e6f0c66b1dc47739acde07c62128c3416d361741279b75a196272d774976e"},{"lo":320,"hi":400,"bytes":23866,"sha":"34b4ea484c7dcb35ea48244e588dbb6a607a37c1632b60f560d254b66952e207","rowDigest":"244e030bd389f2c1c0423ec606cf8865a088c0472da7933df79c1c391cf4c465"},{"lo":400,"hi":480,"bytes":24008,"sha":"6224aa0f6098f890f7b6cc2da6ef18e010ab449083dc0e4007b1c3279c0e8e30","rowDigest":"652124f8e14da5df6c0be16c5bf6ec0e5b6b9c26ec7ed5430b0e86a9a69d2db2"},{"lo":480,"hi":560,"bytes":24075,"sha":"72236cd65d5764ee60161ab65b866a04bc420c5fff6c755483c9f66690e19c67","rowDigest":"1a3167dd6fc1730eec3ecd8627c98ab1723ad1c2241443b5bff3acbcc81726ba"},{"lo":560,"hi":640,"bytes":24095,"sha":"43b03c924872c94768a9f1581b4e4bc7cb4385415e29be766601c0c5b25d01f7","rowDigest":"dbf71ecc669a8bbdebd1abe09c2044e3feb479e1b15bfa94b30a005196c73a44"},{"lo":640,"hi":720,"bytes":24027,"sha":"e61515558b77f4dd18aae593f914b803617f81b9233569f3f97948f8dc21a162","rowDigest":"cd6c44c1c82c222f2aa8cd51a71608bb519b92b62901760402a577cef46e0eca"},{"lo":720,"hi":800,"bytes":24067,"sha":"50cd17927fec360329dcb19f0a5444b6c4d796089aa4bc6b1e447968c1d646f0","rowDigest":"e5b9f3d18811b0e48724642116594616269217f8fe1315267e318c586b1b1dee"},{"lo":800,"hi":880,"bytes":24088,"sha":"c1b0737ac234732eabda1c3f7efc7ea28634bec9c30259bfde7c29a8a3d410ec","rowDigest":"4046da915a7dd0430093dd2243b4cacde53ec44652fffcb53ec69a908669dc13"},{"lo":880,"hi":960,"bytes":23958,"sha":"0876e1951a4d2212ca398c37e3221b08b3a96503558ff0865d48b453340188c7","rowDigest":"6ea2ce51d662de16f9661afcfaee73dfebb204d27129c6321f2098f6561c678f"},{"lo":960,"hi":1040,"bytes":23872,"sha":"2d669e8bba04e175ef1e4e2c80dce9358d84cf27b4727dbf7ed527e7c7d8266b","rowDigest":"798481a318e32567b4f5e6d3b877405a6d4777a0d49777b1d3c50683cc98631d"},{"lo":1040,"hi":1120,"bytes":23777,"sha":"05b6337b0d5956e29c97e4fca12ae87e436109503bd7dd05665cc8824d97b5ee","rowDigest":"a2af0683c2b251dcecb6e9c61f2c86544d04413c956f8aba5f386bfcfaf7ec00"},{"lo":1120,"hi":1200,"bytes":23805,"sha":"a52c90a56cd6cd23ddd16287b66a415b6859c5f2f9c61d5dd659877faadd8275","rowDigest":"9eda0a9222217b3d97c7a6ffb8b9abda49469168ff4c8ed4b0b5032b46bbeed4"},{"lo":1200,"hi":1280,"bytes":24007,"sha":"21082fc7329162676b4ef539c2bfcd046e275673aeedee95bfb2c5b788f06336","rowDigest":"d937431695218ba17b2b27f933b0b23876af1e38619d17726a2a8a927a399b53"},{"lo":1280,"hi":1360,"bytes":24019,"sha":"0b2ddfde5e69da64b931b9f2de5c7204d30a0f616c78d70a5f21ddf6d1dc9144","rowDigest":"35674657c2293357897e001cc5f1ffe2d7addab525739855ea97503005dc2479"},{"lo":1360,"hi":1440,"bytes":24158,"sha":"8ead4a7ba360b6fe022976c6e06aaa0e67a328aef735f1c10899cedc89f38736","rowDigest":"7033ff92fd7b20374d4e4a69471b9547977fa3def68c24a4f2cd5fdba1279738"},{"lo":1440,"hi":1520,"bytes":24208,"sha":"afb873754bd5059c5557d6b8904c1a9382da76e0da5c9547dfe4629dab3b152c","rowDigest":"cea2cc4caa2630d8637558cb0702ed575fee55fad196f18e728c1826e1ac955c"},{"lo":1520,"hi":1600,"bytes":24072,"sha":"8d5ea6368044c7ce950e37678c91d19274b6926b81cfacc77f850ca485aabdca","rowDigest":"8d2fc9761fa5145aeda56c0e3cf39d24b01049848f1778a31315c6de3e02add7"},{"lo":1600,"hi":1680,"bytes":23167,"sha":"8ea4f9fca351150a65575a710af38f4374387d871039993393c86e5756f7bfc9","rowDigest":"8a2e25efd7ab91b3900ba563fbd265703f395cb39bb9b5d41ad891845ada0f98"},{"lo":1680,"hi":1760,"bytes":23111,"sha":"ffefae7c1d1c274b1d890ef35e925b5b2e9c2659ec5e6e654991e9c5bcd19764","rowDigest":"8879c8e6f4a37644212c343d1d8c75798c768efedcae84482f254c59c7c99eef"},{"lo":1760,"hi":1840,"bytes":23293,"sha":"c288b4cb0a8f084eef9cd31b73428794b5ad0309ce90efc8a888fe65b5cb79a0","rowDigest":"77b2b97397974ae90343d3674cdef2110d36dd27e870bfea24c8ffdb91de5329"},{"lo":1840,"hi":1900,"bytes":17604,"sha":"06657e875c0710bc7e536df98cda637333f3b19a0eb336569c552e42b1ff2b20","rowDigest":"c4a52337c3c19ca3b8623787fd2345e4c13f7932d84a1a74cccda58636684f8d"}];
const PILOT=1611, MAX_ROWS=80, MAX_WINDOWS=3000, MAX_SLOTS=55000;
const PRE_MODEL_SHA=["b29f20b33d0c2f2d2d499d9c57c37539d911d2bca7a5969da5770d321856a2c9","ef6fa0dcf287ca361584f1bbfce4030f824c06dd4e7ac2bf150db8a7ebc0f3b8","5d1e6a8d8944a3a084c0ed807c8cf4a0e6f9e11c3572b25d0d8c313f33632748","9721b51fcfa6655fedc0a19cf4af2d0753873c01d48825418565b48feec5c055","3af5d9a29fa39ee653eec7d3d34522003adfbc3f4aee8e5d95c4389748203e66","29b9a3b551a6702e7724331a2e019ebe39efa304f9b6541569179b0c757383ac","330cf198b7ce568b6d45bba49ddb896c3895d2e13083d6d84e1cfc2a044e1369","0d663d23759fc79b3d4454b540fed8913b7b8b07f6b40e69142a87846d7b1241","04f9f4ff69188fa7f3823afb13071df56077d31eef1793a20032e124d5cb1eab","719115b1d559f6162aa1529c4bdd5480232bc0bed4367ef4c1d3bf9af480f8ee","82d21e3fdcce67451d404460e91d2a016a3bfbd610fe6381aa4d2275c963c825","80a324ea1293d46c7c36443d55cabbc4712570d8f17a4ac01c4d8b38e2e89fd9","00e318a6dc39c0c6b9b41a24574afff60c686cb67342ba35d1b871cc4aab005c","f6e0903d1604f8513270054ef4baf74b6efce76d92914c47b0d87372d29516b8","7fdea2336a7956b53549d1ad3686af9d3828cf5defb743334fcff182728f3be4","22a52fa83dc055a4a47570dffea872e9f459bc7ec116eefaee9f28ee640b0a95","e3d09d4d8ba28a4751a1865da943fab74fe7f3def9db558e0d8bb79fa341ef24","87ce85f68707802bcdfc830149d277a2548141f1c05d3b733a30add035a3e560","7e51b26f04a4c7fef49ee225619b334976e1c85f842983a4a09694d05a4d8621","4ec5f00bd39d150f8975794fa1ef31cfa05f121b7eedb2277e71eefd4a6c29fc","e623b291e82f4b30bce1e58b99dc45ea09eafb56dcb1063c1aefd5dfa9c6433f","02c110dd4af7408c5888d446d5abd84365324551d4f72c500886cd83eeee187d","2b40ab3d288b29271177fd1a8eae2b4b83d4b36610cef6a48a0d04e7313476ba","ebf8ef9d9a43138b4633370f2eb76a0f66d592d35f5624f753d3553dcc087d5e"];
if(!/^(?:[1-9]|1[0-9]|2[0-4])$/.test(argv[1]??'')||!(mode==='model'&&argv.length===2||
 mode==='owners'&&argv.length===3&&/^[1-9][0-9]?$/.test(argv[2]??'')))throw Error('scoped q263 candidate-free block model or owner export only');
const origin=ORIGIN[blockNo-1],budget={"first":131101,"honly":405,"highFloors":29631,"retiredWindows":2209,"retiredSlots":240961,"windows":130746,"slots":7906684,"zeroFirst":23,"zeroSlots":288,"maxZBits":9443,"maxPowerBits":122746,"maxPerSupportSlots":9879,"maxPerSupportWindows":180,"maxPairCap":368,"maxSecondCap":1479,"maxAxisFloor":4567312};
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
function rawNominalBound(V){
 const [p,q,r]=V,w=p-1n;
 check(p===43n&&q===263n&&p<q&&q<r&&r<=16964n&&V.every(v=>v>2n&&sieve[num(v)]===0),'exact authorized ordered primes');
 const B=A*w,delta=p-A,D=delta*q-B,N=B*(q-1n);
 check(delta>=4n&&D>0n&&p*(B+1n)<delta*t,'negative mixed nominal condition');
 check(delta*q<2n*(B+1n)&&B*(2n*q-1n)>=delta*q*q,'nominal ordered second bound');
 const theH=G*p*q, norm=A*t*w*(q-1n),d=t*D-p*q,R=(N-1n)/D;
 check(theH<norm&&theH*q>norm*(q-1n)&&theH*r>norm*(r-1n),'raw three strict support tests');
 check(d>0n&&d===norm-theH&&(N+1n)*p*q<t*D&&(N*t-1n)/d===N/D,'nominal last floor');
 const slack=N-D*r;
 check(R<=16964n&&R===16964n&&r<=R&&slack>0n&&vertexGaps(V).every(x=>x>0n),'fixed scope and four strict vertices');
 return {V,D,N,R,slack};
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
  if(width(c)<bestSize&&c.every((e,i)=>e<=floors[i]||e<maxExponent)){check(accepts(c),'invalid harmonic cut');best=c;bestSize=width(c);}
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
function plan(row,Bd){
 const owners=[],records=[];
 const {V,N:N0,D:D0,R,slack}=row;
 const W=V.map(v=>v-1n),N=G*V.reduce((x,v)=>x*v,1n),g=t*slack+V.reduce((x,v)=>x*v,1n);
 check(g===N-A*t*W.reduce((x,v)=>x*v,1n),'native and symbolic gap');
 const axes=V.map(v=>axis(v,N,g,true)),F=axes.map(x=>x[1]),T=prefixTop(V);
 check(F.every(f=>f<=BigInt(budget.maxAxisFloor)),'frozen band symbolic-floor guard');
 const caps=pickCut(W,N,g,F,T,12n);
 let first=0n,honly=0n,windows=0n,slots=0n,zMax=0n,powerBits=0n,pairMax=0n,secondMax=0n,highFloors=0n,retiredWindows=0n,retiredSlots=0n;
 for(let i=0;i<3;i++){
  const ji=[0,1,2].filter(j=>j!==i),Q=ji.map(j=>V[j]);
  const minSecond=ji.map(j=>j<i?max(F[j],caps[j]):F[j]);
  for(let e=F[i];e<caps[i];e++){
   guard();first++;
   check(first<=240n,'per-support arithmetic first-slice guard');
   const [h,s,u]=loc(V[i],e),H=G*h,S=J*s,Den=t*u;
   function lowerAt(v,e0){
    if(e0<1024n)return loc(v,e0);
    highFloors++;
    // A strict rational lower bound for h_v(e0), with no v^e0.
    const C=e0+1n,w=v-1n;
    return [v*(w*C-1n),null,w*w*C];
   }
   const [h0,s0,u0]=lowerAt(Q[0],minSecond[0]),[h1,s1,u1]=lowerAt(Q[1],minSecond[1]);
   if(H*h0*h1>=A*Den*u0*u1){honly++;continue;}
   const ww=Q.map(q=>q-1n),N2=H*Q[0]*Q[1],gap=N2-A*Den*ww[0]*ww[1];
   check(gap>0n,'first-axis necessary condition on retained window');
   const base=pairCut(Q,H,S,Den);pairMax=max(pairMax,base);
   check(pairMax<=BigInt(budget.maxPairCap),'frozen band pair cap');
   const pairFloors=Q.map((v,j)=>{
    const sj=[s0,s1][j],hj=[h0,h1][j],l=minSecond[j];
    const slopes= sj===null? H*l>=S*ww[1-j] : H*hj>S*sj*ww[1-j];
    return slopes?max(l,axis(v,N2,gap)[1]):l;
   });
   const pairCaps=pickCut(ww,N2,gap,pairFloors,base,16n);
   for(let j=0;j<2;j++){
    const count=max(0n,pairCaps[j]-pairFloors[j]);
    if(count===0n)continue;
    const k=1-j,end=pairCaps[j]-1n;
    const qp=bits(Q[j]),upper=bits(2n*max(ww[k]*S,H*(end+1n)))+end*qp;
    const lastFloor=k<j?max(pairFloors[k],pairCaps[k]):pairFloors[k];
    if(lastFloor>=upper){retiredWindows++;retiredSlots+=count;continue;}
    check(end+1n<maxExponent,'strict prospective second-exponent guard');
    windows++;slots+=count;secondMax=max(secondMax,pairCaps[j]);
    zMax=max(zMax,upper);powerBits=max(powerBits,(upper-1n)*bits(Q[k]));
    const powerBound=(upper-1n)*bits(Q[k]);
    const owner=[i,e,ji[j],Q[j],pairFloors[j],pairCaps[j],ji[k],Q[k],lastFloor,upper,powerBound].map(BigInt).map(num);
    owners.push(owner);records.push({i,e,j,Q,H,S,Den,upper,powerBound,lastFloor,lo:pairFloors[j],hi:pairCaps[j]});
    check(windows<=BigInt(budget.maxPerSupportWindows)&&slots<=BigInt(budget.maxPerSupportSlots)&&zMax<=BigInt(budget.maxZBits)&&powerBits<=BigInt(budget.maxPowerBits)&&secondMax<=BigInt(budget.maxSecondCap),'frozen band per-support and window guards');
   }
  }
 }
 const bounds={V:V.map(num),nominal:[D0,N0,R,slack].map(num),gap:String(g),m:axes.map(x=>num(x[0])),F:F.map(num),T:num(T),caps:caps.map(num),
  first:num(first),honly:num(honly),windows:num(windows),slots:num(slots),zMax:num(zMax),powerBits:num(powerBits),pairMax:num(pairMax),secondMax:num(secondMax),highFloors:num(highFloors),retiredWindows:num(retiredWindows),retiredSlots:num(retiredSlots)};
 check(JSON.stringify(bounds)===JSON.stringify(Bd)&&owners.length===Bd.windows,'immutable selected arithmetic row and owner count');
 return {bounds,owners,records};
}

const cryptoHash=s=>crypto.createHash('sha256').update(s).digest('hex');
const jline=x=>JSON.stringify(x)+'\n';
const hashRows=rs=>cryptoHash(rs.map(jline).join(''));
const sum=(rows,k)=>rows.reduce((a,r)=>{const b=a+r[k];check(Number.isSafeInteger(b),'exact aggregate');return b;},0);
const fields=['first','honly','highFloors','retiredWindows','retiredSlots','windows','slots'];
function rangeRows(block){
 const indexed=[];
 for(const [k,bounds] of block.rows.entries()){
  const ordinal=block.item.lo+k;
  if(ordinal===PILOT){
   check(blockNo===21&&bounds.V.join(',')==='43,263,14173'&&bounds.windows===1&&bounds.slots===1,'immutable omitted pilot row');
   continue; // never plan(), rawNominalBound(), or terminal arithmetic on it
  }
  check(bounds.V[0]===43&&bounds.V[1]===263&&bounds.V[2]!==14173&&bounds.V[2]<=16964,'exact q263 remainder coordinates');
  indexed.push({ordinal,bounds});
 }
 check(indexed.length===origin.hi-origin.lo-(blockNo===21?1:0),'exact source rows and one omission');
 return indexed;
}
function partition(indexed){
 const groups=[];let cur=[],w=0,s=0;
 function flush(){if(cur.length){groups.push(cur);cur=[];w=s=0;}}
 for(const entry of indexed){
  const row=entry.bounds;check(row.windows<=MAX_WINDOWS&&row.slots<=MAX_SLOTS,'individual packet support cap');
  if(cur.length>=MAX_ROWS||w+row.windows>MAX_WINDOWS||s+row.slots>MAX_SLOTS)flush();
  cur.push(entry);w+=row.windows;s+=row.slots;
 }
 flush();return groups;
}
function metrics(entries){
 const rows=entries.map(e=>e.bounds);
 return {counts:Object.fromEntries(fields.map(k=>[k,sum(rows,k)])),
   zeroSlots:rows.filter(r=>r.slots===0).length,
   maxZ:Math.max(...rows.map(r=>r.zMax)),
   maxPower:Math.max(...rows.map(r=>r.powerBits)),
   maxAxisFloor:Math.max(...rows.flatMap(r=>r.F))};
}
function packet(entries,k){
 const lo=entries[0].ordinal,hi=entries.at(-1).ordinal+1;
 const m=metrics(entries);
 check(entries.length<=MAX_ROWS&&m.counts.windows<=MAX_WINDOWS&&m.counts.slots<=MAX_SLOTS,'immutable packet limits');
 const plans=[];
 let maxRetainedD=0,maxRetainedPowerBits=0,maxLocalLastPowerBits=0,maxThetaBits=0,maxScaledResidualBits=0;
 for(const {ordinal,bounds} of entries){
  check(ordinal!==PILOT,'prior pilot cannot own a model');
  const l=plan(rawNominalBound(bounds.V.map(BigInt)),bounds);
  const forecasts=[];
  for(const [j,a] of l.owners.entries()){
   const [,,,,,,,v,,u,oldPow]=a;
   const zUB=BigInt(u),vB=BigInt(v),w=vB-1n;
   const {H,Den,Q,j:second,hi}=l.records[j],uB=Q[second],fMax=hi-1n;
   check(a[3]===num(uB)&&a[5]===num(hi)&&fMax>=1n,'signed forecast owner alignment');
   const kV=bits(BigInt(v))-1n,d=(BigInt(u)-1n)/kV;
   const p=d*(kV+1n),lp=(d+1n)*(kV+1n);
   // The difference of the positive terms forming Theta is bounded by their max.
   const th=bits(max(A*Den*w,2n*vB*H)*(fMax+1n))+fMax*bits(uB);
   const res=1n+max(lp+zUB,bits(w*(d+1n))+p+th);
   check(d+1n<maxExponent&&p<=BigInt(oldPow)&&res<40000n,'guarded candidate-free last-power and signed bounds');
   maxThetaBits=Math.max(maxThetaBits,num(th));maxScaledResidualBits=Math.max(maxScaledResidualBits,num(res));
   forecasts.push([d,p,lp,th,res].map(num));
   maxRetainedD=Math.max(maxRetainedD,num(d));maxRetainedPowerBits=Math.max(maxRetainedPowerBits,num(p));
   maxLocalLastPowerBits=Math.max(maxLocalLastPowerBits,num(lp));
  }
  plans.push({ordinal,V:bounds.V,owners:l.owners,forecasts});
 }
 const ownerSHA=hashRows(plans.map(({ordinal,V,owners})=>({ordinal,V,owners})));
 const signedForecastSHA=hashRows(plans.map(({ordinal,V,forecasts})=>({ordinal,V,forecasts})));
 const rec={k,lo,hi,skip:lo<=PILOT&&PILOT<hi?[PILOT]:[],supports:entries.length,first:entries[0].bounds.V,last:entries.at(-1).bounds.V,
   ...m,maxRetainedD,maxRetainedPowerBits,maxLocalLastPowerBits,maxThetaBits,maxScaledResidualBits,rowsSHA:hashRows(entries),ownerSHA,signedForecastSHA};
 check(hi-lo===entries.length+rec.skip.length,'packet absolute ordinal span exact');
 return {rec,plans};
}
const fs=require('node:fs');
const cap=origin.bytes+26000;
const buf=Buffer.alloc(cap+1);let used=0,sz;
while((sz=fs.readSync(0,buf,used,buf.length-used,null))>0){used+=sz;check(used<=cap,'bounded authenticated inputs');guard();}
const original=buf.subarray(0,origin.bytes);
check(used>=origin.bytes&&cryptoHash(original)===origin.sha,'byte-authenticated original complete q263 block');
const block=JSON.parse(original);
check(block.selector==='negative263'&&block.block===blockNo&&block.item.lo===origin.lo&&block.item.hi===origin.hi&&
 block.rows.length===origin.hi-origin.lo&&block.item.rowDigest===origin.rowDigest&&hashRows(block.rows)===origin.rowDigest,'frozen ordered arithmetic block');
const indexed=rangeRows(block),groups=partition(indexed);
if(mode==='model'){
 check(used===origin.bytes,'model requires exactly the original block');
 const packets=groups.map((g,i)=>packet(g,i+1).rec);
 const m={block:blockNo,blockSHA:origin.sha,lo:origin.lo,hi:origin.hi,excluded: blockNo===21?[PILOT]:[],
  supports:indexed.length,...metrics(indexed),rowsSHA:hashRows(indexed),packets};
 const canonical=jline(m);
 check(Buffer.byteLength(canonical)<=26000,'review manifest size');
 if(PRE_MODEL_SHA)check(cryptoHash(canonical)===PRE_MODEL_SHA[blockNo-1],'canonical manifest pinned');
 guard();
 fs.writeFileSync(1,canonical);
 console.error(JSON.stringify({mode,block:blockNo,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started,powerMax:num(powerMax)}));
}else{
 const man=buf.subarray(origin.bytes,used);
 check(PRE_MODEL_SHA&&used>origin.bytes&&cryptoHash(man)===PRE_MODEL_SHA[blockNo-1],'authenticated predeclared block model required before candidate-free owner export');
 const m=JSON.parse(man),pin=m.packets[packetNo-1];
 check(m.block===blockNo&&m.blockSHA===origin.sha&&m.rowsSHA===hashRows(indexed)&&m.packets.length===groups.length&&
   packetNo<=groups.length&&pin&&pin.k===packetNo,'authorized candidate-free owner packet');
 const {rec,plans}=packet(groups[packetNo-1],packetNo);
 check(JSON.stringify(rec)===JSON.stringify(pin),'complete authenticated owner/forecast replay');
 const exported={block:blockNo,packet:packetNo,analyticOnly:rec.counts.slots===0,rowsSHA:rec.rowsSHA,
   ownerSHA:rec.ownerSHA,signedForecastSHA:rec.signedForecastSHA,plans};
 guard();
 const canonical=jline(exported);
 check(Buffer.byteLength(canonical)<=1800000,'bounded synchronous owner export');
 fs.writeFileSync(1,canonical);
 console.error(JSON.stringify({mode,block:blockNo,packet:packetNo,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started,powerMax:num(powerMax)}));
}
