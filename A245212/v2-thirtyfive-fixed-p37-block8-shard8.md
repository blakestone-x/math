# A245212 at \(v_2=35\): exact fixed \(p=37\) block 8, shard 8

No solution to \(H(n)+\sigma(n)=2n\tau(n)\) has \(n=2^{35}37^b1789^c3301^d\) with all three odd-prime exponents positive. This is the sole support at absolute row \([2047,2048)\), block 8 local shard 8 in the [fixed \(p=37\) preflight](v2-thirtyfive-fixed-p37-preflight.md). This pilot excludes that support only. The other 15,902 fixed \(p=37\) supports are not covered by this terminal replay.

The checker hashes immutable block 8, confirms every index in its symbolic support order, and recomputes only this shard's arithmetic exponent and ray-window budgets. The [conditional ordered-vertex proof](v2-thirtyfive-fixed-p67-preflight.md), [analytic axis and ray bounds](v2-thirtyfive-fixed-high-preflight.md), and \(p=37\) preflight justify choosing the first coordinate below cap in both stages and raising the earlier floors in subsequent branches. The only support has nonempty first windows and was not discarded by analytic-only retirement.

For a terminal last base \(v\), the equation requires \((vY-1)Z=(v-1)B YT'\), where \(B\ge2\), \(Y=v^{B-1}\), \(Z=(v-1)S'-H'\), and \(T'=36D'(v-1)-vH'\). The proof excludes both coefficients vanishing simultaneously. With nonzero like signs, apply \(v\mid Z\), the unique candidate \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) meeting its raised floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). A candidate reaching a final comparison would be checked by forming both integer defects; the cleared ray defect must equal \((v-1)^2\) times the original equality defect. The code aborts on a witness or disagreement and otherwise receipts both defect digests and the coordinate tuple. No pilot ray reached this last comparison.

| Quantity | Exact |
|---|---:|
| Fixed supports / analytic only | 1 / 0 |
| First slots / H-only cuts | 127 / 0 |
| Second windows | 156 |
| Entered ray slots | 10,353 |
| Zero-coefficient rejects | 0 |
| Opposite signs | 2,752 |
| \(v\nmid Z\) | 7,310 |
| Below last floor | 0 |
| Candidate exponent bit bound | 54 |
| \(Y\nmid Z\) | 237 |
| Final equality tests | 0 |
| Maximum actual \(Z\) / last-power bits | 2,791 / 4,184 |

The exclusive gate counts exhaust the ray slots. Hard caps are 3,113 and 37,356 bits for the coefficient and last-prime power; the actual ordinary-local, auxiliary pair-proof, and last-prime materialized exponents (including multiplication by \(v\)) peaked at 433, 331 and 804, all guarded at 20,000.

To replay, use the immutable block 8 catalog, with its canonical newline and SHA-256 `67044df7096cd068ab2ab9d4cac5d51816e6643934d9fc0b95cb89937a9d9218`:
```sh
timeout -k 1 20 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p37_preflight.js block 8 > v2-thirtyfive-fixed-p37-block8.json
timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p37_block8_shard8.js
```
The exact terminal process took 0.161 seconds and 66,232 KiB peak RSS, with hard 150 MiB RSS, 64 MiB old heap and 45-second timeout. The exact shard plan digest was `4c92a562125b49e446c509067e926cd816b0e683e92256d0126049eff81c1680`. Result SHA-256 `50779aff0c6a4169f00cf1aae4f5b29031ac093ffb96a2e795c894f78b805f15`. Canonical source SHA-256 including final newline `7a695072c58888607b3e295ffd4dd2b57c4cd187a0778306eadd6b67e15c4bf2`. The final source only adds assertions of the observed exact counts, peaks, result digest and empty receipt list; it passed syntax checking.

## Independent terminal pilot replay

The frozen final source independently reproduced the exact result digest in 0.170 seconds at 66,200 KiB peak RSS. No other terminal p=37 selector was part of this pilot.
