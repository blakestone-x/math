'use strict';
// Exact adaptive exponent exclusion at p=11, a=10. Node.js 18+.
const dH=20481n,dS=2047n,dU=11264n; // U(2^10)=11·1024.
function loc(p,e){const Y=p**e,U=(e+1n)*Y,S=(p*Y-1n)/(p-1n),H=(p*U-S)/(p-1n);return [H,S,U];}
function vp(p){if(p<2n)return false;for(let j=2n;j*j<=p;j++)if(p%j===0n)return false;return true;}

const p=11n;
function ceilLog(v,n){let i=0n,t=1n;while(t<n){t*=v;i++;}return i;}
const L2=n=>n.toString(2).length;
function adapt(b){
 const B=b+1n,X=p**b,[H,S,U]=loc(p,b),H0=dH*H,S0=dS*S,U0=dU*U,Mc=H0+S0;
 const P=H0,M=2n*U0,A0=M-P;
 let qlo=1n,qhi=18n*(p-1n)*B;
 while(qlo<qhi){const q=(qlo+qhi+1n)/2n;
  if((4n*P+S0)*q*q>4n*M*(q-1n)**2n)qlo=q;else qhi=q-1n;}
 const qmax=qlo,Qb=L2(qmax),Bb=L2(B);
 if(A0<=0n)throw Error('a10 first factor');
 let up=M/A0,down=up;
 for(;up<=qmax;up++)if(vp(up)&&A0*up>M)break;
 for(;down>=13n;down--)if(vp(down)&&A0*down<M)break;
 let F=0n;
 for(const q of [13n,down])if(q>=13n&&q<=qmax&&A0*q<M){
   let z=P*q/((q-1n)*(M-A0*q));
   if(z>F)F=z;
 }
 const Fd=F>0n?F+1n+ceilLog(13n,2n*Mc*(F+2n)):0n;
 let R=0n,lateCD=0n;
 if(up<=qmax){
   const d=A0*up-M;
   R=1n+2n*P*up/d;
   lateCD=4n*S0*up/d;
 }
 let k=0n,fmax=0n,dmax=0n;
 if(R>=13n){
   const K=3n+BigInt(L2(2n*Mc*(2n*R+1n)))+BigInt(L2(R));
   k=1n;let v=13n;
   while(v<=Mc*R*R*((K+1n)*(k+1n)+2n*R+1n)){k++;v*=13n;}
   fmax=ceilLog(13n,2n*Mc*(R+k+1n)*R**(k-1n));
   dmax=k-1n+ceilLog(13n,2n*Mc*(R+k+1n));
 }
 let cd=F*Fd>lateCD?F*Fd:lateCD;
 const worst=k*(1n+(fmax>dmax?fmax:dmax));if(worst>cd)cd=worst;
 const T=L2(cd);
 // As elsewhere, logarithmic caps use strict powers of two, not floating point.
 const Y0=Math.max(T+22+Bb,19+Qb)+4;
 const R1=Math.max(T+23+Bb+Y0,20+Y0);
 const R2=Math.max(T+22+Bb+2*Qb,19+2*Qb);
 const Z1=Math.max(15+7+Bb+2*Qb+T+3,2*(19+2*Qb+3),R2+1);
 const Y1=Math.max(15+7+Bb+2*R2+T,19+Qb+2*R2,15+7+Bb+T+Z1+1,20+Qb+Z1)+4;
 function medium(Ym,Rm){
  const Zm=Math.max(T+23+Bb+Ym,20+Rm+Ym)+3;
  return [Math.max(17+T+Ym+Zm,17+Ym+Zm),Math.max(16+2*Rm+T+Ym,16+2*Rm+Ym)];
 }
 const need=Math.max(T+15+2*Qb+4,16+T+Y0+3,
  ...medium(Y0,R1).map(x=>x+3), ...medium(Y1,R2).map(x=>x+3),
  16+2*Qb+T+Z1+3,15+2*Qb+2*R2+T+3);
 return [need,L2(X)-1];
}

const started=Date.now(),excluded=[],remaining=[];
for(let b=1n;b<=384n;b++){
 const [need,have]=adapt(b);
 (have>=need?excluded:remaining).push(Number(b));
}
const expected=[...Array.from({length:154},(_,i)=>i+1),156,158,159,160,161];
if(excluded.length!==225||JSON.stringify(remaining)!==JSON.stringify(expected))
 throw Error('adaptive coverage mismatch');
console.log(JSON.stringify({excluded:excluded.length,remaining:remaining.length,specialExcluded:[155,157],largestRemaining:161,elapsedMs:Date.now()-started}));
