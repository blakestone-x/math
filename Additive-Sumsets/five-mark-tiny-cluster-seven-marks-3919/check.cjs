'use strict';
// Bounded integer regressions for circuit identities and the shell arithmetic.
const assert=(cond,what)=>{if(!cond)throw Error(what)};
let exponents=0,repairs=0,circuits=0,contracts=0;
const Q=120;
for(let u=0;u<=3*Q/4;u++)for(let x=0;x<=u;x++)for(let y=0;y<=Q;y++){
  const m=u-x,k=2*Q-u-y;
  const a=x+y-4*Q+k+Math.min(6*m,3*k);
  const b=x+y-4*Q+2*k+Math.min(4*m,2*k);
  const aa=Math.min(5*u-5*x-2*Q,4*Q-4*u+x);
  const bb=Math.min(2*u-3*x,4*Q-4*u+x);
  assert(a<=aa&&b<=bb,'shell envelope');
  assert(3*Math.max(aa,bb)<=4*Q,'4/3 power');
  if(3*(5*u-5*x-2*Q)>4*Q||3*(2*u-3*x)>4*Q)repairs++;
  exponents++;
}
for(let n=3;n<80;n++)for(let y=1;y<n;y++)for(let a=1;2*a*y<n;a++)for(let b=a+1;2*b*y<=n;b++)for(const upper of [false,true]){
  const end=upper?n:0,i=upper?n-a*y:a*y,j=upper?n-b*y:b*y;
  assert(b*i===a*j+(b-a)*end,'weighted lift');
  assert(b>a,'free-mass drop');
  circuits++;
}
for(let n=2;n<=100;n++)for(let u=1;u<=n;u++)for(let h=1;h<=n;h++){
  const H=BigInt(h), U=BigInt(u), N=BigInt(n);
  const mNum=U*H<N ? U*H:N, mDen=U*H;
  assert(U*H*mNum<=N*mDen,'width contraction');
  contracts++;
}
console.log({exponents,repairs,circuits,contracts});
