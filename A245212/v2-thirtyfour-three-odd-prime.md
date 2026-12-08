# No solutions at dyadic exponent thirty-four with exactly three odd primes

**Theorem.** No \(17179869184p^bq^cr^d\) with distinct odd primes \(p<q<r\) and \(b,c,d\ge1\) belongs to [A245212](https://oeis.org/A245212). This is an exact computer-assisted exclusion at \(v_2(n)=34\), limited to exactly three distinct odd prime factors.

For \(H(n)=\sum_{e\mid n}e\tau(e)\), \(S(n)=\sigma(n)\), \(U(n)=n\tau(n)\), the identity is \(H+S=2U\). In the [ordered normalization](three-odd-prime.md),
\[
 A=35,\quad t=34359738368,\quad G=1168231104513,\quad J=34359738367,\quad U(2^{34})=601295421440,\qquad \alpha=G/t.
\]
The original dyadic factor is \(2^{34}\), not \(t\). The necessary \(\alpha L_pL_qL_r>A\) gives \(p\le101\): the first excluded triple \((103,107,109)\) has exact product \(155931463923257473/4457969894817792<35\). Neither \(a=34\) nor \(A=35\) is prime, so there is no prime top or resonance.

## Prescribed first-prime rows

The condition \(\alpha h_p(b)<A\) eliminates \(p=3,5,7,11,13,17\) and bounds \(b\le1,1,4,7\) at \(p=19,23,29,31\). These cutoffs follow by monotonicity after testing the first forbidden exponent. The two endpoint rows \(p=29,b=4\) and \(p=31,b=7\) also satisfy the [positive-offset floor theorem](positive-offset-floors.md): the exact mixed-crossing floors are 939 and 2,680 respectively, and the initial \(CD\) floors are 6 and 10. The code checks the strict rational intervals at those endpoints. For \(p=31,b\) odd, the [odd-first parity lemma](odd-first-parity.md) gives \(CD\ge93\).

Apply the [pair parity floor](v2-twentyfour-parity.md) and [known-\(q\) modular window](v2-twentyfive-window.md) with unit moduli \(3,5,7,9,11,13,25,27\) for finite product caps up to 64. The displayed \(q\) cutoff is the last permitted odd integer, obtained by subtracting one from an even cutoff. Exactly 2,842 of 5,567 prime inputs are retained.

| \(p\) | \(b\) | \(F_2\) | Odd \(q\) cap | Prime inputs | Retained |
|---:|---:|---:|---:|---:|---:|
| 19 | 1 | 9 | 1,493 | 230 | 126 |
| 23 | 1 | 21 | 295 | 53 | 49 |
| 29 | 1 | 14 | 183 | 32 | 29 |
| 29 | 2 | 6 | 473 | 81 | 71 |
| 29 | 3 | 14 | 855 | 137 | 119 |
| 29 | 4 | 6 | 25,723 | 2,822 | 600 |
| 31 | 1 | 93 | 155 | 25 | 25 |
| 31 | 2 | 6 | 349 | 59 | 54 |
| 31 | 3 | 93 | 445 | 75 | 75 |
| 31 | 4 | 6 | 1,051 | 166 | 119 |
| 31 | 5 | 93 | 1,165 | 181 | 181 |
| 31 | 6 | 6 | 7,473 | 934 | 622 |
| 31 | 7 | 93 | 5,997 | 772 | 772 |

## Independently checkable symbolic upper partition

For all remaining \(p\ge37\), set \(\delta=p-35\), \(B=35(p-1)\). By the [symbolic upper-strip floors](upper-symbolic-floors.md), the conservative condition \(\alpha L_p L_q^2>A\) is exactly the integer quadratic \(B(2q-1)\ge\delta q^2\) within the initial ordering cap \(q\delta<2(B+1)\). Its mixed sign is positive exactly at \(\delta q\le B\). On the negative side every last prime lies in the exact integer candidate interval \(q<r\le R\), with
\[
 R=\left\lfloor\frac{B(q-1)}{\delta q-B}\right\rfloor .
\]
This is a bound on possible integer bases, not an existence statement about a last prime or about exponents. Both the real mixed and last-base crossings are nonintegral. The [standalone support checker](verify_v2_thirtyfour_supports.js), which takes no arguments, compares the integer scopes with the direct rational signs and validates the entire partition without testing for exponent solutions. It has a sieve limit 6,000, power-of-two doubling limit 8,192 and a fixed-support threshold \(R<5000\). There are 22,374 fully fixed ordered triples. The full checker has its own `support` mode with matching assertions.

For a positive pair, the first doubled exponent \(E_0\) with \(\alpha h_p(E_0)h_q(E_0)>A\) forces one of \(b,c\) below \(E_0\). When \(E_0\le64\) use the ordinary mixed routine. For the 36 larger pairs, apply the [monotone mixed endpoint lemma](v2-twentyone-three-odd-prime.md) and [signed doubly frozen tails](v2-eighteen-near.md). Any exceptional \(r\mid2U_0\) divides the fixed exponent factor; \(H_0/S_0\) exceeds that factor, preserving the uniform nonvanishing proof. The exact retained comparisons exclude \(b\ge b_0,c\ge c_0\), leaving 3,732 positive thin prefixes.

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+, C_+, D_+\) | Bit lengths \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 37, 491 | 55, 46 | 128 | 128; 997; 1,079 | 274, 264 |
| 37, 499 | 55, 46 | 128 | 128; 723; 805 | 272, 262 |
| 37, 503 | 55, 46 | 128 | 128; 434; 516 | 268, 258 |
| 37, 509 | 55, 46 | 128 | 128; 768; 849 | 272, 262 |
| 37, 521 | 55, 46 | 128 | 128; 999; 1,080 | 275, 264 |
| 37, 523 | 55, 46 | 128 | 128; 846; 927 | 274, 263 |
| 37, 541 | 55, 46 | 128 | 128; 955; 1,036 | 275, 264 |
| 37, 547 | 55, 46 | 128 | 137; 1,033; 1,114 | 276, 265 |
| 37, 557 | 55, 46 | 256 | 256; 1,689; 1,843 | 282, 271 |
| 37, 563 | 60, 49 | 256 | 256; 7,629; 7,783 | 295, 282 |
| 37, 569 | 65, 52 | 256 | 256; 78,653; 78,807 | 315, 299 |
| 37, 571 | 55, 46 | 256 | 256; 2,007; 2,160 | 284, 273 |
| 37, 577 | 55, 46 | 256 | 256; 2,897; 3,050 | 287, 275 |
| 37, 587 | 60, 49 | 256 | 337; 7,236; 7,389 | 296, 283 |
| 37, 593 | 60, 49 | 512 | 512; 4,921; 5,218 | 294, 282 |
| 37, 599 | 60, 49 | 512 | 568; 17,541; 17,838 | 305, 292 |
| 37, 601 | 60, 49 | 512 | 640; 8,730; 9,027 | 299, 288 |
| 37, 607 | 60, 49 | 512 | 1,019; 14,294; 14,590 | 305, 293 |
| 37, 613 | 60, 49 | 1,024 | 2,434; 24,051; 24,635 | 312, 301 |
| 37, 617 | 65, 52 | 1,024 | 9,687; 54,247; 54,831 | 323, 313 |
| 37, 619 | 65, 52 | 2,048 | 78,583; 71,298; 82,242 | 332, 324 |
| 41, 211 | 55, 46 | 128 | 128; 520; 617 | 262, 256 |
| 41, 223 | 55, 46 | 256 | 256; 4,360; 4,544 | 283, 274 |
| 41, 227 | 55, 46 | 256 | 963; 9,423; 9,607 | 293, 285 |
| 41, 229 | 65, 52 | 512 | 110,890; 318,350; 318,709 | 337, 331 |
| 41, 233 | 70, 55 | 8,192 | 2,858,100; 2,913,902; 2,919,493 | 366, 361 |
| 43, 173 | 50, 43 | 128 | 128; 1,243; 1,345 | 268, 261 |
| 43, 179 | 60, 49 | 256 | 724; 220,109; 220,304 | 318, 305 |
| 43, 181 | 60, 49 | 512 | 108,850; 31,306; 109,570 | 321, 319 |
| 47, 127 | 50, 43 | 128 | 128; 1,392; 1,503 | 267, 261 |
| 47, 131 | 55, 46 | 256 | 1,217; 21,059; 21,271 | 297, 290 |
| 53, 97 | 50, 43 | 128 | 128; 224; 344 | 251, 248 |
| 53, 101 | 70, 55 | 4,096 | 1,610,238; 1,624,427; 1,627,962 | 354, 352 |
| 59, 83 | 55, 46 | 128 | 7,196; 8,894; 9,022 | 292, 291 |
| 61, 79 | 55, 46 | 128 | 2,089; 4,310; 4,441 | 282, 280 |
| 67, 71 | 60, 49 | 128 | 20,041; 7,730; 20,182 | 297, 298 |

