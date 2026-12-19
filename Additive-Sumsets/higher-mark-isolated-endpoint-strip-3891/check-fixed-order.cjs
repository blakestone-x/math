"use strict";
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
let tests=0;
for(let ell=2;ell<=145;ell++)for(let c=0;c<ell;c++){
 const f=gcd(c,ell), counts=new Int32Array(ell);
 for(let h=0;h<ell;h++)if(gcd(h,ell)===1)counts[h*c%ell]++;
 for(let U=1;U<=Math.floor(ell/2);U++){
  let n=0;for(let v=-U;v<=U;v++)if(v)n+=counts[(v+ell)%ell];
  if(n>2*U||((counts[0]>0)!==(c===0)))throw Error("fixed residue count");
  tests++;
 }
}
console.log({tests});
