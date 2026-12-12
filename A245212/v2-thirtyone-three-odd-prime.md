# No solutions at dyadic exponent thirty-one with exactly three odd primes

**Theorem.** No integer \(2147483648p^bq^cr^d\) with distinct odd primes \(p<q<r\) and positive \(b,c,d\) belongs to [A245212](https://oeis.org/A245212). This is an exact computer-assisted exclusion, limited to \(v_2(n)=31\) and exactly three distinct odd prime factors.

Use \(H(n)=\sum_{e\mid n}e\tau(e),\ S(n)=\sigma(n),\ U(n)=n\tau(n)\) and the identity \(H+S=2U\). The [ordered normalization](three-odd-prime.md) has
\[
 A=32,\quad t=4294967296,\quad G=133143986177,\quad J=4294967295,\quad U(2^{31})=68719476736,\qquad \alpha=G/t .
\]
The dyadic factor of the original integer is \(2^{31}\), not \(t\). The necessary \(\alpha L_pL_qL_r>A\) bounds \(p\le83\): the first excluded triple \((89,97,101)\) gives exactly \(116092635299270141/3628388371660800<32\). The resonance \(p=A\) is absent. The [separate two-integer fringe proof](v2-thirtyone-top.md) excludes the top row \(p=b=31\).

## Prescribed first-prime rows below the top row

The condition \(\alpha h_p(b)<A\) eliminates \(p=3,5,7,11,13\) and bounds \(b\le1,1,2,9,31\) at \(p=17,19,23,29,31\) respectively. For \(p=31\) this also follows from the [general top-prime lemma](top-prime-spacing.md). The [pair parity floor](v2-twentyfour-parity.md) and [finite known-\(q\) window](v2-twentyfive-window.md) apply with moduli \(3,5,7,9,11,13,25,27\) when the product window has cap at most 64. Each cap below is the largest admissible **odd** integer, which suffices for the prime inputs. The [closed odd-first parity floor](odd-first-parity.md) explains the floor 93 whenever \(p=31\) and \(b\) is odd. There are 74,310 retained supports out of 156,241 such prime inputs.

| \(p\) | \(b\) | \(F_2\) | Odd \(q\) cap | Prime inputs | Retained |
|---:|---:|---:|---:|---:|---:|
| 17 | 1 | 14 | 1,267 | 198 | 141 |
| 19 | 1 | 9 | 507 | 88 | 64 |
| 23 | 1 | 21 | 209 | 37 | 37 |
| 23 | 2 | 6 | 2,683 | 380 | 266 |
| 29 | 1 | 14 | 147 | 24 | 24 |
| 29 | 2 | 6 | 291 | 51 | 48 |
| 29 | 3 | 14 | 395 | 67 | 64 |
| 29 | 4 | 6 | 727 | 119 | 99 |
| 29 | 5 | 14 | 891 | 144 | 137 |
| 29 | 6 | 4 | 3,249 | 447 | 257 |
| 29 | 7 | 14 | 2,373 | 341 | 318 |
| 29 | 8 | 6 | 58,899 | 5,941 | 494 |
| 29 | 9 | 14 | 501,759 | 41,664 | 15,487 |
| 31 | 1 | 93 | 127 | 20 | 20 |
| 31 | 2 | 6 | 239 | 41 | 38 |
| 31 | 3 | 93 | 275 | 47 | 47 |
| 31 | 4 | 6 | 437 | 73 | 61 |
| 31 | 5 | 93 | 445 | 75 | 75 |
| 31 | 6 | 4 | 775 | 126 | 98 |
| 31 | 7 | 93 | 645 | 106 | 106 |
| 31 | 8 | 6 | 965 | 151 | 125 |
| 31 | 9 | 93 | 883 | 142 | 142 |
| 31 | 10 | 6 | 1,329 | 206 | 163 |
| 31 | 11 | 93 | 1,167 | 181 | 181 |
| 31 | 12 | 6 | 1,797 | 267 | 226 |
| 31 | 13 | 93 | 1,517 | 229 | 229 |
| 31 | 14 | 4 | 3,099 | 431 | 296 |
| 31 | 15 | 93 | 1,955 | 286 | 286 |
| 31 | 16 | 6 | 3,305 | 453 | 326 |
| 31 | 17 | 93 | 2,521 | 358 | 358 |
| 31 | 18 | 6 | 4,635 | 613 | 412 |
| 31 | 19 | 93 | 3,279 | 451 | 451 |
| 31 | 20 | 6 | 6,871 | 874 | 629 |
| 31 | 21 | 93 | 4,353 | 583 | 583 |
| 31 | 22 | 4 | 34,407 | 3,665 | 693 |
| 31 | 23 | 93 | 5,981 | 771 | 771 |
| 31 | 24 | 6 | 25,711 | 2,820 | 1,699 |
| 31 | 25 | 93 | 8,755 | 1,081 | 1,081 |
| 31 | 26 | 10 | 26,811 | 2,929 | 2,478 |
| 31 | 27 | 93 | 14,527 | 1,689 | 1,689 |
| 31 | 28 | 12 | 123,731 | 11,617 | 2,638 |
| 31 | 29 | 93 | 33,879 | 3,617 | 3,617 |
| 31 | 30 | 32 | 921,601 | 72,838 | 37,356 |

## Upper mixed partition \(p\ge37\)

Retain \(q>p\) while \(\alpha L_pL_q^2>A\). The pair limit \(\alpha L_pL_q\) is never \(A\), since \(Gpq\) is odd and \(At(p-1)(q-1)\) is even. In a negative pair \(g/h<A\), the necessary last cap is \(R=\lfloor(Ah-1)/(Ah-g)\rfloor\), and at \(R<5000\) we enumerate the ordered fixed supports. In a positive pair, double \(E_0\) until \(\alpha h_p(E_0)h_q(E_0)>A\), so \(b<E_0\) or \(c<E_0\). When \(E_0\le64\) use the ordinary positive mixed routine. The `support` selector asserts the full partition with 9,858 fully fixed supports and the following nine positive and four negative near pairs.

For the positive near pairs use the [monotone mixed endpoint lemma](v2-twentyone-three-odd-prime.md) and [signed doubly frozen tails](v2-eighteen-near.md) to exclude the indicated \(b\ge b_0,c\ge c_0\) quadrants. An exceptional \(r\mid2U_0\) would divide the fixed exponent factor, smaller than \(H_0/S_0\); other divisors of \(2U_0\) are smaller than \(r\). The remaining positive thin prefixes number 931.

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+, C_+, D_+\) | Bit lengths \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 37, 211 | 50, 43 | 128 | 128; 1,198; 1,292 | 259, 251 |
| 37, 223 | 55, 46 | 256 | 568; 6,180; 6,359 | 278, 269 |
| 37, 227 | 65, 52 | 512 | 125,296; 51,503; 126,077 | 316, 312 |
| 37, 229 | 65, 52 | 2,048 | 405,384; 249,923; 408,479 | 331, 327 |
| 41, 137 | 55, 46 | 128 | 220; 6,678; 6,783 | 272, 264 |
| 41, 139 | 55, 46 | 256 | 2,506; 9,659; 9,861 | 283, 277 |
| 47, 97 | 55, 46 | 512 | 39,171; 57,536; 57,977 | 304, 301 |
| 53, 79 | 70, 55 | 1,024 | 887,789; 213,096; 888,928 | 329, 330 |
| 59, 67 | 50, 43 | 128 | 439; 333; 581 | 247, 247 |

