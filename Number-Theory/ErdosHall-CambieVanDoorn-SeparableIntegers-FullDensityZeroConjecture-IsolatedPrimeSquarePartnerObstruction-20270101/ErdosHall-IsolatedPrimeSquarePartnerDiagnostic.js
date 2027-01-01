// Exact finite regression for the isolated-prime square-partner obstruction.
// Run with: node ErdosHall-IsolatedPrimeSquarePartnerDiagnostic.js
// No random inputs; all integers below 2^53. This is not the general proof.
"use strict";
function divisors(n) {
  const d=[];
  for(let x=1;x*x<=n;x++) {
    if(n%x===0) {
      d.push(x);
      if(x*x<n) d.push(n/x);
    }
  }
  return d.sort((a,b)=>a-b);
}
function interlock(m,n) {
  const a=divisors(m).slice(1), b=divisors(n).slice(1);
  for(const [u,v] of [[a,b],[b,a]]) {
    for(let i=1;i<u.length;i++) {
      if(!v.some(x=>u[i-1]<x && x<u[i])) return false;
    }
  }
  return true;
}
function prime(n) {
  if(n<2) return false;
  for(let k=2;k*k<=n;k++) if(n%k===0) return false;
  return true;
}
let checks=0, bad=[], ncount=0;
for(let A=4;A<=18;A++) {
  if(divisors(A).length<3) continue;
  let p=A**3+1;
  while(!prime(p)) p++;
  const n=A*p;
  ncount++;
  // Every partner m has r=P^-(m)<=A because A has two
  // nontrivial divisors. If m>n, interlocking at its final
  // gap (m/r,m) forces m/r<n, so m<A*n.
  // Therefore the square search below covers all possible square partners.
  for(let k=1;k*k<=A*n;k++) {
    checks++;
    if(interlock(k*k,n)) bad.push([A,p,n,k*k]);
  }
}
if (ncount!==10 || checks!==5368 || bad.length!==0) {
  throw Error(JSON.stringify({ncount,checks,bad}));
}
console.log(JSON.stringify({ncount,checks,bad}));
// Exact output: {"ncount":10,"checks":5368,"bad":[]}
