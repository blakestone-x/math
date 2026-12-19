"use strict";
const assert=require("node:assert/strict");
const gcd=(a,b)=>b?gcd(b,a%b):a;
let shifts=0, shearCases=0;
for(let m=2;m<=150;m++)for(let j=1;j<m;j++){
  if(gcd(j,m)!==1)continue;
  let k=1;while(k*j%m!==1)k++;
  const a=Math.min(k,m-k);
  for(const n of [j-m,j,j+m,2*m+j]){
    const z=Math.round(a*n/m);
    assert.equal(Math.abs(a*n-z*m),1);
    shifts++;
  }
  for(const [c,d] of [[0,1],[1,3],[-7,9],[37,2],[m+1,2],[3*m-1,4]]){
    // Scale n+mτ and the two target bounds by 2ad.
    const factor=2*a*d, center=c*2*a, radius=2*d;
    const low=center-radius, high=center+radius;
    let mass=0;
    for(let n=j-25*m;n<=j+25*m;n+=m){
      const midpoint=n*factor, half=m*a*d;
      mass+=Math.max(0,Math.min(high,midpoint+half)-Math.max(low,midpoint-half));
    }
    // Integral in τ is mass/(factor*m) = 2/(a*m).
    assert.equal(mass,4*d); shearCases++;
  }
}
console.log({shifts,shearCases});