For the nineteen negative pairs with \(R\ge5000\), the [endpoint-spaced negative proof](v2-twenty-negative.md) and [uniform last-two-prime bound](uniform-last-two.md) exclude \(b\ge b_*,c\ge c_*\) and leave 3,243 thin prefix calls. In particular, the largest \(R=396900\) occurs at \(p=37,q=631\); no loop through its last primes is performed.

| \(p,q\) | \(R\) | \(b_*,c_*\) | \(U_0\) | Bit length of \(U\) | Short retained \(D_T\) |
|---|---:|---:|---:|---:|---:|
| 37, 631 | 396,900 | 120, 66 | 3,604,827,408,209 | 160 | 44 |
| 37, 641 | 36,654 | 113, 63 | 7,584,375,293 | 150 | 41 |
| 37, 643 | 31,112 | 113, 62 | 9,680,936,705 | 149 | 41 |
| 37, 647 | 23,940 | 112, 62 | 3,604,827,408,209 | 148 | 41 |
| 37, 653 | 17,859 | 112, 62 | 7,529,174,943 | 147 | 40 |
| 37, 659 | 14,294 | 111, 61 | 1,305,449,898 | 146 | 40 |
| 37, 661 | 13,412 | 111, 61 | 614,425,594 | 145 | 40 |
| 37, 673 | 9,845 | 110, 60 | 514,322,072 | 144 | 40 |
| 37, 677 | 9,061 | 110, 60 | 915,624,653 | 144 | 40 |
| 37, 683 | 8,106 | 110, 60 | 255,831,220 | 143 | 39 |
| 37, 691 | 7,126 | 109, 60 | 682,527,177 | 143 | 39 |
| 37, 701 | 6,211 | 109, 59 | 444,711,868 | 142 | 39 |
| 37, 709 | 5,646 | 109, 59 | 1,294,452,850 | 142 | 39 |
| 37, 719 | 5,082 | 109, 59 | 168,849,690 | 141 | 39 |
| 41, 239 | 9,800 | 104, 70 | 3,604,827,408,209 | 141 | 46 |
| 41, 241 | 7,304 | 103, 70 | 473,172,283 | 139 | 45 |
| 47, 137 | 6,440 | 98, 76 | 3,604,827,408,209 | 137 | 49 |
| 53, 103 | 5,460 | 94, 80 | 3,604,827,408,209 | 135 | 52 |
| 67, 73 | 6,396 | 88, 86 | 136,745,493 | 134 | 55 |

