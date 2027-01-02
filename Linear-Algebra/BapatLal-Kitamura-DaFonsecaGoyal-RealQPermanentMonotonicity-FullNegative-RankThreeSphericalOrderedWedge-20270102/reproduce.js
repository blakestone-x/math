// Exact integer arithmetic for the strict spherical Gini lower bound.
function isqrt(x) {
  if (x < 2n) return x;
  let a = 1n << BigInt(Math.ceil(x.toString(2).length / 2));
  while (true) { const b = (a + x/a) >> 1n; if (b >= a) return a; a = b; }
}
const L = 1000000n, A = [1901n,1374n,628n,101n];
let S = 0n;
for(let i=0n;i<100n;i++) {
  let b = 4n*L;
  for(const a of A) b -= isqrt(5n*L*L*i*i/(5n*i*i+2n*a));
  S += b*b;
}
const D = 20n*16n*L*L;
if(S!==120847802175966n || (1500n*S+D)*1000n >= 379n*1500n*D) throw Error("FAIL");
if(1419n**2n <= 2000000n) throw Error("FAIL Gini threshold");
console.log("PASS: S = "+S+", integral bound <379/1000, Gini >1419/2000 >1/sqrt(2)");

