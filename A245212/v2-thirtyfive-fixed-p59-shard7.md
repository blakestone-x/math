# A245212 at \(v_2=35\): exact fixed \(p=59\), shard 7 only

There is no solution of \(H(n)+\sigma(n)=2n\tau(n)\) on the **14 fixed supports in \(p=59\) shard 7**, with positive exponents on the three odd primes. These are the \([788,802)\) rows in the [arithmetically certified fixed-support catalog](v2-thirtyfive-fixed-p59-preflight.md), with inclusive \((q,r)\) endpoints \((163,181)\) and \((179,181)\). This certificate does not replay the six other shards or any smaller first prime.

The checker reconstructs the symbolic fixed-support list, verifies the immutable packed plan digest, and computes exact first- and second-window budgets only for the chosen interval. The [conditional ordered-vertex lemma](v2-thirtyfive-fixed-p67-preflight.md) and [analytic exponent and terminal bounds](v2-thirtyfive-fixed-high-preflight.md) justify the disjoint first-below-cap partition, raising earlier floors in later branches. The two supports with no first slots, \((59,167,197)\) and \((59,179,181)\), are excluded by the analytic cut alone.

For a remaining last base \(v\), a solution must satisfy \((vY-1)Z=(v-1)BYT'\), \(Y=v^{B-1}\), \(Z=(v-1)S'-H'\), \(T'=36D'(v-1)-vH'\), with \(B\ge2\). Both coefficients cannot vanish together. For nonzero like-signed coefficients, apply \(v\mid Z\), the only candidate \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\), the correct raised floor, the strict bound \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). A surviving ray would be checked against both the original equality and the exact ray identity. No ray survived this far.

| Quantity | Exact |
|---|---:|
| Supports / analytic only | 14 / 2 |
| First slots / H-only cuts | 701 / 2 |
| Nonempty windows | 1,300 |
| Entered rays | 60,685 |
| Zero-coefficient rejects | 0 |
| Opposite signs | 32,951 |
| \(v\nmid Z\) | 27,377 |
| Below last floor | 1 |
| Exponent bit bound | 46 |
| \(Y\nmid Z\) | 310 |
| Final equality tests | 0 |
| Largest actual \(Z\)/power bits | 1,557 / 7,477 |

The exclusive rejection categories sum to all rays. The checker hard-asserts the exact per-support and shard counts, including 7,554 maximum slots in any support, and the agreed 1,663-bit \(Z\) and 13,304-bit last-power limits. Place it adjacent to the unchanged `v2-thirtyfive-fixed-p59-plan.json` and replay with no arguments:
`timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p59_shard7.js`.

Actual runtime was 0.225 seconds / 55,880 KiB peak RSS, below 150 MiB. The final source adds assertions from the observed exact results and fixes an inherited textual \(p\) label; no arithmetic changed. It passed Node syntax checking. SHA-256 including final newline: `eacb70a07f74336f0590933c7bad3cb77fefd963139ff92975b83ba5696eef45`. Result digest `28f9df699ac66bcfcc2e82ba54d5548ac1722d5b39f77ddbdf7c5e4e3c8c8b8b`. The other 788 \(p=59\) fixed supports remain outside this pilot.
