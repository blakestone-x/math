# Dyadic exponent thirty-five: exact support and two critical pairs

**Scope.** At \(v_2(n)=35\) and exactly three distinct odd prime bases, this note excludes **every prescribed \(p\le31\) row**, and the two whole pairs \((p,q)=(37,1291),(37,1297)\), including all positive \(b,c,d\) in each pair. It gives an exact bounded upper support partition but **does not claim the remaining upper supports are excluded**.

The [ordered normalization](three-odd-prime.md) for \(H(n)+\sigma(n)=2U(n)\) has
\[
 A=36,\quad t=68719476736,\quad G=2405181685761,\quad J=68719476735,\quad U(2^{35})=1236950581248.
\]
The original factor is \(2^{35}=34359738368\), not \(t\). The first excluded ordered triple \((107,109,113)\) gives \(352203849124050151/9790051533717504<36\); hence \(p\le103\). Neither \(a\) nor \(A\) is prime.

## Symbolic support

The [standalone partition checker](verify_v2_thirtyfive_supports.js) takes no arguments. It asserts the first admissible and excluded prime ranges, all supported second bases, and the exact upper classification with the [nominal prime-support theorem](nominal-prime-upper-support.md). Its limits are small-prime sieve 7,000, second-base cap \(2A^2\), positive doubling cap 32,768, and a bounded greatest-prime check of at most 64 odd predecessor trials for each negative-near cap below 2,000,000. The partition has no checks of unknown exponent equalities.

The mixed limit has exact positive sign when \((p-A)q\le A(p-1)\). The supported second-base condition is the integer quadratic of the [upper-strip theorem](upper-symbolic-floors.md), and true prime last bases in the negative branch satisfy the strict nominal cap from the new theorem. The cutoff \(R_0<5000\) gives 31,000 explicitly bounded fixed prime triples. There are 245 ordinary positive mixed supports and 81 positive near pairs beyond doubling cutoff 64. There are 66 negative near pairs with \(R_0\ge5000\). The maximum doubling cutoff is 16,384 at \((37,1291)\); the largest negative prime cap is 1,679,609 at \((37,1297)\).

## Completed prescribed rows

The necessary \(\alpha h_p(b)<A\) eliminates \(p=3,5,7,11,13,17\), and at \(p=19,23,29,31\) it gives \(b\le1,1,4,6\) respectively. The [first-prefix parity floor](v2-twentyfour-parity.md) and the [finite known-\(q\) unit window](v2-twentyfive-window.md) at product caps at most 64 retain 19,252 supports from 45,370 inputs. The \(q\) cutoff is the largest eligible odd integer at the ordered vertex comparison, one smaller than the integer cutoff when even.

| \(p\) | \(b\) | \(F_2\) | Odd \(q\) cap | Prime inputs | Retained |
|---:|---:|---:|---:|---:|---:|
| 19 | 1 | 9 | 3,515 | 482 | 162 |
| 23 | 1 | 21 | 333 | 58 | 55 |
| 29 | 1 | 14 | 197 | 35 | 34 |
| 29 | 2 | 6 | 579 | 96 | 90 |
| 29 | 3 | 14 | 1,303 | 203 | 192 |
| 29 | 4 | 24 | 241,927 | 21,374 | 2,876 |
| 31 | 1 | 93 | 165 | 27 | 27 |
| 31 | 2 | 6 | 403 | 68 | 67 |
| 31 | 3 | 93 | 543 | 89 | 89 |
| 31 | 4 | 6 | 1,797 | 267 | 201 |
| 31 | 5 | 93 | 2,219 | 319 | 319 |
| 31 | 6 | 28 | 254,013 | 22,352 | 15,140 |

Run [the prescribed checker](verify_v2_thirtyfive_prescribed.js) with the five selectors below. `p29 1` covers \(b=1\)–3 and `p29 2` covers \(b=4\); `p31 1` covers \(b=1\)–5 and `p31 2` covers \(b=6\). The ordinary mixed, positive remainder, surrogate ceiling and periodic masks are the same as in [the previous batch](v2-thirtyfour-three-odd-prime.md).

| Selector | Retained supports | Ordinary mixed pairs | Late patterns | Bounded ceilings | Terminal tests |
|---|---:|---:|---:|---:|---:|
| `lower` | 217 | 5,919 | 19,300 | 466 | 0 |
| `p29 1` | 316 | 13,276 | 3,133 | 1,484 | 0 |
| `p29 2` | 2,876 | 67,906 | 624,577 | 1,206 | 0 |
| `p31 1` | 703 | 23,721 | 77,957 | 2,375 | 5 |
| `p31 2` | 15,140 | 91,866 | 3,061,261 | 6,606 | 1 |
| **Total** | **19,252** | **202,688** | **3,786,228** | **12,137** | **6** |

## Completed critical pairs

Run [the critical-pair checker](verify_v2_thirtyfive_critical_pairs.js) with `positive1291` and `negative1297`. The positive pair \((37,1291)\) uses the [monotone mixed endpoints](v2-twentyone-three-odd-prime.md) and [signed doubly frozen tails](v2-eighteen-near.md), with the exact doubling test implemented directly by cross multiplication, avoiding large intermediate rational gcds. The exact \(E_0=16384\), uniform exponent bounds \((B_+,C_+,D_+)=(3021391,2473215,3053907)\), and retained thresholds exclude the quadrant \(b\ge75,c\ge58\). The 131 thin prefixes outside it were replayed. There are 418,857 bounded affine ceiling divisions and 29 failed terminal equality tests.

For \((37,1297)\), the integer last-base cap before primality is 1,679,617. The [prime-only cap](nominal-prime-upper-support.md) excludes that composite overshoot and the nominal even endpoint. The next three odd integers are composite, leaving the certified prime cap \(R=1,679,609\). The [new small-axis negative-tail bound](negative-axis-gap.md) uses the weighted loss bounds and 688 sign steps with 82 adjacent candidate gaps rather than a large exact denominator estimate. It shrinks \(b_*,c_*\) from \((127,63)\) to \((105,52)\), leaving 155 thin prefixes. The complete remaining inverse replay executes 518,522 ceiling divisions and 23 terminal equality tests; every one fails.

## Explicit remaining scope

This packet leaves 31,000 fixed upper prime triples, 245 ordinary positive mixed pairs, 80 other positive near pairs, and 65 other negative near pairs **unresolved**. The support partition lists candidates only, not a result for their exponents. Across the seven completed exact modes above, a total of 58 terminal equalities were tested and rejected.

The companion [negative-near and positive-cut packet](v2-thirtyfive-negative-near.md) extends the two critical pairs studied in this note; its final remaining scope supersedes this note’s local summary.
