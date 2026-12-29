// Exact diagnostic for the infinite-tree deficiency recurrence.
// Run: node check.js
// Only finite initial equations are tested; the proof establishes convergence
// and deficiency on the actual infinite tree.
"use strict";
const N=120;
const p=[1n,1n];
for(let n=1;n<N;n++)p.push(p[n]+(1n<<BigInt(2*n))*p[n-1]);
// Vertex value at level n is i^n p[n]/den[n].
const den=Array.from({length:N+1},(_,n)=>1n<<BigInt(n*(n+1)));
let recurrenceChecks=0,boundChecks=0;
for(let n=0;n<N;n++){
  const children=1n<<BigInt(2*(n+1));
  // A f=i f, factoring out i^(n+1) and using the common denominator.
  if(n===0){
    if(children*p[1]!==den[1])throw Error("root equation");
  }else{
    const common=den[n+1];
    const lhs=children*p[n+1]-p[n-1]*(common/den[n-1]);
    const rhs=p[n]*(common/den[n]);
    if(lhs!==rhs)throw Error("vertexwise recurrence at "+n);
  }
  recurrenceChecks++;
  // r_n = p_n / 2^(n(n+1)/2) <= (7/8)^n.
  const normDen=1n<<BigInt(n*(n+1)/2);
  if(p[n]*(8n**BigInt(n))>normDen*(7n**BigInt(n)))
     throw Error("normalized bound at "+n);
  boundChecks++;
}
console.log({recurrenceChecks,boundChecks});
