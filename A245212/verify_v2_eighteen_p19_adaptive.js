'use strict';
// Exact row-wise and support-wise freezes at p=19, a=18.
const p=19n, dH=9437185n,dS=524287n,dU=4980736n,qLow=23n;
const bits=n=>n.toString(2).length;
const Lg=24,Lj=19,Lw=5,Lp=5,Lpp=9;
function loc(p,e){const Y=p**e,U=(e+1n)*Y,S=(p*Y-1n)/(p-1n),H=(p*U-S)/(p-1n);return [H,S,U];}
function vp(q){if(q<2n)return false;for(let d=2n;d*d<=q;d++)if(q%d===0n)return false;return true;}
function ceilLog(v,n){let i=0n,t=1n;while(t<n){t*=v;i++;}return i;}
function prefix(b){
 const [H,S,U]=loc(p,b),P=dH*H,S0=dS*S,M=2n*dU*U,delta=M-P,Mc=P+S0,B=b+1n,X=p**b;
 if(delta<=0n||S0>=4n*delta)throw Error('invalid p19 prefix');
 let lo=1n,hi=18n*(p-1n)*B;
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
   R=1n+2n*P*up/d;
   lateCD=4n*S0*up/d;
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
const start=Date.now(),left=[],rowStats=[],masks=new Array(8).fill(0),sharpRows=[];
if(!(19n**782n<(1n<<3325n)&&19n**783n>(1n<<3325n)))throw Error('linear cutoff');
const psMax=18*18*783,sieve=new Uint8Array(psMax+1),primes=[];
for(let q=2;q<=psMax;q++)if(!sieve[q]){
 if(q>=23)primes.push(BigInt(q));
 for(let d=q*q;d<=psMax;d+=q)sieve[d]=1;
}
for(let b=1n;b<=782n;b++){
 const m=prefix(b);
 if(adapt(m))continue;
 let n=0,f=0,rem=0;
 for(const q of primes){
  if(q>m.qcap)break;
  if(adapt(m,q))n++;else {f++;const s=sharpen(m,q);masks[s]++;if(s)rem++;}
 }
 if(rem)sharpRows.push([Number(b),rem]);left.push(Number(b));rowStats.push([Number(b),n,f]);
}

const counts=[left.length,rowStats.reduce((s,x)=>s+x[1],0),rowStats.reduce((s,x)=>s+x[2],0),rowStats.filter(x=>x[2]>0).at(-1)[0]];
const baselineRows=[...Array.from({length:150},(_,i)=>i+1),152,154,170,175];
const remain=sharpRows.reduce((a,x)=>a+x[1],0),last=sharpRows.at(-1)[0];
if(JSON.stringify(left)!==JSON.stringify(baselineRows)||JSON.stringify(counts)!==JSON.stringify([154,20814,57191,170])||
 JSON.stringify(masks)!==JSON.stringify([35269,7844,5945,0,4399,0,3734,0])||
 remain!==21922||last!==130||sharpRows.length!==123)throw Error('sharp adaptive assertion');
console.log(JSON.stringify({initialB:782,excludedRows:782-left.length,supportExcluded:counts[1],baselineRemaining:counts[2],
 baselineHighestB:counts[3],branchwiseExcluded:masks[0],remaining:remain,finalHighestB:last,rowCount:sharpRows.length,masks,elapsedMs:Date.now()-start}));