For the negative near pairs, the [endpoint-spaced negative bound](v2-twenty-negative.md) and the [uniform last-two theorem](uniform-last-two.md) exclude the indicated \(b\ge b_*,c\ge c_*\) and leave 667 thin prefix calls without a last-prime scan.

| \(p,q\) | \(R\) | \(b_*,c_*\) | \(U_0\) | Bit length of \(U\) | Short \(D_T\) |
|---|---:|---:|---:|---:|---:|
| 37, 233 | 20,558 | 104, 69 | 1,692,766,286 | 138 | 45 |
| 37, 239 | 6,376 | 101, 66 | 674,827,510 | 133 | 43 |
| 37, 241 | 5,216 | 101, 66 | 139,349,793 | 132 | 43 |
| 61, 67 | 5,509 | 85, 83 | 166,037,378 | 127 | 54 |

## Exact replay

Run [the complement checker](verify_v2_thirtyone_other.js) with Node.js 18+, first `support`, then each selector below. Run both selectors of the separate top proof. In the complement, `p29 1..3` are \(b=1\)–7, 8, and 9. The six `p31` selectors are \(b=1\)–12, 13–23, 24–27, 28, 29, and 30. `upper1` is \(p=37\), `upper2` is \(p\ge41\).

The [ordinary mixed checks](v2-five-three-odd-prime.md), [positive tail cut](v2-eighteen-other.md), [surrogate ceiling](surrogate-ceiling.md), [periodic jump](periodic-exponent-mask.md), and [normalized modulo 32 mask](normalized-two-adic-mask.md) are reused. For the nearest heavy late window \(p=31,b=30\), use the [transposed periodic late mask](late-transposed-mask.md) with \(D\) fixed and \(C\) varying. Of its 8,979,716 patterns, 7,940,253 fail modular witnesses before the ordinary affine calculation. Optional `p31 6 --plain-late` compares the same pattern domain without the newer late mask.

