# A245212 at \(v_2=35\): exact fixed \(p=67\) selector

No solution of \(H(n)+\sigma(n)=2n\tau(n)\) occurs in the fixed negative-mixed support class with \(n=2^{35}67^bq^cr^d\), \(67<q<r\) odd primes and \(b,c,d\ge1\). The [preceding conditional vertex and \(p=67\) preflight proof](v2-thirtyfive-fixed-p67-preflight.md) and [nominal prime support lemma](nominal-prime-upper-support.md) specify the exact 796 supports and predeclared workload. No other fixed lower selector was tested.

The checker reconstructs and asserts the entire bounded support/exponent plan before entering any terminal loop. Use the [axis, analytic-top, frozen-pair and ray criteria](v2-thirtyfive-fixed-high-preflight.md), with the \(p=67\) preflight's admissible ordered minima and reciprocal error bound. In each stage select the first coordinate below cap and raise earlier floors accordingly. The analytic-only supports have no first slots; the H-only first-slot cuts reject all possible second slots for those slices. The final ray with last base \(v\) has \(Z=(v-1)S'-H'\), \(T'=36D'(v-1)-vH'\); both cannot vanish together. Necessary conditions then are same signs, \(v\mid Z\), the unique \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) meeting its last floor, \(B-1<\operatorname{bitlength}|Z|\), and \(v^{B-1}\mid Z\). Any case passing all these steps would be checked with both the ray identity and the original equality; none did.

| Quantity | Exact |
|---|---:|
| Fixed supports | 796 |
| Analytic-only supports | 17 |
| First exponent slots / H-only cuts | 34,061 / 337 |
| Nonempty second windows | 54,334 |
| Entered terminal ray slots | 1,781,320 |
| Zero-coefficient rejects | 0 |
| Opposite-sign rejects | 710,760 |
| \(v\nmid Z\) rejects | 1,057,731 |
| Below-candidate last floor | 120 |
| Candidate exponent bit bound | 1,661 |
| \(v^{B-1}\nmid Z\) rejects | 11,048 |
| Final prime-power equality tests | 0 |
| Largest actual \(|Z|\) and trial prime power in bits | 1,999 / 10,200 |

The exclusive rejection counts sum to all entered slots. The checker emits the 17 analytically empty supports separately. The proved global and per-support counts are hard guards, including no more than 7,497 rays in any support; the hard coefficient and prospective power size limits were 2,164 and 25,968 bits.

Replay the one selector; do not supply an argument:
`timeout -k 1 45 node --max-old-space-size=96 verify_v2_thirtyfive_fixed_p67.js`

The run took 5.874 seconds, peak Node RSS 137,512 KiB, within 150 MiB. The exact plan and per-support result digests and aggregate counters are asserted in the frozen source. This final source only added those literal assertions after the successful run, and was syntax-checked. SHA-256 with final newline: `c77a3523d65163151fd282dd5e6478b9b33cf5b6e9cfbbbd7cacac3cec90dc29`.

Together with the 976 fixed \(p\ge71\) supports already handled, this excludes all 1,772 fixed supports with \(p\ge67\). The 29,228 fixed supports with \(p\le61\) and the full \(v_2=35\) case are not certified here.

An independent replay passed unchanged source with `--max-old-space-size=64`, peak RSS 141,440 KiB and the same exact plan and result digests. Use the 64 MiB heap option if the replay reaches the script's RSS ceiling with 96 MiB.
