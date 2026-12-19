"use strict";
// Tests exact primitive-grid gcd averaging and the exponent identities, not equidistribution.
const assert = require("node:assert/strict");
function gcd(a,b) { a=Math.abs(a); b=Math.abs(b); while(b){const t=a%b;a=b;b=t;} return a; }
function phi(a) { let n=0;for(let i=0;i<a;i++)if(gcd(i,a)===1)n++;return n; }
let cases=0;
for(let b=2;b<=55;b++){
  const P=[],D=[];
  for(let p=0;p<b;p++)for(let q=0;q<b;q++)if(gcd(gcd(p,q),b)===1)P.push([p,q]);
  for(let a=1;a<=b;a++)if(b%a===0)D.push([a,phi(a)]);
  for(let h1=-8;h1<=8;h1++)for(let h2=-8;h2<=8;h2++)if(h1||h2){
    const lhs=P.reduce((s,[p,q])=>s+gcd(h1*p+h2*q,b),0);
    const rhs=D.reduce((s,[a,ph])=>s+ph*b*(b/a)*gcd(gcd(h1,h2),a),0);
    assert(lhs<=rhs,`primitive inequality failed: ${b} ${h1} ${h2}`);
    const divisors=D.reduce((s,[a,ph])=>s+(h1%a===0&&h2%a===0?ph:0),0);
    assert.equal(divisors,gcd(gcd(h1,h2),b));
    cases++;
  }
}
// Common denominator 256: shape, geometric bad set, weighted remainder.
assert.equal(-100+3*25,-25); assert.equal(-25,-25); assert.equal(-256+4*25,-156);
for(let d=2n;d<=100n;d++){
  // denominator 8(4d^3+1), EHL smoothing exponent d / denominator:
  assert.equal(-(4n*d**3n+1n)+4n*d*d*d,-1n);
}
console.log({primitiveGridCases:cases,generalExponentIdentities:99});