## Bounded exact replay

Run [the complete checker](verify_v2_thirtyfour_three_odd_primes.js) under Node.js 18+ with `support` and each of the 24 selectors below. `p29 1` covers \(b=1\)–4; `p31 1` and `p31 2` cover \(b=1\)–5 and 6–7. The two `upper1` modes cover \(p=37\) with \(q\le900\) and \(q>900\); `upper2a` covers \(p=41,43\), and `upper2b` covers \(p\ge47\). Each upper mode omits the near pairs. The nine positive shards have four pairs each; the seven negative shards have at most three pairs each.

Apply the [ordinary mixed checks](v2-five-three-odd-prime.md), [positive remainder cut](v2-eighteen-other.md), [surrogate ceilings](surrogate-ceiling.md), [periodic masks](periodic-exponent-mask.md), and [normalized mod-32 sieve](normalized-two-adic-mask.md). All residue masks reject only necessary-condition failures; equality is checked with the actual coefficients.

| Selector | Scope | Ordinary mixed pairs | Late patterns | Bounded inverse ceilings | Exact terminal tests |
|---|---:|---:|---:|---:|---:|
| `lower` | 175 retained prefixes | 5,640 | 4,251 | 115 | 0 |
| `p29 1` | 819 retained prefixes | 26,384 | 27,308 | 573 | 0 |
| `p31 1` | 454 retained prefixes | 9,153 | 10,282 | 472 | 1 |
| `p31 2` | 1,394 retained prefixes | 36,832 | 152,921 | 1,662 | 1 |
| `upper1a` | 7,582 fixed with ordinary mixed where present | 5,479,802 | 0 | 44,231 | 2,836 |
| `upper1b` | 3,368 fixed with ordinary mixed where present | 0 | 0 | 0 | 0 |
| `upper2a` | 6,167 fixed with ordinary mixed where present | 2,130,024 | 0 | 16,077 | 1,385 |
| `upper2b` | 5,257 fixed with ordinary mixed where present | 638,672 | 0 | 5,516 | 621 |
| `near 1` | 396 positive thin prefixes | 1,283,140 | 0 | 14,269 | 17 |
| `near 2` | 396 positive thin prefixes | 2,145,928 | 0 | 19,554 | 19 |
| `near 3` | 420 positive thin prefixes | 4,012,804 | 0 | 16,434 | 27 |
| `near 4` | 420 positive thin prefixes | 4,829,461 | 0 | 18,907 | 36 |
| `near 5` | 436 positive thin prefixes | 3,311,236 | 0 | 81,364 | 18 |
| `near 6` | 412 positive thin prefixes | 1,391,661 | 0 | 74,554 | 18 |
| `near 7` | 436 positive thin prefixes | 834,377 | 0 | 80,786 | 20 |
| `near 8` | 388 positive thin prefixes | 806,031 | 0 | 56,396 | 8 |
| `near 9` | 428 positive thin prefixes | 27,118 | 0 | 95,880 | 10 |
| `negative 1` | 531 negative thin prefixes | 0 | 0 | 346,016 | 21 |
| `negative 2` | 514 negative thin prefixes | 0 | 0 | 181,987 | 5 |
| `negative 3` | 506 negative thin prefixes | 0 | 0 | 269,212 | 9 |
| `negative 4` | 501 negative thin prefixes | 0 | 0 | 207,809 | 12 |
| `negative 5` | 504 negative thin prefixes | 0 | 0 | 200,697 | 5 |
| `negative 6` | 515 negative thin prefixes | 0 | 0 | 173,015 | 5 |
| `negative 7` | 172 negative thin prefixes | 0 | 0 | 117,895 | 5 |
| **Total** | Entire ordered support | **26,968,263** | **194,762** | **2,023,421** | **5,079** |

The bounded affine intervals contain 60,249,858 integers \(D\); 56,631,861 fail the residue masks before division, separately from the equal-ceiling shortcuts. The 5,079 terminal tests are 4,695 fixed-support tests, 287 ordinary mixed tests, and 97 bounded inverse tests. All fail.
