# A245212 at \(v_2=35\): fixed \(p=79\) pilot

No solution of \(H(n)+\sigma(n)=2n\tau(n)\) occurs in the fixed negative-mixed support class with \(n=2^{35}79^bq^cr^d,\ 79<q<r\) odd primes, and \(b,c,d\ge1\). This pilot exhausts exactly that 142-support selector of the [nominal-prime support partition](nominal-prime-upper-support.md). It does not cover \(p=71,73\) or any lower selector. The already established [126 fixed high-band supports](v2-thirtyfive-fixed-high-remainder.md) are separate.

The [intermediate preflight proof](v2-thirtyfive-fixed-intermediate-preflight.md) establishes the strict ordered vertices and exact support list and carries over the [fixed-support exponent and ray bounds](v2-thirtyfive-fixed-high-preflight.md). The replay computes the exact first-axis floors, applies the three-exponent cap, and partitions by the first remaining coordinate below its cap. Within each first-coordinate slice it raises the earlier-axis floors and applies the H-only rejection and the analytic or weighted harmonic pair cap. It again partitions by the first remaining coordinate below cap. A later second-window branch uses the resulting raised floor for the not-yet-fixed last coordinate. The selected plan is checked in full before any ray work.

For exact coefficients \(H',S',D'\) after the second coordinate, set \(Z=(v-1)S'-H'\) and \(T'=A D'(v-1)-vH'\), with \(A=36\). The last exponent \(B-1\ge1\) would satisfy
\[
 (vY-1)Z=(v-1)B YT',\qquad Y=v^{B-1}.
\]
The preflight excludes an identically zero ray. For nonzero same-sign coefficients, the necessary conditions \(v\mid Z\), the exact sole candidate \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) with the prescribed last floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\) are applied in this order. If they all pass, the checker compares the ray identity to the original equality and fails if there is a witness or a disagreement. No ray reached that step.

| Quantity | Exact |
|---|---:|
| Fixed supports | 142 |
| Analytic-only supports | 8 |
| First-exponent slots / H-only cuts | 5,085 / 65 |
| Nonempty second windows | 9,403 |
| Entered ray slots | 243,024 |
| One-zero coefficients | 0 |
| Opposite signs | 121,563 |
| Rejected by \(v\nmid Z\) | 120,239 |
| Below the last floor | 14 |
| Failed last-exponent bit bound | 121 |
| Rejected by \(Y\nmid Z\) | 1,087 |
| Terminal equality tests | 0 |
| Actual maximal bit lengths of \(Z\) and \(Y\) | 1,351 and 6,150 |

The rejection counts are exclusive and sum to all 243,024 ray slots. The eight analytically empty supports, with no slots and no ray tests, are
\[
 (79,89,239), (79,89,241), (79,97,197), (79,101,181), (79,103,173), (79,107,163), (79,113,151), (79,127,131).
\]

Replay the one allowed selector with no arguments:
`timeout -k 1 45 node --max-old-space-size=96 verify_v2_thirtyfive_fixed_p79_pilot.js`

The checker hard-asserts the exact preflight row and coverage counts, per-support workload, per-selector cap of 243,024 rays, per-window and overall 1,452-bit bound for \(Z\), prospective and actual power bit bounds at 13,068, and measured Node RSS at 150 MiB. Actual measured run was 0.632 seconds / 67,188 KiB peak RSS. The optional `BOUNDS_ONLY=1` setting stops before all ray loops. Canonical SHA-256 including final newline: `3122f433e214463fecc63e72622cbea4d491ac664a48c2cf7aae015511c5f584`. The final source adds only exact assertions of the deterministic plan and result output already obtained and is syntax-checked.
