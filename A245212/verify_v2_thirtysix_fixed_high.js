'use strict';
// A245212 v2=36: 31 fixed nonresonant high-prime supports.
// Default executes arithmetic preflight only. 'pilot' asserts the p=107 vacuous exact domain.
const A=37n,t=1n<<A,G=(A-1n)*t+1n,J=t-1n;
const PSEL=[97n,101n,103n,107n], LIMIT=4999, maxExponent=20000n;
const argv=process.argv.slice(2),mode=argv[0]||'bounds';
if(argv.length>1||!['bounds','pilot'].includes(mode))throw Error('scope is bounds or p107 pilot only');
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
function plan(row){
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
   const [h,s,u]=loc(V[i],e),H=G*h,S=J*s,Den=t*u;
   const [h0,s0,u0]=loc(Q[0],minSecond[0]),[h1,s1,u1]=loc(Q[1],minSecond[1]);
   if(H*h0*h1>=A*Den*u0*u1){honly++;continue;}
   const ww=Q.map(q=>q-1n),N2=H*Q[0]*Q[1],gap=N2-A*Den*ww[0]*ww[1];
   check(gap>0n,'first-axis necessary condition on retained window');
   const base=pairCut(Q,H,S,Den);pairMax=max(pairMax,base);
   const pairFloors=Q.map((v,j)=>H*[h0,h1][j]>S*[s0,s1][j]*ww[1-j]?max(minSecond[j],axis(v,N2,gap)[1]):minSecond[j]);
   const pairCaps=pickCut(ww,N2,gap,pairFloors,base,16n);
   for(let j=0;j<2;j++){
    const count=max(0n,pairCaps[j]-pairFloors[j]);
    if(count===0n)continue;
    const k=1-j,end=pairCaps[j]-1n;
    windows++;slots+=count;secondMax=max(secondMax,pairCaps[j]);
    const qp=bits(Q[j]),upper=bits(2n*max(ww[k]*S,H*(end+1n)))+end*qp;
    zMax=max(zMax,upper);powerBits=max(powerBits,(upper-1n)*bits(Q[k]));
    check(upper-1n<maxExponent,'possible terminal exponent above cap');
   }
  }
 }
 return {V:V.map(num),nominal:[D0,N0,R,slack].map(num),gap:String(g),m:axes.map(x=>num(x[0])),F:F.map(num),T:num(T),caps:caps.map(num),
  first:num(first),honly:num(honly),windows:num(windows),slots:num(slots),zMax:num(zMax),powerBits:num(powerBits),pairMax:num(pairMax),secondMax:num(secondMax)};
}
check(10n*G<361n*t&&361n*97n**3n<400n*96n**3n&&97n**3n<2n*96n**3n,'fresh A=37 H and sigma coefficients');
const select=(mode==='pilot'?[107n]:PSEL);
const rows=select.flatMap(p=>supports(p).map(plan));
const expectedN=(mode==='pilot'?[1]:[20,7,3,1]);
check(select.every((p,i)=>rows.filter(r=>BigInt(r.V[0])===p).length===expectedN[i]),'scope row coverage');
const totals=select.map(p=>{
 const v=rows.filter(r=>BigInt(r.V[0])===p),sum=k=>v.reduce((n,x)=>n+x[k],0),max=k=>Math.max(...v.map(x=>x[k]));
 return [num(p),v.length,v.filter(x=>x.first===0).length,sum('first'),sum('honly'),sum('windows'),sum('slots'),max('zMax'),max('powerBits'),max('pairMax'),max('secondMax')];
});
const digest=crypto.createHash('sha256').update(rows.map(r=>JSON.stringify(r)+'\n').join('')).digest('hex');
const out={mode,rows,totals,digest,powerMax:num(powerMax)};
if(mode==='pilot'){
 check(rows.length===1&&rows[0].V.join(',')==='107,109,113','exact pilot support');
 check(rows[0].first===0&&rows[0].windows===0&&rows[0].slots===0,'unexpected nonempty pilot scope: do not evaluate');
 out.terminal={entered:0,divisibility:0,originalComparisons:0,scaledComparisons:0,survivors:0,reason:'analytic-only: every first-axis floor exceeds the top cap'};
}
const expected={"bounds":{"totals":[[97,20,4,706,11,1017,15312,1202,9008,116,112],[101,7,0,331,7,510,7167,694,4851,111,70],[103,3,0,220,3,335,7253,950,6643,109,95],[107,1,1,0,0,0,0,0,0,0,0]],"digest":"9facd53af9a007ac05cc9082e389dbbbdb9a830acc5337740baed8f92b176508","powerMax":348},"pilot":{"totals":[[107,1,1,0,0,0,0,0,0,0,0]],"digest":"c9997b396746d029f4579f330e50e975e4aa632d025e2976a54285bd94c1273f","powerMax":45,"terminal":{"entered":0,"divisibility":0,"originalComparisons":0,"scaledComparisons":0,"survivors":0,"reason":"analytic-only: every first-axis floor exceeds the top cap"}}};
const {totals:qt,digest:qd,powerMax:qp,terminal:qterm}=out;
check(JSON.stringify({totals:qt,digest:qd,powerMax:qp,...(qterm?{terminal:qterm}:{})})===JSON.stringify(expected[mode]),'immutable result digest and counters');
guard();
console.log(JSON.stringify({...out,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-started}));
