'use strict';
// Bounds only: no candidate last base is ever recovered and there are no equality tests.
const started=Date.now(),A0=36n,t=1n<<A0,G=(A0-1n)*t+1n,J=t-1n,U2=A0*(t/2n);
function abs(n){return n<0n?-n:n;}
function gcd(a,b){a=abs(a);b=abs(b);while(b){const r=a%b;a=b;b=r;}return a;}
function Q(a,b=1n){if(b<=0n)throw Error('denominator');const g=gcd(a,b);return[a/g,b/g];}
function mul([a,b],[c,d]){return Q(a*c,b*d);}
function sub([a,b],[c,d]){if(a*d<c*b)throw Error('sub');return Q(a*d-c*b,b*d);}
function dv([a,b],[c,d]){return Q(a*d,b*c);}
function sign([a,b],[c,d]){const x=a*d-c*b;return x<0n?-1:x>0n?1:0;}
function floor([a,b]){return a/b;}
const A=Q(A0), alpha=Q(G,t), beta=Q(J,t), two=Q(2n),L=v=>Q(v,v-1n);
const max=(a,b)=>a>b?a:b,il=x=>BigInt(x.toString(2).length);
function logq(q,x){let z=1n,k=0n;while(z<x){if(k>=10000n)throw Error('log cap');z*=q;k++;}return k;}
function loc(p,e){const X=p**e,U=(e+1n)*X,S=(p*X-1n)/(p-1n);return[(p*U-S)/(p-1n),S,U];}
function tw(n){if(n<=0n)throw Error('valuation input');let k=0n;while(!(n&1n)){n>>=1n;k++;}return k;}
function parityProduct(H,S,W,min){
 const h0=tw(H),s0=tw(S),w0=tw(W);
 function possible(C,D){
  const vc=tw(C),vd=tw(D),h=h0+vc+tw(C+1n)+vd+tw(D+1n)-2n,w=w0+vc+vd;
  if((C&1n)&&(D&1n))return h===s0?w>h:(h<s0?h:s0)===w;
  const sm=s0+((C&1n)?0n:vc)+((D&1n)?0n:vd);
  return h===w||(h<w?h:w)>=sm;
 }
 for(let F=min;F<=4096n;F++)for(let C=2n;C*C<=F;C++)if(F%C===0n&&possible(C,F/C))return F;
 throw Error('parity floor cap');
}
function productBound(H,S,W){if(W<=H)throw Error('prescribed prefix');return parityProduct(H,S,W,max(4n,S/(W-H)+1n));}
function lowerD(F,C){return max(2n,(F+C-1n)/C);}
const primeMax=2600,mark=new Uint8Array(primeMax+1),primes=[];
for(let i=2;i<=primeMax;i++)if(!mark[i]){primes.push(BigInt(i));for(let j=i*i;j<=primeMax;j+=i)mark[j]=1;}
const seenPilot=new Set(),pilot=new Set([797,809,811,821]),pairs=[],byE={};
for(const p of primes){
 if(p<37n)continue;if(p>103n)break;
 const B=A0*(p-1n),delta=p-A0;
 for(const q of primes){
  if(q<=p)continue;if(delta*q>B)break;
  if(G*p*q<=A0*t*(p-1n)*(q-1n))throw Error('positive mixed support mismatch');
  let E=1n;
  for(;E<=64n;E*=2n){const [h,,u]=loc(p,E),[k,,v]=loc(q,E);if(G*h*k>A0*t*u*v)break;}
  if(E>64n)continue;
  byE[Number(E)]=(byE[Number(E)]||0)+1;
  if(p===37n&&pilot.has(Number(q))){seenPilot.add(Number(q));continue;}
  pairs.push([p,q,E]);
 }
}
if(pairs.length!==241||seenPilot.size!==4||JSON.stringify(byE)!=='{"2":11,"4":34,"8":48,"16":53,"32":54,"64":45}')throw Error('literal ordinary support');
function counters(){return {
 calls:0n,ordinary:0n,affine:0n,columns:0n,late:0n,exceptions:0n,widePositive:0n,
 peakRawF:0n,peakPostF:0n,peakR:0n,peakFmax:0n,peakDmax:0n,peakLateD:0n,peakLateLim:0n
};}
function boundRow(w,u,e,v,q){
 w.calls++;
 const [H,S,U]=loc(u,e),H0=G*H,S0=J*S,U0=U2*U,M=H0+S0,W=2n*U0,Ffloor=productBound(H0,S0,W);
 const gamma=mul(mul(alpha,Q(H,U)),L(v)),B=mul(beta,Q(S,U)),sig=sign(gamma,A);
 if(!sig)throw Error('zero mixed gap '+[u,e,v]);
 if(sig>0){
  const F=floor(dv(mul(L(v),gamma),mul(Q(v),sub(gamma,A))))-1n;
  if(F>10000000n)throw Error('raw F cap');
  w.peakRawF=max(F,w.peakRawF);
  if(F>=1n){
   const v1=v-1n,dmax=F+1n+logq(v,2n*M*(F+1n)),Nmax=dmax*H0*v*v1*(F+1n)+S0*v*v1,R=1n+2n*Nmax;
   const thresh1=4n*(1n+Nmax)*((dmax+1n)*H0+S0*v1),thresh2=2n*M*R*R*(dmax+R+2n);
   const f0=1n+logq(v,max(thresh1,thresh2)),D0=max(1n+S0*v1/H0,2n+logq(v,2n*v*v*M*(F+2n)));
   let lastF=F;
   if(H0>S0*v1){
    const Cplus=F+1n,Dplus=dmax+1n,Eerr=Dplus*H0+S0*v1,Rcap=2n*(Nmax+1n)+1n;
    const Z0=8n*(H0*v*v*Cplus+S0*v1*v*Rcap);
    const cut=max(max(2n*Eerr,8n*(H0*Dplus+S0*v1)*Rcap*Rcap),8n*(H0*Dplus+S0*v1)*Z0);
    let X=v,k=1n;while(X<=cut){if(k>=10000n)throw Error('power cutoff guard');X*=v;k++;}
    if(k<=F)lastF=k-1n;
   }
   if(lastF>100000n)throw Error('uncut positive exponent cap '+[u,e,v,lastF]);
   w.peakPostF=max(w.peakPostF,lastF);
   if(lastF>50000n)w.widePositive++;
   for(let f=1n;f<=lastF;f++){
    const C=f+1n,dmax=f+1n+logq(v,2n*M*C),hi=(f>=f0&&dmax>=D0?D0-1n:dmax)+1n,lo=lowerD(Ffloor,C);
    if(lo<=hi)w.ordinary+=hi-lo+1n;
   }
  }
 }else{
  const delta=sub(A,gamma),slopeLow=sign(mul(B,Q(v)),mul(two,gamma))<=0;
  const R=1n+floor(dv(slopeLow?gamma:mul(two,gamma),delta));
  if(R>1000000000000n)throw Error('last prime cap');
  w.peakR=max(R,w.peakR);
  if(R>q){
   const K0=3n+il(2n*M*(v+R+1n))+il(R);
   let k=1n;while(v**k<=M*R*R*((K0+1n)*(k+1n)+2n*R+1n)){if(k>=2000n)throw Error('negative log cap');k++;}
   const fmax=logq(v,2n*M*(v+k+1n)*R**(k-1n)),dmax=logq(v,2n*M*(R+k+1n)*v**(k-1n));
   if(fmax>2000n||dmax>2000n)throw Error('bounded jump dimensions');
   w.peakFmax=max(fmax,w.peakFmax);w.peakDmax=max(dmax,w.peakDmax);
   for(let f=1n;f<=fmax;f++){
    const hi=f<k?dmax+1n:(k<dmax+1n?k:dmax+1n),lo=lowerD(Ffloor,f+1n);
    if(lo<=hi){w.affine+=hi-lo+1n;w.columns++;}
   }
  }
  if(!slopeLow){
   const dp=floor(dv(mul(B,Q(v)),gamma)),Z=mul(Q(2n),mul(B,mul(L(v),Q(R+1n,R))));
   const lim=floor(dv(Z,mul(delta,Q(2n))));
   if(dp>4000n||lim>20000000n)throw Error('late row caps');
   w.peakLateD=max(dp,w.peakLateD);w.peakLateLim=max(lim,w.peakLateLim);
   for(let d=1n;d<dp&&d<lim;d++){
    const hi=floor(dv(Z,mul(delta,Q(d+1n)))),lo=lowerD(Ffloor,d+1n)-1n;
    if(hi>lo)w.late+=hi-lo;
   }
  }
 }
 const rmax=max(e+1n,A0);
 // These are only possible calls to an additional fixed-support routine. No such routine is run.
 for(let r=q+2n;r<=rmax;r+=2n)if(!mark[Number(r)]&&U0%r===0n)w.exceptions++;
}
const records=[];
for(const [p,q,E] of pairs){
 const w=counters();
 for(const [u,v] of [[p,q],[q,p]])for(let e=1n;e<E;e++)boundRow(w,u,e,v,q);
 if(w.calls!==2n*(E-1n))throw Error('fixed exponent coverage');
 records.push({p,q,E,...w});
}
const limits={pairs:12,calls:1008n,ordinary:6000000n,affine:10000000n,late:5000000n,columns:2000000n,widePositive:30000000n,exceptions:0n};
const sums=["calls","ordinary","affine","late","columns","widePositive","exceptions"];
function newGroup(){return{pairs:[],calls:0n,ordinary:0n,affine:0n,late:0n,columns:0n,widePositive:0n,exceptions:0n};}
const groups=[];let g=newGroup();
for(const row of records){
 if(row.exceptions!==0n||sums.some(k=>row[k]>limits[k]))throw Error('pair exceeds predeclared planning limits '+[row.p,row.q]);
 if(g.pairs.length>=limits.pairs||sums.some(k=>g[k]+row[k]>limits[k])){groups.push(g);g=newGroup();}
 g.pairs.push([row.p,row.q,row.E]);for(const k of sums)g[k]+=row[k];
}
if(g.pairs.length)groups.push(g);
if(groups.flatMap(g=>g.pairs).length!==241||records.reduce((s,r)=>s+r.calls,0n)!==11002n)throw Error('literal disjoint coverage');
const peakRssKiB=process.resourceUsage().maxRSS;
if(peakRssKiB>153600)throw Error('RSS cap');
function numberSafe(v){if(typeof v!=='bigint')return v;const n=Number(v);if(!Number.isSafeInteger(n))throw Error('unsafe output');return n;}
const recordFields=Object.keys(records[0]);
const plan={byE,limits,groups:groups.map((g,i)=>({selector:i+1,...g})),recordFields,records:records.map(r=>recordFields.map(k=>r[k]))};
const serialized=JSON.stringify(plan,(_,v)=>numberSafe(v));
const digest=require('node:crypto').createHash('sha256').update(serialized).digest('hex');
if(digest!=='54ddd9f0e3943bc0c7301cb6586bd61075fa22f8517190c0b3379f6b00e37a43')throw Error('literal preflight plan mismatch '+digest);
const elapsedMs=Date.now()-started;
console.log(JSON.stringify({validated:true,boundOnly:true,equalityTests:0,digest,elapsedMs,peakRssKiB,plan},(_,v)=>numberSafe(v)));