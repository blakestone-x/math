'use strict';
// Arithmetic-only exact row and support freezes at resonant p=37, a=36.
const p=37n, t=1n<<p,dH=(p-1n)*t+1n,dS=t-1n,dU=p*(t/2n),qLow=41n;
const bits=n=>n.toString(2).length;
const Lg=bits(dH),Lj=bits(dS),Lw=bits(p-1n),Lp=bits(p),Lpp=bits(p*p);
const check=(b,m)=>{if(!b)throw Error(m);};
check([Lg,Lj,Lw,Lp,Lpp].join(',')==='43,37,6,6,11','prefix binary sizes');
const rss=()=>check(process.resourceUsage().maxRSS<=150*1024,'RSS guard');
const crypto=require('node:crypto'), hash=crypto.createHash('sha256');
function loc(p,e){const Y=p**e,U=(e+1n)*Y,S=(p*Y-1n)/(p-1n),H=(p*U-S)/(p-1n);return [H,S,U];}
function vp(q){if(q<2n)return false;for(let d=2n;d*d<=q;d++)if(q%d===0n)return false;return true;}
function ceilLog(v,n){let i=0n,t=1n;while(t<n){if(i>=20000n)throw Error('ceil log envelope');t*=v;i++;}return i;}
function prefix(b){
 const [H,S,U]=loc(p,b),P=dH*H,S0=dS*S,M=2n*dU*U,delta=M-P,Mc=P+S0,B=b+1n,X=p**b;
 if(delta<=0n||S0>=4n*delta||P<=B*S0)throw Error('invalid p37 prefix');
 const middle=(p-1n)*B;
 if(delta*middle>=M||6n*M>=(6n*middle+1n)*delta)throw Error('resonant gap spacing');
 let lo=1n,hi=1n+2n*P/S0;
 if(hi!==2n*middle-1n)throw Error('integer ordered support cap');
 while(lo<hi){const q=(lo+hi+1n)/2n;
  if((4n*P+S0)*q*q>4n*M*(q-1n)**2n)lo=q;else hi=q-1n;}
 if(M%delta===0n&&M/delta>=qLow&&M/delta<=lo&&vp(M/delta))throw Error('mixed equality at an admissible support');
 return {b,B,X,P,S0,M,delta,Mc,qcap:lo};
}
function adapt(m,qGiven=0n){
 const {B,X,P,S0,M,delta,Mc,qcap}=m;
 const qmin=qGiven||qLow,qmax=qGiven||qcap,Q=bits(qmax),L=bits(B);
 let up=M/delta,down=up;
 if(qGiven){
  if(delta*qGiven===M)throw Error('unexpected mixed equality');
  up=delta*qGiven>M?qGiven:qGiven+1n;
  down=delta*qGiven<M?qGiven:0n;
 }else{
  for(;up<=qmax;up++)if(vp(up)&&delta*up>M)break;
  if(down>qmax)down=qmax;
  for(;down>=qmin;down--)if(vp(down)&&delta*down<M)break;
 }
 let F=0n;
 for(const q of [qmin,down])if(q>=qmin&&q<=qmax&&delta*q<M){
   const f=P*q/((q-1n)*(M-delta*q));if(F<f)F=f;
 }
 const eMax=F?F+1n+ceilLog(qmin,2n*Mc*(F+2n)):0n;
 let R=0n,lateCD=0n;
 if(up<=qmax){
   const d=delta*up-M;
   R=1n+P*up/d;
 }
 let k=0n,fmax=0n,dmax=0n;
 if(R>=qmin){
  const K=3n+BigInt(bits(2n*Mc*(2n*R+1n)))+BigInt(bits(R));
  k=1n;let v=qmin;
  while(v<=Mc*R*R*((K+1n)*(k+1n)+2n*R+1n)){if(k>=4096n)throw Error('row k cap');k++;v*=qmin;}
  fmax=ceilLog(qmin,2n*Mc*(R+k+1n)*R**(k-1n));
  dmax=k-1n+ceilLog(qmin,2n*Mc*(R+k+1n));
 }
 let cd=F*eMax>lateCD?F*eMax:lateCD;
 const w=k*(1n+(fmax>dmax?fmax:dmax));if(w>cd)cd=w;
 const T=bits(cd);
 const Y0=Math.max(T+Lg+Lpp+L,Lj+Lw+Lp+Q)+4;
 const R1=Math.max(T+Lg+Lpp+L+Y0+1,Lj+Lw+Lp+Y0+1);
 const R2=Math.max(T+Lg+Lpp+L+2*Q,Lj+Lw+Lp+2*Q);
 const Z1=Math.max(Lg+Lpp+L+2*Q+T+3,2*(Lj+Lw+Lp+2*Q+3),R2+1);
 const Y1=Math.max(Lg+Lpp+L+2*R2+T,Lj+Lw+Lp+Q+2*R2,Lg+Lpp+L+T+Z1+1,Lj+Lw+Lp+Q+Z1+1)+4;
 function medium(Ym,Rm){
   const Zm=Math.max(T+Lg+Lpp+L+Ym+1,Lj+Lw+Lp+Rm+Ym+1)+3;
   return [Math.max(Lg+2+T+Ym+Zm,Lj+Lw+2+Ym+Zm),Math.max(Lg+1+2*Rm+T+Ym,Lj+Lw+1+2*Rm+Ym)];
 }
 const need=Math.max(T+Lg+2*Q+4,Lg+1+T+Y0+3,
  ...medium(Y0,R1).map(x=>x+3), ...medium(Y1,R2).map(x=>x+3),
  Lg+1+2*Q+T+Z1+3,Lg+2*Q+2*R2+T+3);
 return bits(X)-1>=need;
}

