"use strict";
// Finite integer audit of six-mark shell splits and exponent margins.
let charges=0,critical=0,high=0,two=0,orders=0,moments=0;
for(const D of [40,80,100,160]){
 for(let v=0;v<=3*D/4;++v)for(let a=0;a<=D;++a){
  const hi1=4*(a+3*v-3*D), hi2=4*(3*D-5*a);
  if(v<=2*(D-a) && Math.min(hi1,hi2)>-D/2) throw Error("three-ray high exponent");
  ++high;
  if(v<=D-a && Math.min(2*a-D,-2*a)>-D/2)throw Error("two-ray exponent");
  ++two;
  for(let h=0;h<=a && a+h+v<=2*D;++h){
   // E1,...,E4 scaled by 2D.
   const e1=2*(a+3*v-3*D),e2=2*(3*h-2*a+4*v-3*D);
   const e3=2*(3*h-2*a-3*D)+7*v,e4=2*(2*h-a+3*v-3*D);
   if(100*e1>=-2*D&&100*e2>=-2*D){
    if(100*e3>=-2*D||100*e4>=-2*D||h>=a)throw Error("localized corner");
    ++critical;
   }
   if(Math.min(100*e1,100*e2,Math.max(100*e3,100*e4))>=0)throw Error("missing saving");
   ++charges;
  }
 }
}
for(let b=4;b<=48;++b)for(let l=1;l<=b;++l)if(b%l===0)for(let j=2;j<=4;++j)for(let k=j;k<=4;++k){
 // Ratio of exact-order ray factor to main target has ell-power ≤ b-power.
 const B=BigInt(b),L=BigInt(l),d=BigInt(j-1);
 if(L**d>B**d)throw Error("exact order");
 ++orders;
}
for(let b=1;b<=120;++b)for(let N=1;N<=b;++N){
 // Check the divisor-group bound by an exact rational bound on each harmonic shell.
 const gcd=(a,b)=>b?gcd(b,a%b):a;
 let denom=1n,sum=0n,tau=0;
 for(let g=1;g<=b;++g)if(b%g===0)++tau;
 for(let n=Math.floor(N/2)+1;n<=N;++n){
  const g=BigInt(gcd(n,b));sum=sum*BigInt(n)+g*g*denom;denom*=BigInt(n);
 }
 if(sum>2n*BigInt(N*tau)*denom)throw Error("gap moment");
 ++moments;
}
console.log({charges,critical,high,two,orders,moments});
