'use strict';
const q=1000n,q2=q*q,q3=q2*q,q4=q2*q2;
const fd=81n*q4,ud=432n*q4,dd=108n*q3;
let feasible=0;
for(let e0=0n;e0<9n;e0++){
 const e1=e0+1n,d0=q-e1,d1=q-e0;
 // U(e0)=-11/16+(11/4)e0+(427/432)d1^4.
 const un=(-297n*q+1188n*e0)*q3+427n*d1**4n;
 for(let x0=0n;x0<300n;x0++)for(let y0=0n;y0<300n;y0++){
  const x1=x0+1n,y1=y0+1n;
  const a0=d0-2n*x1-y1,a1=d1-2n*x0-y0;
  const b0=d0+x0-y1,b1=d1+x1-y0;
  const c0=d0+x0+2n*y0,c1=d1+x1+2n*y1;
  if(5n*a1<3n*q||2n*c0>3n*q)continue;
  if(a0<=0n||b0<=0n||c0<=0n)throw Error('nonpositive endpoint');
  const pu=d1**3n-3n*d0*(x0*x0+x0*y0+y0*y0)
      +(y1>=x0?(2n*x1+y1)*(y1-x0)*(x1+2n*y1):(2n*x0+y0)*(y1-x0)*(x0+2n*y0));
  const dn=4n*(pu-q3)+(18n+27n*e1)*q2;
  if(dn<0n)continue;
  const aa=a0*a0,bb=b0*b0,cc=c0*c0;
  const fn=6n*(aa*bb+aa*cc+bb*cc)+4n*(aa*a0*b0+(bb*b0+cc*c0)*a0);
  const qn=(24n*a1*b1+12n*(a1*a1+b1*b1))*a0*b0
       +24n*b1*c1*b0*c0+(24n*c1*a1+12n*c1*c1)*a0*c0;
  const qd=3n*q*a0*b0*c0;
  const den=fd*ud*dd*qd;
  const num=fn*ud*dd*qd-un*fd*dd*qd-qn*dn*fd*ud;
  if(1000n*num<=7n*den)throw Error([e0,x0,y0].join(','));
  feasible++;
 }
}
if(feasible!==49105)throw Error('coverage mismatch: '+feasible);
console.log('49105 boxes with uniform rational margin greater than 7/1000');