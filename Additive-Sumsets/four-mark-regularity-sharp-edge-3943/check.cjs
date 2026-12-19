'use strict';
// Numerical diagnostic only. Integrate both slack coordinates analytically.
// The finite local box below need not be a certified enclosure.
const g=1/(3*Math.sqrt(3)), z=Math.PI**2/6, n=120;
for(const e of [1e-3,1e-4,1e-5]){
 let sum=0;const pstep=4*Math.sqrt(e)/n, ustep=8*Math.sqrt(e)/n, dstep=4*e/n;
 for(let i=0;i<n;i++){
  const P=1/3-2*Math.sqrt(e)+(i+0.5)*pstep;
  for(let j=0;j<n;j++){
   const u=-4*Math.sqrt(e)+(j+0.5)*ustep, X=Math.sqrt(P)*Math.exp(u),Y=P/X;
   for(let k=0;k<n;k++){
    const delta=(k+0.5)*dstep, Q=Y*delta;
    const c=(1-P-Q)/(X+Y),w=c+delta,a=X+c,d=Y+w;
    const r=w/a,s=c/d, deficit=c*(P-Q)-(g-e);
    if(deficit<=0)continue;
    const l1=(c-s*w)/(1-r*s),l2=(w-r*c)/(1-r*s);
    const mass=2/(z*(X+Y)*(1-r*s));
    sum += mass * (deficit*deficit/(2*l1*l2));
   }
  }
 }
 const ratio=2*sum*pstep*ustep*dstep/e**4; // reflection in the symmetric box
 console.log({e,ratio,target:36*Math.sqrt(3)/Math.PI});
 if(Math.abs(ratio-36*Math.sqrt(3)/Math.PI)>0.2)throw Error('numerical edge diagnostic');
}
