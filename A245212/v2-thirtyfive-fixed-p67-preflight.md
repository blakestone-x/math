# A245212 at \(v_2=35\): fixed-support vertex lemma and \(p=67\) preflight

The four strict small-box vertex inequalities needed for the [fixed-support analytic exponent method](v2-thirtyfive-fixed-high-preflight.md) now hold on **every fixed negative-mixed support** in the \(v_2=35\) nominal partition. This assertion is about those supports, not unrestricted ordered tuples below 71. Only \(p=67\) was probed for exponent workload, with exactly 796 fixed supports; seventeen have no first slots by analytic inequalities, and the rest have not been terminally tested.

## Conditional ordered-minimum comparison

Write \(A=36,\ t=2^{36},\ G=35t+1,\ J=t-1\). The [nominal prime support partition](nominal-prime-upper-support.md) requires \(q>p>A\) and
\[
 (p-A)q>A(p-1)
\]
in the fixed negative-mixed class. For a fixed first prime \(p\), let \(q_0\) be the least prime \(>p\) satisfying this condition, and \(r_0\) the next prime. Every negative-mixed ordered support has \(q\ge q_0\) and \(r\ge r_0\). These comparisons remain true if \((p,q_0,r_0)\) itself is in a different computational subclass such as negative-near; the minimum is only used to bound vertices from above.

The exponent-one and infinite local endpoints \((h_v,s_v)\) are \(((2v+1)/(2v),(v+1)/(2v))\) and \((v/(v-1),0)\). Each nonzero factor strictly decreases with its prime, and the coefficients \(G/t,J/t\) in \(F=(G/t)\prod h_v+(J/t)\prod s_v\) are positive. Hence the all-one and three one-infinite/two-one vertices at a given support are bounded above by the corresponding vertices at its conditional minimum. The sixteen first-prime classes in the nominal fixed partition have \(p\ge37\). For \(p\ge71\), use the [consecutive ordered-prime bound starting at \(71,73,79\)](v2-thirtyfive-fixed-intermediate-preflight.md). The eight remaining classes give these exact positive numerators of \(36-F\):

| Conditional minimum | All one | First infinite | Second infinite | Third infinite |
|---|---:|---:|---:|---:|
| `(37,1297,1301)` | 12,738,664,023,564,856,797 | 1,338,174,120,553,083 | 8,334,340,263,328,112,343 | 8,335,083,258,310,581,675 |
| `(41,293,307)` | 660,991,962,134,926,233 | 5,194,161,634,289,355 | 398,002,662,116,411,751 | 400,887,918,066,648,285 |
| `(43,223,227)` | 366,685,134,983,023,329 | 4,218,207,631,740,333 | 211,568,233,566,260,673 | 212,433,274,339,413,093 |
| `(47,151,157)` | 164,277,963,578,620,917 | 1,933,972,229,295,333 | 84,715,652,928,703,725 | 86,135,259,879,115,443 |
| `(53,113,127)` | 102,142,637,350,159,329 | 5,745,841,605,259,263 | 44,351,069,245,994,043 | 48,090,645,731,012,193 |
| `(59,97,101)` | 68,674,053,157,766,649 | 5,601,943,021,706,469 | 25,027,702,144,384,707 | 26,218,198,359,358,695 |
| `(61,89,97)` | 58,526,935,223,293,269 | 4,600,425,367,962,315 | 18,344,595,593,063,799 | 20,806,951,883,467,167 |
| `(67,79,83)` | 41,505,670,592,218,737 | 3,500,776,301,582,997 | 8,536,814,434,702,017 | 9,890,038,370,586,789 |

The denominator for a column is \(t\) times the product of local denominators, taking \(2v\) in the one case and \(v-1\) in the infinite case. The checker uses a deterministic small-prime sieve to certify each \(q_0,r_0\) and asserts all signed numerators above. It does not enumerate exponent domains or support lists for the seven smaller classes.

## Uniform reciprocal bound even when \(p=37\)

The constants in the analytic proof remain valid: \(G/t<351/10\), \((351/10)(37/36)^3<40\), and \((37/36)^3<2\), so 40 and 2 are strict upper bounds for the H-product and sigma-product coefficients after pulling out the relevant \(L_v=v/(v-1)\). They remain valid after one exact local factor is frozen, since \(h_v\le L_v\) and \(s_v<1\).

In a product with \(k=2\) or \(3\) remaining exponents, write \(B_i=e_i+1\) and let \(n=\min B_i\), so \(B_i\ge2\). Let \(p_{\min}\) be the smallest of the remaining primes; \(\eta_i=v_i^{-B_i}\le p_{\min}^{-n}\). Compare against the frozen \(\eta_i=0\) product by changing one coordinate at a time. For the H product, each change is at most \(40 p_{\min}^{-n}/((v_i-1)B_i)\), bounded by \(40p_{\min}^{-n}/(36n)\). For the sigma product, each change is at most \(2p_{\min}^{-n}/\prod_i B_i\le 2p_{\min}^{-n}/(2^{k-1}n)\). Thus the total coefficient of \(p_{\min}^{-n}/n\) is bounded by \(29/6\) for the triple and \(38/9\) for a pair, both strictly below the required 8. The partial H-only limits contain no sigma term and are covered by the same bound. This validates the same exponent cutoffs without increasing any analytic constant used in the prior proof. It does not by itself exclude all supports.

## Only \(p=67\): exact bounds-only workload

The checker applies the nominal fixed-support \(R<5000\) rule just to \(p=67\), then the exact first-axis floors, analytic/harmonic first and second caps, and H-only cuts from the prior proof. The axis-floor computation uses the same positive-odd-remainder optimization as the intermediate preflight. As in the prior disjoint partition, a coordinate chosen later as sole below-cap candidate raises each earlier coordinate's floor to its cap. Work is estimated by summing the windows without entering the ray loops.

| Fixed supports | Analytic-only supports | First slots | H-only cuts | Nonempty second windows | Ray-slot ceiling |
|---:|---:|---:|---:|---:|---:|
| 796 | 17 | 34,061 | 337 | 54,334 | 1,781,320 |

Maximum exclusive first and second caps are 72 and 220. The largest base is 2,531; the maximum per-support ray-slot ceiling is 7,497, and the maximum terminal \(Z\) magnitude bound is 2,164 bits. The last prime-power construction would be bounded by \(2{,}164\cdot12=25{,}968\) bits after the necessary \(B-1<\operatorname{bitlength}|Z|\). These figures are ceilings, not completed ray counts. Exponent floor arithmetic uses only exact integers; the largest floor reported is 12,573. The maximum first-prefix local H bit length in the non-cut slices is 604.

Replay: `timeout -k 1 20 node --max-old-space-size=96 verify_v2_thirtyfive_fixed_p67_preflight.js`, no argument. Measured exact asserted replay 1.170 s / 71,868 KiB peak Node RSS. SHA-256 with final newline: `0e62fd685d1362e8e336e14d84ba17e3c1ce890ebfa4cba65373748cc6a6959f`. If separately authorized, a \(p=67\)-only run can use the exact ceilings above, one worker with 45 seconds, 96 MiB heap and 150 MiB RSS, or be split further if memory approaches the hard cap. No actual equality or terminal ray testing of any lower first-prime class was performed here.
