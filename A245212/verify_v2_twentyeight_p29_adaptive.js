'use strict';
// Exact row-wise and support-wise freezes at p=29, a=28.
const p=29n, t=1n<<p,dH=(p-1n)*t+1n,dS=t-1n,dU=p*(t/2n),qLow=31n;
const bits=n=>n.toString(2).length;
const Lg=34,Lj=29,Lw=5,Lp=5,Lpp=10;
function loc(p,e){const Y=p**e,U=(e+1n)*Y,S=(p*Y-1n)/(p-1n),H=(p*U-S)/(p-1n);return [H,S,U];}
function vp(q){if(q<2n)return false;for(let d=2n;d*d<=q;d++)if(q%d===0n)return false;return true;}
function ceilLog(v,n){let i=0n,t=1n;while(t<n){t*=v;i++;}return i;}
function prefix(b){
 const [H,S,U]=loc(p,b),P=dH*H,S0=dS*S,M=2n*dU*U,delta=M-P,Mc=P+S0,B=b+1n,X=p**b;
 if(delta<=0n||S0>=4n*delta)throw Error('invalid p29 prefix');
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
  while(v<=Mc*R*R*((K+1n)*(k+1n)+2n*R+1n)){k++;v*=qmin;}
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
  return 1;
 }
 const R=negativeCap(m,q);
 if(R<=q+1n){
  if(count){reason.noNextPrime++;if(S0*(q-1n)>2n*P)reason.slopeHighImpossible++;}
  return 0;
 }
 const K=3n+BigInt(bits(2n*Mc*(q+R+1n)))+BigInt(bits(R));
 let k=1n,v=q;
 while(v<=Mc*R*R*((K+1n)*(k+1n)+2n*R+1n)){k++;v*=q;}
 const F=1n+ceilLog(q,2n*Mc*(q+k+1n)*R**(k-1n));
 const D=k+ceilLog(q,2n*Mc*(R+k+1n));
 const T=k*(F>D?F:D);
 if(freezeEnvelope(m,q,T,F,D,R)){
  if(count)reason.boundedFreeze++;
  return 0;
 }
 return 2;
}


const start=Date.now(),later=[],counts=[0,0,0,0,0,0,0];
let x=1n,maxB=0;while(x*p<(1n<<5075n)){x*=p;maxB++;}
const psMax=18*(Number(p)-1)*(maxB+1),sieve=new Uint8Array(psMax+1),primes=[];
for(let q=2;q<=psMax;q++)if(!sieve[q]){
 if(q>=31)primes.push(BigInt(q));
 for(let j=q*q;j<=psMax;j+=q)sieve[j]=1;
}
let maxR=0,maxF=0;
for(let b=1n;b<=BigInt(maxB);b++){
 const m=prefix(b);
 if(m.qcap>2n*(p-1n)*m.B-1n||m.qcap>BigInt(psMax)||m.P<43n*m.S0||100n*m.delta<99n*m.S0||100n*m.delta>101n*m.S0||4n*(m.P+m.S0)*(m.S0-m.delta)>m.S0*m.S0)throw Error('uniform envelope');
 if(adapt(m)){counts[0]++;continue;}
 let pos=0,neg=0;
 for(const q of primes){
  if(q>m.qcap) break;
  if(adapt(m,q)){counts[1]++;continue;}
  const code=sharpenNew(m,q,true);
  if(code===0){counts[2]++;continue;}
  if(code===1){pos++;counts[3]++;const z=Number(m.P*q/((q-1n)*(m.M-m.delta*q)));if(z>maxF)maxF=z;}
  else{neg++;counts[4]++;const z=Number(negativeCap(m,q));if(z>maxR)maxR=z;}
 }
 if(pos||neg)later.push([Number(b),pos,neg]);
 else counts[5]++;
 counts[6]=Number(b);
}
const expected=[1044,526680,[886,24390,45321,13291,10200,21,163],[39,0,24659,20623],[[1,6,13],[2,10,15],[3,13,18],[4,15,25],[5,16,28],[6,19,33],[7,19,38],[8,24,41],[9,25,43],[10,27,49],[11,28,54],[12,30,56],[13,33,60],[14,35,64],[15,38,68],[16,40,70],[17,42,72],[18,43,79],[19,43,85],[20,45,86],[21,49,89],[22,51,91],[23,54,96],[24,55,96],[25,57,102],[26,59,106],[27,60,109],[28,62,116],[29,65,117],[30,66,120],[31,68,124],[32,68,125],[33,70,130],[34,72,132],[35,72,137],[36,77,138],[37,80,140],[38,82,145],[39,85,145],[40,84,152],[41,86,155],[42,87,160],[43,90,162],[44,91,163],[45,91,167],[46,95,167],[47,96,172],[48,95,181],[49,97,185],[50,98,189],[51,102,190],[52,104,192],[53,107,193],[54,106,197],[55,110,198],[56,111,201],[57,116,200],[58,116,205],[59,117,209],[60,119,214],[61,120,217],[62,122,217],[63,124,223],[64,125,229],[65,126,232],[66,128,235],[67,130,238],[68,132,241],[69,132,245],[70,133,249],[71,137,252],[72,137,253],[73,138,258],[74,141,2],[75,140,2],[76,145,0],[77,145,0],[78,144,0],[79,146,0],[80,147,0],[81,152,0],[82,153,0],[83,156,0],[84,157,0],[85,160,0],[86,161,0],[87,162,0],[88,164,0],[89,163,0],[90,167,0],[91,167,0],[92,166,0],[93,167,0],[94,168,0],[95,173,0],[96,179,0],[97,181,0],[98,182,0],[99,185,0],[100,187,0],[101,189,0],[102,189,0],[103,190,0],[104,192,0],[105,192,0],[106,191,0],[107,194,0],[108,196,0],[109,198,0],[110,197,0],[111,198,0],[112,198,0],[113,202,0],[114,201,0],[115,148,0],[116,134,0],[117,92,0],[118,67,0],[119,44,0],[120,31,0],[121,23,0],[122,15,0],[123,11,0],[124,8,0],[125,5,0],[126,6,0],[127,5,0],[128,2,0],[129,2,0],[130,1,0],[131,1,0],[132,1,0],[134,1,0],[136,1,0],[137,1,0],[139,1,0],[140,1,0]],4529748,3943];
if(JSON.stringify([maxB,psMax,counts,Object.values(reason),later,maxR,maxF])!==JSON.stringify(expected))throw Error('literal p29 adaptive reduction mismatch');
console.log(JSON.stringify({validated:true,maxB,psMax,counts,reason,later,maxR,maxF,elapsedMs:Date.now()-start}));
