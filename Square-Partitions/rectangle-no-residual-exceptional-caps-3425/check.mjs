// Run: node check.mjs. BigInt arithmetic only for the mathematical bounds.
const U = 10n ** 12n;
const min = (a, b) => a < b ? a : b;
const max = (a, b) => a > b ? a : b;
function need(test) { if (!test) throw Error("bound failed"); }
function div(a, b) { need(a % b === 0n); return a / b; }
function isqrt(v) {
  let l = 0n, r = U + 1n;
  while (r - l > 1n) {
    const m = (l + r) / 2n;
    if (m*m <= v) l = m; else r = m;
  }
  need(l*l <= v && v < (l+1n)*(l+1n));
  return l;
}
// [row, 1000*h, c, 2*z]. The padding row also covers a missing chamber.
const base = [
  ["-",1n,0n,0n],
  ["I0",2260n,2n,12n], ["I3",2260n,4n,6n],
  ["W0",1598n,1n,6n], ["W1",1598n,2n,4n], ["W2",1598n,4n,2n]
];
const corners = [["C0",1130n,1n,3n], ["C1",1130n,2n,1n]];
const P = div(610n*U,1000n);
for (const n of [1n,2n]) for (const split of [true,false]) {
  let count=0, least=U, witness="";
  const rows = n===1n ? base.concat(corners) : base;
  for (let i=0n; i<708n; ++i) {
    const a=div(i*U,1000n), b=div((i+1n)*U,1000n);
    const Y=U-div(b*b,U), d=div(P*(3n*U-a),U)-U;
    const Q=b<=div(57n*U,100n) ? U : div(123n*U,100n);
    need(2n*b*d*(4n*U+d)<(Q+Y)*P*(2n*U+d));
    const X=split ? Y : U;
    const D=split ? U-a : 2n*U-a-100n*(isqrt(U*U-a*a)/100n);
    const g=div(131n*X,1000n);
    need(D>g && g>0n);
    const rate=div(Q*(D-g),U);
    const entries=rows.map(([name,h,c,z])=>{
      c=min(c,n+2n);
      const turn=div(853n*z*b,2000n);
      const cap=c===0n ? 0n : c*D-max(1n,c-n)*g;
      return {name,h,turn,limit:min(cap,turn+rate)};
    });
    // All ordered row pairs, first coordinate filled first.
    for (const e of entries) for (const f of entries) {
      const total=min((n+2n)*D-2n*g,e.turn+f.turn+rate);
      const x=min(e.limit,total), y=min(f.limit,total-x);
      need(x>=0n && y>=0n);
      const h=e.h, k=f.h;
      const den=U*h*h*k*k;
      const gapNum=X*den-1000000n*(x*x*k*k+y*y*h*h);
      need(gapNum>0n);
      const floorGap=gapNum/den;
      if (floorGap<least) {
        least=floorGap;
        witness=[i,e.name,f.name].join("/");
      }
      ++count;
    }
  }
  console.log("n="+n,split?"split":"full",count,
              "margin units >=",String(least),"at",witness);
}
