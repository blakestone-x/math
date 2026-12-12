# A245212 at \(v_2=35\): exact fixed \(p=43\), shard 52 only

No solution to \(H(n)+\sigma(n)=2n\tau(n)\) occurs on the **25 fixed supports in \(p=43\) shard 52**, with positive exponents on the three odd primes. These are the \([3625,3650)\) rows of the [arithmetically certified fixed \(p=43\) catalog](v2-thirtyfive-fixed-p43-preflight.md), inclusive \((q,r)\) endpoints \((401,421)\) and \((421,439)\). No other \(p=43\) shard or smaller-prime class was terminally evaluated.

The checker verifies the unchanged full ordered support list and packed-plan digest and reconstructs each exact first- and second-window budget only for this shard. The [conditional ordered vertex proof](v2-thirtyfive-fixed-p67-preflight.md) and [analytic axis, pair, and terminal bounds](v2-thirtyfive-fixed-high-preflight.md) justify choosing the first position below its cap, raising earlier coordinates' floors in later branches. The seven analytically empty supports have \((q,r)\) equal to \((401,461),(401,463),(401,467),(409,449),(419,439),(419,443),(421,439)\); they have no first slots or rays.

On a remaining last-prime ray, a solution must satisfy \((vY-1)Z=(v-1)BYT'\), \(Y=v^{B-1}\), \(B\ge2\), \(Z=(v-1)S'-H'\), \(T'=36D'(v-1)-vH'\). Both coefficients cannot vanish simultaneously. For nonzero like-signed coefficients, the exact checks are \(v\mid Z\), the only candidate \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) with the raised last floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). The code would compare the original equality and the ray identity only if those conditions all passed. There were no such survivors.

| Quantity | Exact observed |
|---|---:|
| Supports / analytic only | 25 / 7 |
| First slots / H-only cuts | 1,198 / 0 |
| Second windows | 1,509 |
| Entered ray slots | 132,451 |
| Zero-coefficient rejects | 0 |
| Opposite signs | 46,111 |
| \(v\nmid Z\) | 84,154 |
| Below last floor | 3 |
| Candidate exponent bit bound | 535 |
| \(Y\nmid Z\) | 1,648 |
| Final equality tests | 0 |
| Maximum actual \(Z\) / power bits | 2,385 / 11,526 |

The exclusive gate counts sum to all entered slots. The 9,610 per-support maximum and 2,468/22,212 coefficient/power bit ceilings are checked. Local power materialization, including the multiplication \(v\cdot v^e\) in the local formula, the auxiliary pair cutoff sequence, and the last-prime construction including \(vY\), explicitly guard exponents at 20,000. For the axis boundary power a guard ensures the bit length of \(N\) is below that cap, and larger symbolic floors are not materialized. Actual maximum exponents in the local/pair auxiliary/last construction were 506/213/2,125.

Place the checker next to the immutable `v2-thirtyfive-fixed-p43-plan.json` or all four ordered fragments with the same stem, then replay the one selector with no arguments:
`timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p43_shard52.js`.

The executed terminal process was 0.534 s / 58,176 KiB peak RSS, under 150 MiB. It used the exact packed plan SHA-256 `f2198dfcbb26f1c7ca862b3e40a780e38c03bd80dc142750c625f71ba89b3ee9`. Frozen source SHA-256 including final newline `9561a03a6f55e1cbbc49512821c807788a51a783e047427bb2c6f8f7c70315ba`. It appends deterministic caps/outcome assertions and a redundant fail-closed boundary bit guard after the observed successful run and passed syntax checking. Result digest `db65b4193046e77f2576e6b150df2dc09df8af93fc58cf37648175b0688cebe8`. The other 51 \(p=43\) selectors are outside this proof.

## Independent executed replay

Regenerate the canonical JSON with the preflight command, then execute the frozen checker. The frozen source, including its appended guards, independently ran to completion in 0.576 seconds with 58,716 KiB maximum resident memory and reproduced the exact deterministic result digest above.