// Return true iff the supplied branch envelope is analytically impossible.
function freezeEnvelope(m,q,T,F,D,R=0n){
 if(T<4n||F<2n||D<2n)return true;
 const {B,X}=m,w=p-1n,G=dH,J=dS,q2=q*q,hp=p*p*B,sp=w*p;
 const tail=x=>1n+3n*x/p;
 const cut=(e)=>3n*e<p*X;
 const A=G*T+J*w;
 function low(y,r){
  const Z=tail((2n*G*hp*F+2n*J*sp*r)*y);
  return cut(4n*A*y*Z)&&cut(2n*A*y*r*r);
 }
 function mixed(r,ymin=0n){
  if(r<=q)return true;
  const r2=r*r;
  const hz=G*hp*q2*F,sz=J*sp*q2;
  let zs=tail(hz+sz*r);
  // For Z>r, r/Z<=1/sqrt(Z); neither test truncates bases.
  const bs=6n*sz;
  const alt=[1n+6n*hz/p,1n+bs*bs/(p*p),r].reduce((a,b)=>a>b?a:b);
  if(alt<zs)zs=alt;
  const ys0=tail((2n*G*hp*D+2n*J*sp*q)*zs);
  const ys1=tail(G*hp*r2*D+J*sp*q*r2);
  const ys=ys0>ys1?ys0:ys1;
  return cut(2n*A*q2*zs)&&cut(A*q2*r2)&&(ymin>=ys||low(ys,r));
 }
 if(R)return mixed(R);
 const yg=1n+4n*(G*hp*D+J*sp*q)/p;
 if(4n*A*q2>=p*X||4n*(2n*A*yg)>=p*X)return false;
 const rlo=1n+2n*(2n*G*hp*T+2n*J*sp)*yg/p;
 const rhi=1n+2n*(G*hp*q2*T+J*sp*q2)/p;
 return low(yg,rlo)&&mixed(rhi,yg);
}
const work={posCSlices:0n,posCDBoxes:0n,posDmax:0n,negCDBoxes:0n,negFmax:0n,negDmax:0n,negKmax:0n};
const max=(a,b)=>a>b?a:b,min=(a,b)=>a<b?a:b;
const reason={noNextPrime:0,slopeHighImpossible:0,boundedFreeze:0,positiveFreeze:0};
function negativeCap(m,q){
 const {P,S0,M,delta}=m,x=q-1n;
 if(delta*q<=M)throw Error('not a negative mixed gap');
 const lift=S0*x>2n*P?S0*x-2n*P:0n;
 const num=q*(4n*P*x+lift),den=4n*M*x*x;
 if(num>=den)throw Error('lifted limit misses target');
 if(num*(q+2n)<=den*(q+1n))return 0n;
 return den/(den-num);
}
function sharpenNew(m,q,count=false){
 const {P,S0,M,delta,Mc}=m,gap=M-delta*q;
 if(gap===0n||S0*(q-1n)>2n*P)throw Error('unexpected gap or forbidden slope');
 if(gap>0n){
  const F=P*q/((q-1n)*gap),D=F+1n+ceilLog(q,2n*Mc*(F+2n));
  if(freezeEnvelope(m,q,F*D,F,D)){
   if(count)reason.positiveFreeze++;
   return 0;
  }
  work.posCSlices+=F-1n;work.posCDBoxes+=(F-1n)*(D-1n);work.posDmax=max(work.posDmax,D);
  return 1;
 }
 const R=negativeCap(m,q);
 if(R<=q+1n){
  if(count){reason.noNextPrime++;if(S0*(q-1n)>2n*P)reason.slopeHighImpossible++;}
  return 0;
 }
 const K=3n+BigInt(bits(2n*Mc*(q+R+1n)))+BigInt(bits(R));
 let k=1n,v=q;
 while(v<=Mc*R*R*((K+1n)*(k+1n)+2n*R+1n)){if(k>=4096n)throw Error('support k cap');k++;v*=q;}
 const F=1n+ceilLog(q,2n*Mc*(q+k+1n)*R**(k-1n));
 const D=k+ceilLog(q,2n*Mc*(R+k+1n));
 const T=k*(F>D?F:D);
 if(freezeEnvelope(m,q,T,F,D,R)){
  if(count)reason.boundedFreeze++;
  return 0;
 }
 const smallF=min(k-1n,F-1n),smallD=min(k-1n,D-1n);
 work.negCDBoxes+=smallF*(D-1n)+(F-1n-smallF)*smallD;
 work.negFmax=max(work.negFmax,F);work.negDmax=max(work.negDmax,D);work.negKmax=max(work.negKmax,k);
 return 2;
}


