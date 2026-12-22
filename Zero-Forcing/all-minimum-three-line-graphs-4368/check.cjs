// Exact rank guard for all finite simple line graphs of minimum degree 3.
// No graph enumeration; no floating point in any comparison.
"use strict";
const assert=require('node:assert/strict');
function binom(n,k) {
  if(n<0||k<0||k>n)return 0n;
  let x=1n; for(let i=1;i<=k;i++) x=x*BigInt(n-i+1)/BigInt(i);
  return x;
}
function coef(a,u,k) {
  if(a<0||u<0||k<0)return 0n;
  let x=0n;
  for(let j=0;j<=k;j++) x+=binom(a,j)*binom(u,k-j)*(1n<<BigInt(j));
  return x;
}
function moore(f) {
  const r=(f-1)>>1;
  const b=i=>3*(2**((i-1)>>1));
  let sum=0; for(let i=1;i<=r;i++)sum+=b(i);
  // If f is odd, boundary incidences may count an edge twice.
  return (f%2===1)?Math.ceil((2*sum+b(r+1))/2):sum+b(r+1);
}
assert.equal(moore(17),114); assert.equal(moore(18),138);
assert(moore(17)>6*(17-1)&&moore(18)>6*(18-1));
assert(3*(2**4)>12); // recurrence increment from r>=8
let noLeaves=0,hasLeaves=0,minMargin=null;
for(let k=3;k<=16;k++) {
  for(let n=Math.max(2*k,moore(k+1));n<=6*k;n++) {
    for(let a=0;a<=((n)>>1);a++) {
      const u=n-2*a,q0=Math.max(0,3-u),q1=Math.min(3,a);
      assert(q0<=q1);
      const T=coef(a,u,k),C=(d,q)=>coef(a-q,u-d+q,k-d);
      const V0=C(3,q0),V1=C(3,q1),D=BigInt(Math.max(1,q1-q0));
      const P=V1-V0,A=D*V0-BigInt(q0)*P;
      const base=(d,q)=>BigInt(d)*A+BigInt(3*q)*P;
      const target=6n*D*binom(n-k,k);
      // l=0 also permits n=B(k+1) without an excluded root leaf.
      const margin0=6n*D*T-2n*base(2*a+2*u,2*a)-target;
      assert(margin0>=0n,JSON.stringify({k,n,a,l:0}));
      if(minMargin===null||margin0<minMargin)minMargin=margin0;
      noLeaves++;
      if(n<moore(k+1)+1)continue;
      const maxL=Math.min(u,3*k-n+a);
      if(maxL<1)continue;
      let E=0n;
      for(let d=4;d<=k+1;d++) {
        for(let q=0;q<=Math.min(a,d-1);q++) {
          const s=d-q;if(s>u)continue;
          const cd=C(d,q),cm1=C(d-1,q-1),cm0=C(d-1,q);
          const U1=BigInt(q)*cm1+BigInt(s-1)*cm0-BigInt(d-2)*cd;
          const U2=BigInt(q)*cm1+BigInt(s)*cm0-BigInt(d-1)*cd;
          assert(U1>=0n&&U2>=0n);
          const E1=2n*(3n*D*U1-base(d,q));
          const E2=3n*D*U2-base(d,q);
          if(E1>E)E=E1;
          if(s>=2&&E2>E)E=E2;
        }
      }
      for(let l=1;l<=maxL;l++) {
        const margin=6n*D*T-2n*base(2*a+2*u-l,2*a)-BigInt(l)*E-target;
        assert(margin>=0n,JSON.stringify({k,n,a,l}));
        if(margin<minMargin)minMargin=margin;
        hasLeaves++;
      }
    }
  }
}
assert.equal(noLeaves,4889);assert.equal(hasLeaves,2485);
console.log("PASS", {noLeaves,hasLeaves,minScaledMargin:minMargin.toString()});