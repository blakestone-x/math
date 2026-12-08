"use strict";
// Run: node verify_tower_sharpness.js
const mod=(x,m)=>(x%m+m)%m;
function inv(x,m) {
  let p=x,q=m,a=1n,b=0n;
  while(q){const z=p/q;[p,q]=[q,p-z*q];[a,b]=[b,a-z*b];}
  if(p!==1n)throw Error("nonunit");
  return mod(a,m);
}
let cases=0,exact=0;
for(const p0 of [5,7,11,13,17,19,23,29,31,16843]){
  const p=BigInt(p0),p2=p*p;
  let H=0n;
  for(let i=1n;i<p;i++)H=mod(H+inv(i*i,p2),p2);
  if(H%p)throw Error("harmonic sum nonintegral");
  for(let a=1n;a<(p0===16843?3n:p);a++){
    for(let q=1;q<=(p0===16843?1:p0===5?5:p0===7?4:p0<=13?3:2);q++){
      const P=p**BigInt(q),N=a*P,den=P**3n,M=p*den;
      let R=1n;
      for(let i=1n;i<N;i++)if(i%p)R=R*(1n+N*inv(i,M))%M;
      const expected=mod(-a*a*a*(H/p),p);
      if(mod(R-1n,den)||mod((R-1n)/den,p)!==expected)throw Error(JSON.stringify({p0,q,a:String(a)}));
      cases++;
      if(expected)exact++;
    }
  }
}
console.log({productRatioChecks:cases,nonzeroLeadingTerms:exact});