const start=Date.now(),later=[],counts=[0,0,0,0,0,0,0];
let input=0,maxQ=0;
let x=1n,maxB=0;while(x*p<(1n<<6475n)){x*=p;maxB++;}
check(maxB===1242&&x*37n>1n<<6475n,'exact initial b ceiling');
const psMax=2*(Number(p)-1)*(maxB+1)-1,sieve=new Uint8Array(psMax+1),primes=[];
for(let q=2;q<=psMax;q++)if(!sieve[q]){
 if(q>=41)primes.push(BigInt(q));
 for(let j=q*q;j<=psMax;j+=q)sieve[j]=1;
}
let maxR=0,maxF=0;
for(let b=1n;b<=BigInt(maxB);b++){
 rss();const m=prefix(b);
 if(m.qcap>2n*(p-1n)*m.B-1n||m.qcap>BigInt(psMax)||m.P<43n*m.S0||100n*m.delta<99n*m.S0||100n*m.delta>101n*m.S0||4n*(m.P+m.S0)*(m.S0-m.delta)>m.S0*m.S0)throw Error('uniform envelope');
 if(adapt(m)){counts[0]++;continue;}
 let pos=0,neg=0;
 for(const q of primes){
  if(q>m.qcap) break;
  input++;
  if(adapt(m,q)){counts[1]++;continue;}
  const code=sharpenNew(m,q,true);
  if(code===0){counts[2]++;continue;}
  const qInt=Number(q);maxQ=Math.max(maxQ,qInt);hash.update([String(b),String(q),String(code)].join(',')+'\n');
  if(code===1){pos++;counts[3]++;const z=Number(m.P*q/((q-1n)*(m.M-m.delta*q)));if(z>maxF)maxF=z;}
  else{neg++;counts[4]++;const z=Number(negativeCap(m,q));if(z>maxR)maxR=z;}
 }
 if(pos||neg)later.push([Number(b),pos,neg]);
 else counts[5]++;
 counts[6]=Number(b);
}

