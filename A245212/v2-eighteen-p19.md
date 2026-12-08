# Dyadic exponent 18: exact exclusion at smallest odd prime 19

**Theorem.** There is no \(n=262144\cdot19^bq^cr^d\) in [OEIS A245212](https://oeis.org/A245212) with distinct odd primes \(19<q<r\) and \(b,c,d\ge1\). This excludes the full resonant smallest-prime class at dyadic exponent 18. It does not by itself exclude the other possible smallest primes.

The [residue-scaled adaptive reduction](v2-eighteen-p19-adaptive.md) covers all \(1\le b\le782\), starting from the linear-log bound, and leaves only 21,922 \((b,q)\) supports with \(b\le130\). It records which of the positive, bounded-negative, or late-negative branches remain at each support. The exact replay begins with the same branch masks, and uses the [ordinary mixed algorithm](v2-five-three-odd-prime.md) and the [affine interval and ceiling-run inverse](v2-sixteen-p17.md). In brief:

* In the positive mixed branch it applies the \(c+1\) gap bound and the mutual prime-ray bound on \(d\). The earlier simultaneous-tail bounds discard pairs when both powers are sufficiently large; the remaining pairs use the unique last-prime ceiling and modular screens.
* In the bounded negative branch it uses the uniform exponent bound before any enumeration of \(r\), then constrains \(D=d+1\) to the affine interval \(N-qg\ge1,\ Rg-N\ge0,\ g>0\) with \(N=(D-1)H+S,\ g=D(2U-H)-S\), where \(H,S,U\) are the exact cofactor values through \(q^c\). It jumps to the inclusive end of each constant ceiling \(r=\lceil N/g\rceil\), and tests the sole inverse candidate in that run if necessary. Degenerate inverse rays are checked, not discarded.
* The small residual late-negative branch has a finite \(CD\) cap. The modular and exact ceiling routine tests any candidates with \(r>R\). In this replay all 16 tested pairs fail before a terminal equality. If an exceptional fixed base divides the original prefix \(2U(2^{18}19^b)\), the code accounts for it separately; no exceptional fixed support is instantiated in the replay.

All range tests and terminal comparisons use exact integer arithmetic. An integer \(r\) passing the modular filters can still be composite; allowing it at the terminal check enlarges the tested set and cannot erase a prime solution. No tested equality occurs.

| First exponent range | Supports | Admissible bounded \(D\) | Ceiling runs | Terminal inverse tests | Positive mixed pairs | Late pairs |
|---|---:|---:|---:|---:|---:|---:|
| 1–30 | 3,043 | 839,525 | 797,047 | 135 | 237,134 | 0 |
| 31–60 | 7,553 | 5,902,845 | 5,663,983 | 285 | 1,084,667 | 0 |
| 61–90 | 7,392 | 2,825,198 | 2,706,298 | 63 | 2,377,566 | 10 |
| 91–115 | 3,912 | 0 | 0 | 0 | 2,763,779 | 6 |
| 116–175 | 22 | 0 | 0 | 0 | 836,628 | 0 |
| **Total** | **21,922** | **9,567,568** | **9,167,328** | **483** | **7,299,774** | **16** |

Run [the adaptive checker](verify_v2_eighteen_p19_adaptive.js) with no arguments. Run [the exact replay](verify_v2_eighteen_p19.js) under Node.js 18+ with the five argument pairs above: `1 30`, `31 60`, `61 90`, `91 115`, `116 175`. The 175 endpoint includes the last row of the weaker baseline envelope, and no row above 130 produces a surviving branch. The literal range, branch, and replay totals are asserted in every run.
