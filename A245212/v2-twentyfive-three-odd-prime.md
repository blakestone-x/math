# No solutions at dyadic exponent twenty-five with exactly three odd primes

**Theorem.** No integer \(33554432p^bq^cr^d\) with \(p<q<r\) distinct odd primes and positive \(b,c,d\) belongs to [A245212](https://oeis.org/A245212). This is an exact computer-assisted result for \(v_2(n)=25\), not a result for higher dyadic exponents or more distinct odd prime factors. With the previous exclusions, every member of the exactly-three-distinct-odd-prime class is divisible by \(2^{26}=67108864\).

## Ordered support and the two startup sieves

Use the [usual normalized equation](three-odd-prime.md) with
\[
 A=26,\quad t=67108864,\quad G=1677721601,\quad J=67108863,\quad U(2^{25})=872415232.
\]
The original dyadic factor is \(33554432=2^{25}\), not \(t\). For \(\alpha=G/t\), the necessary \(\alpha L_pL_qL_r>A\) restricts \(p\le71\): the next ordered triple \((73,79,83)\) gives \(803059899256261/30904437178368<26\). No resonance \(p=A=26\) is possible. The individual condition \(\alpha h_p(b)<26\) excludes \(p=3,5,7,11\), limits \(p=13,17\) to \(b=1\), \(p=19\) to \(b\le2\), and \(p=23\) to \(b\le7\). At their respective first excluded exponents the exact ratios are
\[
 11744051207/402653184,\quad18454937611/671088640,\quad
 25165824015/939524096,\quad38587596823/1476395008,\quad
 149317222489/5670699008,\quad756652442051/29091692544,\quad
 23956186740679/920599396352,\quad1229960841294461578693/47298251348357677056.
\]
All exceed 26.

For each of those prescribed first factors, use the [2-adic product floor](v2-twentyfour-parity.md), followed by the [known-\(q\) finite product window and periodic unit-residue sieve](v2-twentyfive-window.md). The parity startup yields 4,846 prescribed \((p,b,q)\) supports. The exact window and local unit tests modulo \(3,5,7,9,11,13,25,27\) remove 2,244 of them, leaving 2,602. These modulus tests are valid for every possible last prime, because \(r>q>13\); they do not require that all local residue witnesses correspond to a common prime. The small checker separately asserts the entire prefix table. In every exact mixed replay, the parity-derived \(CD\) floor is also intersected with the exponent bounds before the affine, positive, or late loop.

## Remaining mixed-limit splits

For \(p\ge29\), \(\alpha L_p<A\), so \(\alpha L_pL_q^2>A\) bounds \(q\). With negative mixed limit \(\alpha L_pL_q<A\), the initial ordered sign bounds \(r\) as well. With positive mixed limit, double \(E_0\) until \(\alpha h_p(E_0)h_q(E_0)>A\) and retain one lower exponent below \(E_0\). Exact equality at the mixed limit cannot occur: the cleared numerator \(Gpq\) is odd whereas \(At(p-1)(q-1)\) is even.

The eleven positive pairs with \(E_0>64\) have the following stronger bounds. Apply the [binary mixed endpoint method](v2-twentyone-three-odd-prime.md) with the exact prefix values. In the positive interval the first mixed-positive exponent gives the largest free exponent bound; in the negative interval the last mixed-negative exponent gives the largest last-prime ceiling. The verified slope condition holds throughout each negative interval by the increasing \(H/\sigma\) ratio. A last prime dividing the prefix \(2U_0\) must divide the retained exponent factor (all factors of 26 are below the last prime); the prefix \(H/\sigma\) exceeds that factor, so the uniform bound still applies. Insert the uniform exponent bounds into the [signed doubly frozen estimate](v2-eighteen-near.md). The exact thresholds and retained signs exclude \(b\ge b_0,c\ge c_0\). The complement has 1,105 positive-limit thin prefixes.

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+,C_+,D_+\) | Bit lengths of \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 29,211 | 50,43 | 128 | 128; 905; 993 | 237,228 |
| 29,223 | 55,46 | 128 | 132; 9,028; 9,115 | 257,245 |
| 29,227 | 55,46 | 256 | 256; 2,069; 2,235 | 246,237 |
| 29,229 | 55,46 | 256 | 256; 6,788; 6,954 | 256,246 |
| 29,233 | 55,46 | 256 | 446; 5,436; 5,602 | 256,247 |
| 29,239 | 65,52 | 1,024 | 46,268; 87,854; 88,492 | 294,287 |
| 29,241 | 65,52 | 2,048 | 456,805; 183,635; 460,153 | 311,306 |
| 31,149 | 60,49 | 256 | 256; 102,033; 102,217 | 276,263 |
| 31,151 | 55,46 | 256 | 464; 5,065; 5,248 | 252,244 |
| 37,83 | 50,43 | 256 | 1,238; 13,675; 13,893 | 260,254 |
| 41,67 | 50,43 | 128 | 151; 778; 900 | 228,224 |

For the four indicated negative pairs, apply the [endpoint-spaced negative theorem](v2-twenty-negative.md) using \(A=26,G,J,t\) above. The exact vertex separation at the largest integer \(r\), the frozen mixed-denominator bound, and the smaller retained-power cap \(D_T\) yield the following excluded quadrants. The 630 remaining thin prefixes use the global \(R\) in the [uniform two-exponent bound](uniform-last-two.md), then recover last primes from ceilings without scanning through \(R\).

| \(p,q\) | Integral ceiling \(R\) | Excluded quadrant \(b\ge b_*,c\ge c_*\) | \(U_0\) | Bit length of \(U\) | \(D_T\) |
|---|---:|---:|---:|---:|---:|
| 29,251 | 7,280 | 99,60 | 5,226,748,062 | 121 | 39 |
| 29,257 | 4,334 | 97,59 | 388,157,318 | 119 | 38 |
| 31,157 | 24,336 | 99,67 | 5,226,748,062 | 125 | 44 |
| 31,163 | 3,610 | 94,63 | 138,312,330 | 117 | 41 |

## Exact replay

Run [the complete checker](verify_v2_twentyfive_three_odd_primes.js) under Node.js 18+ with `lower`, `upper`, `near`, or `negative`. [The separate startup checker](verify_v2_twentyfive_window.js) has no arguments. The combined source uses the [ordinary mixed and fixed-support procedures](v2-five-three-odd-prime.md), [positive tail cut](v2-eighteen-other.md), and [constant-ceiling inverse](v2-sixteen-p17.md) with [surrogate weights](surrogate-ceiling.md). All four complete scopes assert their literal counts.

| Scope | Coverage | Ordinary mixed pairs | Ordinary late pairs | Bounded ceiling runs | Terminal equality tests |
|---|---:|---:|---:|---:|---:|
| Lower regular | 2,602 prescribed prefixes after both sieves | 82,162 | 275,175 | 118,037 | 37 |
| Upper regular | 7,857 fully fixed supports plus ordinary positive pairs | 3,602,066 | 0 | 839,046 | 2,289 |
| Positive thin | 1,105 prefixes | 4,919,447 | 0 | 3,504,510 | 646 |
| Negative thin | 630 prefixes | 0 | 0 | 4,936,206 | 538 |
| **Total** | Entire ordered support | **8,603,675** | **275,175** | **9,397,799** | **3,510** |

The bounded intervals contain 13,388,490 admissible \(D\)-values. The terminal tests comprise 1,789 fully fixed, 472 ordinary mixed and 1,249 bounded inverse checks. None gives an equality.
