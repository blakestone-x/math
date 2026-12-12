# Exact mixed-support recovery at dyadic exponent twelve, smallest prime 13

The [adaptive resonant proof](v2-twelve-p13-adaptive.md) reduces \(4096\cdot13^b q^c r^d\) with distinct odd primes \(13<q<r\) to 39,755 \((b,q)\) supports, all with \(b\le157\). The [exact mixed-support checker](verify_v2_twelve_p13.js) repeats the adaptive cut, then carries out the ordinary positive-gap and late-ray cases of the [mixed procedure](v2-five-three-odd-prime.md). Its bounded negative-gap branch uses the affine screen proved below. The exceptional \(r\mid2U(4096\cdot13^b)\) supports are still checked as fixed supports, separately from the logarithmic bound.

## Affine last-prime screen in the bounded negative-gap case

As in the previous mixed proofs, when the mixed limit is below target and \(r\le R\), use the [uniform last-two-prime bound](uniform-last-two.md). It excludes \(\min(c,d)\ge k\), and mutual divisibility gives finite individual \(c_{\max},d_{\max}\) before the last prime \(r\) is known.

For each admissible \(c\), compute the exact cofactor data
\[
 H=H(4096\cdot13^b q^c),\quad
 S=\sigma(4096\cdot13^b q^c),\quad
 U=U(4096\cdot13^b q^c).
\]
The identity at \(r\) implies \(E=2U-H>0\). Put \(D=d+1,\ g=DE-S>0,\ N=(D-1)H+S\). By the [exact last-base ceiling](v2-eleven-high.md), \(r=\lceil N/g\rceil\). Thus \(q<r\le R\) is equivalent, for \(g>0\), to the two integer inequalities
\[
 \begin{aligned}
 (H-qE)D+(q+1)S-H&\ge1,\\
 (RE-H)D+H-(R+1)S&\ge0.
 \end{aligned}
\]
This follows from \(r>q\iff N>qg\) and \(r\le R\iff N\le Rg\); strictness at the lower endpoint matters. Each inequality either gives an exact lower bound or upper bound on \(D\) by integer ceiling or floor, or is constant in \(D\). Intersect with \(D\ge\max(2,1+\lfloor S/E\rfloor)\) and \(D\le d_{\max}+1\); if \(c\ge k\) also require \(D\le k\). The remaining integer interval contains every possible last exponent.

For each remaining \(D\), recover \(r\) by the displayed ceiling. Reject even \(r\) and reject \(r\nmid H+S\), as reduction modulo the prime \(r\) in the original divisorial identity gives that divisibility. Then test the exact integer equality using the local factor at recovered \(r\). A composite integer retained by these tests is harmless: exact equality is checked, and none occurs. All interval steps are reductions using necessary conditions; they do not assume that an arbitrary surviving ceiling is prime. The source uses an exact signed floor routine, so negative affine offsets do not introduce rounding errors.

## Replay scopes

The available argument pairs are `1 40`, `41 80`, `81 120`, `121 157`, and the redundant check `158 169` of the last residual row of the adaptive row stage. The separate [adaptive checker](verify_v2_twelve_p13_adaptive.js) supplies the first-exponent cutoff through 614 and asserts no support with exponent above 157. Node.js 18 or higher suffices, with optional `--progress`. The workload guards raise errors rather than silently excluding candidates.
