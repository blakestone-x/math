// Exact guards for the rectangle component-calibration proof.
// Run: node check.mjs    No packages, data files or floating arithmetic.
const E = 100000000n, N = 16n;
const check = ok => { if (!ok) throw Error("guard failed"); };
const m = n => BigInt(n)*E/1000n;
const Q = 86602600n;
check(4n*Q*Q > 3n*E*E && Q+m(130) < E);
const p = x => {
  check(0n <= x && x <= E);
  const y = E*E-x*x;
  let a=0n, b=E+1n;
  while (b-a>1n) {
    const t = (a+b)/2n;
    if(t*t<=y) a=t; else b=t;
  }
  check(a*a<=y && (a+1n)*(a+1n)>y);
  return a;
};
const h = x => 2n*p(x)-E;
const L = A => x => E+2n*(p(A+x)-p(A)-1n);
const LQ = x => 2n*p(Q+x);
const min = (x,y) => x<y ? x : y;
const C = x => min(L(m(400))(x),p(2n*x));
// Chord lower sum in units of 1/(2 N E^2).
const den = 2n*N*E*E;
const T = (f,x) => {
  check(x%N===0n && f(x)>0n);
  let s = f(0n)+f(x);
  for(let i=1n;i<N;i++) s+=2n*f(i*x/N);
  return s*x;
};
const J = [
  T(LQ,m(130))+T(h,m(650)),
  T(L(m(650)),m(300))+T(h,m(480)),
  T(L(m(480)),m(400))+T(h,m(400)),
  2n*T(C,m(450)),
  T(LQ,m(130)),
  T(L(m(480)),m(400)),
  T(L(m(480)),m(120))
];
const numerators = [641320n,633904n,648222n,621217n,90013n,270144n,111211n];
J.forEach((v,i) => check(v*1000000n/den === numerators[i]));
for (const v of J.slice(0,4)) check(v*1000n > 615n*den);
check(J[4]*1000n > 85n*den && J[5]*1000n > 265n*den);
check(J[6]*1000000n > 926n*120n*den);
const upper = E+2n*(p(m(600))+1n-p(m(480)));
check(upper-LQ(m(120)) < m(520));
for (const k of [1n,2n]) {
  const t = 1000n-32n*k; // thousandths
  check(240n*k<t && 926n*t*t>120n*k*1000000n);
  check((926n*t-32n*k*520n)*t + 120n*k*1000000n > 1000000n*t);
}
console.log("PASS: four bridges, ordinary charges and two end-band minima.");
