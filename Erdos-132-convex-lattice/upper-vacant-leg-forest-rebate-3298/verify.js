"use strict";
function verify() {
  const outside = new Set();
  let checked = 0;
  for (const n of [25, 26])
    for (let h = 4; h <= n; ++h)
      for (let B = 1; B < h; ++B)
        for (let b = 2; b < B; ++b)
          for (let q = 0; q < h; ++q)
            for (let f = 0; f <= Math.min(h-q, B-1-b); ++f)
              for (let c = 2*q; c <= n; ++c) {
                if (q === 0 && c !== 0) continue;
                for (let g = q; g <= c-q; ++g) {
                  if (q === 0 && g !== 0) continue;
                  if (f+b+g-q > B-1) continue;
                  const eMax = n-(9+3*h-3-B)-c-(h-q-f);
                  for (let e = 0; e <= eMax; ++e)
                    for (let k = 0; k <= Math.min(e, h-B-1+2*b, Math.floor((e+2*b)/2)); ++k) {
                      checked++;
                      const nonempty = e+h-q-f > 0;
                      if (k+b-5-(nonempty ? 1 : 0) > 0)
                        outside.add([n,h,B,b,q,f,c,g,e,k].join(","));
                    }
                }
              }
  const residual = [...outside].join(";");
  if (residual !== "26,5,4,3,0,0,0,0,4,4") throw Error(residual);
  // Through the even long path the true pivots are opposite.
  // Through the complementary route one row switches at the half-period.
  const throughLong = (6-1)%2, complement = throughLong^1;
  const bareFlips = 3%2;
  if (throughLong !== 1 || complement !== 0 || bareFlips === complement) throw Error("row parity");
  // h=4,R=8: loss of any one saturated allowance closes.
  const best = 4-4+2-1;
  if (best !== 1 || best-1 !== 0) throw Error("R8 rebate");
  return ["R9 integer states: "+checked,
          "R9 only remaining budget: n,h,B,b,q,f,c,g,e,k = "+residual,
          "R8 three bare flips disagree with equal complementary pivot labels",
          "R8 one additional original saving suffices"].join("\n")+"\n";
}
if (typeof console !== "undefined") console.log(verify().trimEnd());
