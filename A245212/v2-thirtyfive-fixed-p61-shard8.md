# A245212 at \(v_2=35\): exact \(p=61\), shard 8 only

No solution to \(H(n)+\sigma(n)=2n\tau(n)\) occurs among \(n=2^{35}61^bq^cr^d\) with positive exponents on the 68 fixed supports in **shard 8** of the [packed \(p=61\) arithmetic catalog](v2-thirtyfive-fixed-p61-preflight.md). Their half-open row interval is \([855,923)\), from \((q,r)=(131,227)\) through \((167,173)\) in the catalog's ascending lexicographic support order. Shards 1–7 have not been replayed here, and no claim is made for their 855 supports from this result.

The checker hashes the immutable catalog, verifies the symbolic support list and disjoint selectors, and recomputes every agreed first- and second-window budget in the selected interval before entering any ray. The preceding [conditional ordered-vertex proof](v2-thirtyfive-fixed-p67-preflight.md) extends the [analytic axis, top, pair and ray bounds](v2-thirtyfive-fixed-high-preflight.md) to this case. First- and second-slot partitions always designate the first axis below its cap, so earlier positions have their floors raised to their caps in later branches.

For each visited ray, if a last exponent \(B-1\) exists, it must satisfy \((vY-1)Z=(v-1)BYT'\), \(Y=v^{B-1}\), \(Z=(v-1)S'-H'\), \(T'=36D'(v-1)-vH'\), \(B\ge2\). The preflight excludes a doubly zero ray. For nonzero like-signed coefficients, the necessary conditions are \(v\mid Z\), the sole candidate \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) satisfying its floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). The checker compares the original equality and the ray identity if every filter passes. No ray got that far.

| Quantity | Exactly observed |
|---|---:|
| Fixed supports / analytic-only supports | 68 / 6 |
| First slots / H-only first cuts | 3,253 / 34 |
| Nonempty second windows | 5,930 |
| Entered ray slots | 200,181 |
| Zero-coefficient rejects | 0 |
| Opposite signs | 102,780 |
| \(v\nmid Z\) | 96,344 |
| Below last floor | 6 |
| Last-exponent bit bound | 124 |
| \(v^{B-1}\nmid Z\) | 927 |
| Final equality tests | 0 |
| Maximum observed \(Z\) / power bits | 1,547 / 6,999 |

The rejection categories are exclusive and sum to all slots. The six analytic-only supports (no ray slots) have \((q,r)\) equal to \((131,251),(137,229),(139,223),(151,197),(151,199),(163,181)\).

Place the checker next to the immutable `v2-thirtyfive-fixed-p61-plan.json`. Run with no arguments:
`timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p61_shard8.js`.
All per-support and per-shard counts are hard guards; the overall \(Z\)/power caps are 1,709/13,672 bits and RSS is sampled against 150 MiB. This one-process replay took 0.726 s / 65,900 KiB peak RSS. The final source adds only assertions of the literal run result and digest to the successful execution, and passes Node syntax checking. SHA-256 with final newline: `042c2b18acd6977d2072fd1191901ebe9655a28294d1e2efd34a62aabc0b9052`.
