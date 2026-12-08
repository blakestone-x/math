# A245212 at \(v_2=35\): exact fixed \(p=47\), shard 23 only

There is no solution to \(H(n)+\sigma(n)=2n\tau(n)\) on the **12 fixed supports in \(p=47\) shard 23**, with positive exponents on all three odd primes. The exact entries are rows \([1937,1949)\) of the [arithmetically certified fixed \(p=47\) catalog](v2-thirtyfive-fixed-p47-preflight.md), inclusive \((q,r)\) endpoints \((281,283)\) and \((293,307)\). This proof does not replay any of the other 22 selectors or any smaller first prime.

The checker verifies the immutable packed support catalog and recomputes each first- and second-axis budget in its selected interval before entering any terminal loop. The [conditional ordered-vertex proof](v2-thirtyfive-fixed-p67-preflight.md) extends the [analytic axis and terminal-ray bounds](v2-thirtyfive-fixed-high-preflight.md) to this class. The first-below-cap partitions raise earlier floors in later branches. The supports \((47,283,317)\) and \((47,293,307)\) have no first windows and are excluded analytically, without rays.

For each other terminal ray the last exponent \(B-1\) must satisfy \((vY-1)Z=(v-1)BYT'\), with \(Y=v^{B-1}\), \(Z=(v-1)S'-H'\), \(T'=36D'(v-1)-vH'\), \(B\ge2\). Both coefficients cannot vanish together. For nonzero like-signed coefficients, apply \(v\mid Z\), the unique \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) meeting the last floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). The checker compares the original equality and the ray identity only if every filter passes. No tested ray reached that step.

| Quantity | Exactly observed |
|---|---:|
| Supports / analytic only | 12 / 2 |
| First slots / H-only cuts | 584 / 1 |
| Nonempty windows | 827 |
| Entered rays | 54,533 |
| Zero-coefficient rejects | 0 |
| Opposite signs | 25,752 |
| \(v\nmid Z\) | 28,095 |
| Below last floor | 4 |
| Exponent bit bound | 205 |
| \(Y\nmid Z\) | 477 |
| Terminal equality tests | 0 |
| Maximum actual \(Z\) / power bits | 2,050 / 9,466 |

The exclusive rejects account for all 54,533 rays. The checker enforces each support bound and the declared maxima 8,051 rays per support and 2,223/20,007 coefficient/power bits. It asserts the deterministic result digest `44349881bf35ed79a67c66645740eff34d0c1e411d70e792e7c2c5467bd93a58` and all exact counts.

Replay the one selector with no arguments, adjacent to the frozen `v2-thirtyfive-fixed-p47-plan.json` or its unchanged two ordered fragments with suffixes `.part1` and `.part2`:
`timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p47_shard23.js`.
The run measured 0.321 s and 55,644 KiB peak RSS, within the 150 MiB hard guard. Final source added only a literal observed outcome assertion after that successful run and passed syntax check. SHA-256 including the final newline: `7f53d1de601cc74ba3258ad6ed8cb3df4b4c80c6567a171d55aa54f2d48b7f68`.
