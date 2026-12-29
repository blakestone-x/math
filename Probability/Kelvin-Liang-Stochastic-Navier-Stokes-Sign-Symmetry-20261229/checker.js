'use strict';
let count=0,coeff=0,zero=0;
const dot=(a,b)=>a[0]*b[0]+a[1]*b[1], cr=(a,b)=>a[0]*b[1]-a[1]*b[0], neg=a=>a.map(x=>-x), add=(a,b)=>a.map((x,i)=>x+b[i]), eq=(a,b)=>a.every((x,i)=>x===b[i]);
for(let i=-5;i<=5;i++)for(let j=-5;j<=5;j++)for(let u=-5;u<=5;u++)for(let v=-5;v<=5;v++){
 const p=[i,j],q=[u,v],s=add(p,q),C=cr(p,q);if(!C)continue;
 const F=[p,neg(p),q,neg(q),s,neg(s)],K=dot(p,p),J=dot(q,q),L=dot(s,s),D=K*J*L;
 let A=[0,0,0];
 for(let r=0;r<6;r++)for(let a of F)for(let b of F)if(eq(add(a,b),F[r])){
 const div=dot(F[r],F[r])*dot(a,a);
 if(cr(a,b)!==0 && D%div!==0)throw Error("denom");
 if(cr(a,b)!==0)A[r>>1]+=D/div*cr(a,b);
 }
 const target=[L-J,K-L,J-K].map(x=>2*C*x);
 if(A.some((x,i)=>x!==target[i]))throw Error(JSON.stringify({p,q,A,target}));
 if(A.reduce((a,b)=>a+b,0)!==0||A[0]*K+A[1]*J+A[2]*L!==0)throw Error("invariants");
 count++;coeff+=3;if(A.every(x=>x===0))zero++;
}
console.log({count,coeff,zero});
