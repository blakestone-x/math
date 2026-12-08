'use strict';
// Exact row-wise and support-wise freezes at p=31, a=30.
const p=31n, t=1n<<p,dH=(p-1n)*t+1n,dS=t-1n,dU=p*(t/2n),qLow=37n;
const bits=n=>n.toString(2).length;
const Lg=36,Lj=31,Lw=5,Lp=5,Lpp=10;
function loc(p,e){const Y=p**e,U=(e+1n)*Y,S=(p*Y-1n)/(p-1n),H=(p*U-S)/(p-1n);return [H,S,U];}
function vp(q){if(q<2n)return false;for(let d=2n;d*d<=q;d++)if(q%d===0n)return false;return true;}
function ceilLog(v,n){let i=0n,t=1n;while(t<n){t*=v;i++;}return i;}
function prefix(b){
 const [H,S,U]=loc(p,b),P=dH*H,S0=dS*S,M=2n*dU*U,delta=M-P,Mc=P+S0,B=b+1n,X=p**b;
 if(delta<=0n||S0>=4n*delta)throw Error('invalid p31 prefix');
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
function sharpen(m,q){
 const {P,S0,M,delta,Mc}=m, gap=M-delta*q;
 if(gap===0n)throw Error('mixed equality');
 const U=2n*P;
 if(gap>0n){
  const F=P*q/((q-1n)*gap),D=F+1n+ceilLog(q,2n*Mc*(F+2n));
  return freezeEnvelope(m,q,F*D,F,D)?0:1;
 }
 const slopeLow=S0*(q-1n)<=U;
 const R=1n+(slopeLow?P:U)*q/(-gap);
 let mask=0;
 if(R>q) {
  const K=3n+BigInt(bits(2n*Mc*(q+R+1n)))+BigInt(bits(R));
  let k=1n,v=q;
  while(v<=Mc*R*R*((K+1n)*(k+1n)+2n*R+1n)){k++;v*=q;}
  const F=1n+ceilLog(q,2n*Mc*(q+k+1n)*R**(k-1n));
  const D=k+ceilLog(q,2n*Mc*(R+k+1n));
  const T=k*(F>D?F:D);
  if(!freezeEnvelope(m,q,T,F,D,R))mask|=2;
 }
 if(!slopeLow) {
  const T=4n*S0*q/(-gap),D=S0*(q-1n)/P;
  if(!freezeEnvelope(m,q,T,T/2n,D<T/2n?D:T/2n))mask|=4;
 }
 return mask;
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
let x=1n,maxB=0;while(x*p<(1n<<5425n)){x*=p;maxB++;}
const psMax=18*(Number(p)-1)*(maxB+1),sieve=new Uint8Array(psMax+1),primes=[];
for(let q=2;q<=psMax;q++)if(!sieve[q]){
 if(q>=37)primes.push(BigInt(q));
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
const expected=[1095,591840,[938,23292,48733,14546,11198,18,163],[66,0,26500,22167],[[1,6,13],[2,10,16],[3,13,21],[4,14,27],[5,17,30],[6,19,34],[7,22,39],[8,25,42],[9,27,46],[10,28,53],[11,31,55],[12,33,60],[13,35,64],[14,39,67],[15,40,70],[16,43,73],[17,42,81],[18,43,85],[19,47,87],[20,49,90],[21,54,94],[22,56,96],[23,56,99],[24,58,106],[25,60,108],[26,61,115],[27,65,117],[28,66,120],[29,67,124],[30,68,125],[31,70,131],[32,72,132],[33,74,137],[34,77,140],[35,81,145],[36,85,144],[37,85,149],[38,86,153],[39,87,160],[40,89,162],[41,91,163],[42,92,166],[43,95,167],[44,95,175],[45,96,182],[46,97,186],[47,100,188],[48,102,191],[49,107,190],[50,106,196],[51,109,197],[52,112,199],[53,116,201],[54,116,203],[55,117,209],[56,120,213],[57,120,217],[58,121,220],[59,124,225],[60,125,229],[61,125,235],[62,130,235],[63,131,239],[64,132,243],[65,133,249],[66,136,250],[67,138,252],[68,138,257],[69,141,257],[70,141,263],[71,145,265],[72,144,270],[73,144,272],[74,146,276],[75,149,106],[76,152,1],[77,154,1],[78,156,0],[79,161,0],[80,162,0],[81,163,0],[82,164,0],[83,163,0],[84,168,0],[85,167,0],[86,166,0],[87,167,0],[88,169,0],[89,176,0],[90,180,0],[91,182,0],[92,184,0],[93,187,0],[94,189,0],[95,189,0],[96,190,0],[97,192,0],[98,193,0],[99,191,0],[100,194,0],[101,196,0],[102,199,0],[103,198,0],[104,198,0],[105,199,0],[106,202,0],[107,201,0],[108,203,0],[109,204,0],[110,208,0],[111,210,0],[112,213,0],[113,213,0],[114,213,0],[115,217,0],[116,216,0],[117,168,0],[118,147,0],[119,97,0],[120,73,0],[121,52,0],[122,36,0],[123,25,0],[124,17,0],[125,12,0],[126,7,0],[127,6,0],[128,5,0],[129,3,0],[130,5,0],[131,1,0],[132,1,0],[133,2,0],[134,1,0],[135,1,0],[137,1,0],[140,1,0],[141,1,0],[142,1,0]],5476065,4288];
if(JSON.stringify([maxB,psMax,counts,Object.values(reason),later,maxR,maxF])!==JSON.stringify(expected))throw Error('literal p31 adaptive reduction mismatch');
console.log(JSON.stringify({validated:true,maxB,psMax,counts,reason,later,maxR,maxF,elapsedMs:Date.now()-start}));
