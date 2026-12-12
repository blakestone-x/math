# A245212 at \(v_2=35\): fixed \(p=101\) pilot

**Scoped result.** There is no solution of \(H(n)+\sigma(n)=2n\tau(n)\) with \(n=2^{35}101^bq^cr^d,\ 101<q<r\) odd primes and \(b,c,d\ge1\), in the fixed negative-mixed quadrant of the [nominal support partition](nominal-prime-upper-support.md). In this slice the support partition retains exactly the five triples below. No other first-prime selector was run. This standalone pilot does not certify any other fixed supports.

The [high-prime preflight proof](v2-thirtyfive-fixed-high-preflight.md) establishes the applicable axis floors, three-exponent analytic cutoff, asymmetric harmonic boxes, the frozen two-exponent cutoff and the terminal prime-power ray identity. This pilot reconstructs and asserts the previously frozen workload before entering the ray loops. It uses the same separately disjoint partitions by the first coordinate below its cap. In the second-axis branch, the last exponent floor is raised to the earlier-axis pair cap as required for disjointness. An H-only comparison pruned one of the 263 first-axis slots. One of the five complete supports, \((101,107,113)\), is excluded **solely by the analytic exponent floors and analytic top cutoff**, with zero second or terminal work.

## Exhaustive finite ray screen

For each remaining second slot, compute the prefix integers \(H',S',D'\) as in the preflight proof and set \(Z=(v-1)S'-H'\) and \(T'=AD'(v-1)-vH'\) for the last prime \(v\). A solution must have
\[
  (vY-1)Z=(v-1)B YT',\qquad Y=v^{B-1},\quad B\ge2.
\]
The preflight proof excludes the case \(Z=T'=0\) identically. A one-zero pair or opposite signs has no solution, and the identity implies \(v\mid Z\) since \(v\mid Y\) and \((v,vY-1)=1\). Otherwise the unique shifted exponent is \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\). The code rejects candidates below the necessary last-axis floor. Also \(\gcd(vY-1,Y)=1\), so \(Y\mid Z\) and \(B-1<\operatorname{bitlength}|Z|\); the bit guard is applied before creating \(Y\). If the divisibility filter passed, the checker would evaluate both the ray identity and the original integer equality and fail on a witness or disagreement. No tested ray reached that last step.

| \((101,q,r)\) | First slots | Second windows | Second slots | Sign rejects | \(v\nmid Z\) | Last exponent bit rejects | \(v^{B-1}\nmid Z\) | Terminal equality tests |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| \((101,103,107)\) | 63 | 119 | 2,541 | 1,087 | 1,443 | 1 | 10 | 0 |
| \((101,103,109)\) | 76 | 144 | 3,529 | 1,461 | 2,056 | 0 | 12 | 0 |
| \((101,103,113)\) | 65 | 130 | 6,688 | 3,931 | 2,727 | 7 | 23 | 0 |
| \((101,107,109)\) | 59 | 118 | 6,342 | 4,535 | 1,796 | 0 | 11 | 0 |
| \((101,107,113)\) | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| **Total** | **263** | **511** | **19,100** | **11,014** | **8,022** | **8** | **56** | **0** |

The exclusive one-zero and below-floor counters were both zero. Sum of the displayed rejection categories is 19,100. The actual maximum \(\operatorname{bitlength}|Z|\) was 1,068, within the predeclared 1,105. The largest materialized \(Y\) was 4,768 bits, within the conservative 7,735-bit construction cap. The caps on first and second exponents and all per-support slot counts are hard assertions. A peak RSS check runs at every first slot, every second window, every 64 ray slots, and at completion.

## Replay

`timeout -k 1 20 node --max-old-space-size=96 verify_v2_thirtyfive_fixed_p101_pilot.js`

There is no other selector in this script. Set `BOUNDS_ONLY=1` to reconstruct the frozen plan without entering the 19,100 ray loops. One-process full pilot measured 0.175 seconds and 48,640 KiB peak Node RSS, below 20 seconds and 150 MiB. Canonical source SHA-256 (including final newline): `62862b61a0d51386171e7571e53054b264b33fcd5d28c68a00a6eda04b1ec97b`. Its only changes after the successful execution were assertions of the emitted deterministic outcome counters; final source passed Node syntax check.