| Selector | Scope | Ordinary mixed pairs | Late patterns | Bounded inverse ceilings | Exact terminal tests |
|---|---:|---:|---:|---:|---:|
| `lower` | 508 retained prefixes | 15,715 | 11,140 | 701 | 0 |
| `p29 1` | 947 retained prefixes | 45,268 | 7,677 | 4,397 | 0 |
| `p29 2` | 494 retained prefixes | 18,296 | 684,827 | 660 | 0 |
| `p29 3` | 15,487 retained prefixes | 48,024 | 1,086,155 | 2,474 | 0 |
| `p31 1` | 1,282 retained prefixes | 59,025 | 324 | 3,558 | 1 |
| `p31 2` | 5,034 retained prefixes | 390,930 | 47,396 | 24,280 | 0 |
| `p31 3` | 6,947 retained prefixes | 389,899 | 342,211 | 58,468 | 4 |
| `p31 4` | 2,638 retained prefixes | 181,183 | 483,326 | 6,720 | 0 |
| `p31 5` | 3,617 retained prefixes | 232,882 | 631,889 | 17,267 | 0 |
| `p31 6` | 37,356 retained prefixes | 669,317 | 8,979,716 | 145,236 | 0 |
| `upper1` | 2,764 fixed and ordinary mixed | 1,461,631 | 0 | 11,618 | 532 |
| `upper2` | 7,094 fixed and ordinary mixed | 2,017,190 | 0 | 18,778 | 1,151 |
| `near 1` | 190 positive thin prefixes | 915,012 | 0 | 15,125 | 38 |
| `near 2` | 230 positive thin prefixes | 0 | 0 | 60,893 | 3 |
| `near 3` | 198 positive thin prefixes | 591,948 | 0 | 30,223 | 59 |
| `near 4` | 222 positive thin prefixes | 0 | 0 | 47,231 | 5 |
| `near 5` | 91 positive thin prefixes | 226,263 | 0 | 11,554 | 6 |
| `negative 1` | 336 negative thin prefixes | 0 | 0 | 145,261 | 5 |
| `negative 2` | 331 negative thin prefixes | 0 | 0 | 130,258 | 15 |
| **Total** | Complete complement | **7,262,583** | **12,274,661** | **734,702** | **1,819** |

The bounded negative affine intervals contain 21,432,745 integer \(D\) values; 20,207,842 fail their separate residue masks before division. The complement's 1,819 terminal equality tests are 1,573 fixed-support, 197 ordinary mixed and 49 inverse, all negative. The separate top row also eliminates all 91 odd ordered last ceilings by congruence.