rss();
const snapshot={initialBmax:maxB,primeSieveCap:psMax,counts,reason,later,maxR,maxF,maxQ,input,supportDigest:hash.digest('hex'),work:Object.fromEntries(Object.entries(work).map(([k,v])=>[k,String(v)]))};
check(JSON.stringify(snapshot)===JSON.stringify({"initialBmax":1242,"primeSieveCap":89495,"counts":[1076,29629,64213,18752,14680,25,167],"reason":{"noNextPrime":52,"slopeHighImpossible":0,"boundedFreeze":34334,"positiveFreeze":29827},"later":[[1,8,14],[2,12,19],[3,14,27],[4,17,30],[5,19,35],[6,24,41],[7,27,44],[8,29,51],[9,31,55],[10,32,61],[11,36,66],[12,40,67],[13,42,72],[14,42,81],[15,44,84],[16,49,88],[17,52,92],[18,56,94],[19,56,99],[20,59,106],[21,61,111],[22,64,115],[23,67,119],[24,67,124],[25,67,127],[26,72,131],[27,72,137],[28,77,139],[29,81,145],[30,84,145],[31,85,152],[32,87,156],[33,89,162],[34,91,163],[35,92,166],[36,96,168],[37,95,180],[38,96,187],[39,100,188],[40,103,191],[41,107,193],[42,106,199],[43,112,197],[44,116,201],[45,115,206],[46,117,213],[47,119,213],[48,122,217],[49,124,225],[50,126,229],[51,128,236],[52,130,237],[53,131,243],[54,133,249],[55,137,252],[56,137,256],[57,140,258],[58,141,263],[59,145,265],[60,143,270],[61,145,275],[62,147,279],[63,152,281],[64,154,286],[65,156,288],[66,161,291],[67,163,291],[68,164,296],[69,163,306],[70,168,309],[71,167,313],[72,167,316],[73,169,319],[74,176,318],[75,180,322],[76,182,329],[77,187,329],[78,190,335],[79,189,340],[80,190,2],[81,191,1],[82,191,0],[83,194,0],[84,196,0],[85,199,0],[86,199,0],[87,198,0],[88,201,0],[89,201,0],[90,203,0],[91,206,0],[92,209,0],[93,213,0],[94,213,0],[95,213,0],[96,217,0],[97,218,0],[98,224,0],[99,225,0],[100,228,0],[101,230,0],[102,234,0],[103,236,0],[104,236,0],[105,237,0],[106,241,0],[107,243,0],[108,247,0],[109,249,0],[110,248,0],[111,252,0],[112,252,0],[113,256,0],[114,258,0],[115,258,0],[116,259,0],[117,263,0],[118,265,0],[119,265,0],[120,268,0],[121,271,0],[122,272,0],[123,241,0],[124,180,0],[125,137,0],[126,90,0],[127,59,0],[128,38,0],[129,30,0],[130,18,0],[131,14,0],[132,8,0],[133,8,0],[134,1,0],[135,3,0],[136,3,0],[137,3,0],[138,3,0],[139,1,0],[141,1,0],[142,1,0]],"maxR":8714319,"maxF":5147,"maxQ":5749,"input":127274,"supportDigest":"4bb0b179ef78ab62ab59d0e667d7920979a92a1fd75e5610bd055f3f651b3063","work":{"posCSlices":"366075","posCDBoxes":"584161426","posDmax":"5214","negCDBoxes":"44723561","negFmax":"135","negDmax":"90","negKmax":"47"}}),'resonant partition regression');
console.log(JSON.stringify({...snapshot,rssKiB:process.resourceUsage().maxRSS,elapsedMs:Date.now()-start}));
