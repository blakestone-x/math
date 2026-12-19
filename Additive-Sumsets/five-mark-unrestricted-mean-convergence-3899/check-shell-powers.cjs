"use strict";
const check=(x)=>{if(!x)throw Error("shell algebra");};
const min=(x,y)=>x<y?x:y;
let scales=0,charges=0;
for(let l=3n;l<=65n;l++){
 const b=l**3n;
 for(let A=1n;A<=b;A=A*2n+1n){
  for(let B=1n;B<=A;B=B*2n+1n){
   const U=min(l*l,b*b/(A*B));
   // δ_A(B/A)^3(U²/b)² ≤ b^(11/3)/A^5.
   check(B**3n*U**4n*A**3n<=l**11n*b**3n);scales++;
   const V=min(l*l,b/B);
   // δ_B V²/b ≤ b^(-1/3).
   check(B*V*V*l<=b*b);charges++;
  }
 }
}
console.log({scales,charges});
