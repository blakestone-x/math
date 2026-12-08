# A245212 at \(v_2=35\): exact fixed \(p=53\), shard 13 only

There is no solution to \(H(n)+\sigma(n)=2n\tau(n)\) on the **15 fixed supports in \(p=53\) shard 13**, with three positive odd-prime exponents. The exact rows are \([1159,1174)\) of the [arithmetically certified fixed-support catalog](v2-thirtyfive-fixed-p53-preflight.md), inclusive \((q,r)\) endpoints \((197,227)\) and \((211,229)\). This proof makes no claim for the other twelve shards or any smaller first-prime selector.

The checker verifies the packed support catalog and recomputes every first- and second-window budget only for that selected shard, before entering its terminal loops. The [conditional ordered-vertex argument](v2-thirtyfive-fixed-p67-preflight.md) and [analytic axis and tail results](v2-thirtyfive-fixed-high-preflight.md) justify the partitions by the first axis below its cutoff, with earlier floors raised in later branches. Three supports have no first windows by the analytic top cut: \((53,199,241),(53,211,227),(53,211,229)\). They use no ray slots.

For each remaining terminal ray the last exponent \(B-1\) must satisfy \((vY-1)Z=(v-1)BYT'\), \(Y=v^{B-1}\), \(Z=(v-1)S'-H'\), \(T'=36D'(v-1)-vH'\), \(B\ge2\). The preflight proof excludes \(Z=T'=0\). With nonzero like-signed coefficients, test \(v\mid Z\), the sole candidate \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) against the raised floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). A passing ray would be checked against both the original equality and the exact ray identity. No ray reached that step.

| Quantity | Exact |
|---|---:|
| Supports / analytic only | 15 / 3 |
| First slots / H-only cuts | 749 / 1 |
| Nonempty second windows | 1,333 |
| Entered ray slots | 68,819 |
| Zero coefficient rejects | 0 |
| Opposite signs | 35,260 |
| \(v\nmid Z\) | 33,088 |
| Below last floor | 1 |
| Exponent bit bound | 73 |
| \(Y\nmid Z\) | 397 |
| Terminal equality tests | 0 |
| Actual peak \(Z\) / power bits | 1,741 / 5,980 |

The exclusive counts sum to every entered slot. The checker enforces each support-specific bound and the declared maxima 8,150 slots per support, 1,813 bits in \(Z\), and 14,504 in the last prime power. It compares the deterministic result digest `ba6ffbcaa29d19a08c8aca5ee25f0af1ee2fcafaa3a5da1a71bb90a2cf9cb0fc` and all aggregate counters.

Place the checker beside the frozen `v2-thirtyfive-fixed-p53-plan.json` (or both unchanged ordered fragments with suffixes `.part1` and `.part2`), then replay with no arguments:
`timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p53_shard13.js`.

The one-process terminal replay took 0.341 s / 54,872 KiB peak RSS, under the 150 MiB hard guard. Only literal observed outcome assertions were added after the run, syntax-checked. Source SHA-256 including the final newline: `d65d0039f1b43f555a64a307e3af45b870e7150be2f9a3444074832fcd0ad556`.
