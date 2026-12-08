# No solutions at dyadic exponent twenty-one with exactly three odd primes

**Theorem.** No integer \(2097152p^bq^cr^d\) with distinct odd primes \(p<q<r\) and \(b,c,d\ge1\) belongs to [OEIS A245212](https://oeis.org/A245212). This is an exact computer-assisted proof at \(v_2(n)=21\), not a result for four or more odd prime factors or higher dyadic exponents. Together with the preceding exponent exclusions this forces divisibility by \(2^{22}=4194304\) in the class with exactly three distinct odd prime divisors.

## Exact ordered support

Use the [normalization and ordered vertex bound](three-odd-prime.md) with \(A=22,t=2^{22}=4194304,G=21t+1=88080385,J=t-1=4194303\), and \(U(2^{21})=22\cdot2^{21}=46137344\). The dyadic factor in the integer is \(2^{21}\), whereas \(t=2^{22}\) in the normalized equation. The necessary \(\alpha L_pL_qL_r>A\), with \(\alpha=G/t\), leaves \(p\le59\): at the next ordered triple \((61,67,71)\) its value is \(5111780375629/232532213760<22\). There is no resonance \(p=A=22\).

The necessary \(\alpha h_p(b)<22\) excludes \(p=3,5,7\), allows \(p=11,13\) only at \(b=1\), allows \(p=17\) only for \(b\le3\), and allows \(p=19\) only for \(b\le6\). At the respective first excluded exponents the exact left values are
\[
 616562695/25165824,\quad193776847/8388608,\quad1321205775/58720256,\quad
 16999514305/761266176,\quad7839154265/354418688,\quad
 7718642682243/350312464384,\quad165058938502534215/7498339620749312 ,
\]
all greater than 22. For each prescribed \(p,b\), use \(\lambda=\alpha h_p(b),\ \nu=(J/t)S_p(b)\), \(D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\). The necessary \((\lambda+\nu/D_0)L_q^2>A\) gives the exact caps below.

| \(p\) | \(b\) | \(D_0\) | Greatest admissible odd integer \(q\) | Admissible primes \(q\) |
|---:|---:|---:|---:|---:|
| 11 | 1 | 13 | 12,583 | 1,498 |
| 13 | 1 | 4 | 761 | 129 |
| 17 | 1 | 4 | 175 | 33 |
| 17 | 2 | 4 | 689 | 117 |
| 17 | 3 | 8 | 15,037 | 1,750 |
| 19 | 1 | 4 | 137 | 25 |
| 19 | 2 | 4 | 281 | 52 |
| 19 | 3 | 4 | 583 | 98 |
| 19 | 4 | 4 | 1,637 | 251 |
| 19 | 5 | 5 | 12,959 | 1,535 |
| 19 | 6 | 17 | 113,169 | 10,717 |

For \(p\ge23\), \(\alpha L_p<A\), so the required \(\alpha L_pL_q^2>A\) bounds \(q\). A negative limiting pair \(\alpha L_pL_q<A\) additionally bounds \(r\) by the original vertex condition. For a positive limiting pair, doubling \(E_0\) until \(\alpha h_p(E_0)h_q(E_0)>A\) forces one lower exponent to be less than \(E_0\). There is no exact equality at the pair limit: \(Gpq\) is odd while \(At(p-1)(q-1)\) is even. Use the regular routines except for the positive and negative thin-prefix cases below.

## Binary mixed endpoints for the 24 heavy positive-limit pairs

When both lower exponents are at least \(b_0,c_0\), orient the bases \(u,v\) so that the fixed exponent \(e\) of \(u\) is below \(E_0\). Start at the pertinent threshold \(e_{\min}=b_0\) or \(c_0\), and put \(H_e,S_e,U_e\) for the exact prefix \(2^{21}u^e\), \(M_e=H_e+S_e\), and \(\gamma_e=H_e L_v/(2U_e)\). Here the mixed target is 1. The function \(\gamma_e\) strictly increases with \(e\), since the coefficient of \(u^{-j}\) in \(h_u(e)\) is \(1-j/(e+1)\) for \(0\le j\le e\). The first exponent with \(\gamma_e\ge1\) is located by binary search, and exact equality is checked not to occur at this crossing. The two resulting intervals give the following **uniform endpoint** bounds, not a sweep over every fixed exponent:

* If \(\gamma_e>1\), the free exponent factor is bounded by \(F=\lfloor\gamma_e/((v-1)(\gamma_e-1))\rfloor\). This expression decreases with \(\gamma_e\), so evaluate \(F\) at the first positive exponent. Combine it with the **largest** \(M_e\) on that interval to bound the final exponent factor by \(F+1+\lceil\log_v(2M_{\max}(F+2))\rceil\).
* If \(\gamma_e<1\), check \(S_{e_{\min}}(v-1)\le2H_{e_{\min}}\). The ratio \(H_e/S_e\) increases with \(e\) since the odd local ratio is the weighted mean of \(1,\dots,e+1\) with weights \(1,u,\dots,u^e\). Thus this slope condition holds throughout the negative interval and gives \(r\le R=1+\lfloor\gamma_e/(1-\gamma_e)\rfloor\). This \(R\) and \(M_e\) peak at the last negative endpoint. The [uniform two-exponent cutoff](uniform-last-two.md) and mutual divisibilities at those endpoint values bound the free exponent factors throughout. An exceptional \(r\mid2U_e\) divides \(e+1\), as the factors of \(22\) and the fixed base are smaller than \(r\); the inequality \(H_e/S_e>e+1\) preserves the nonzero frozen coefficient.

Discard any whole interval whose free exponent-factor cap is smaller than the other prescribed lower threshold. Taking the oriented maximum gives \(B_+,C_+,D_+\) below. Apply the [doubly frozen tail proof](v2-eighteen-near.md) with these bounds, the exact \(G,J,t\), and the indicated lower thresholds. The two pure retained-tail signs and the exact inequalities \(p^{b_0}>T_X,\ q^{c_0}>T_Y\) are asserted. This excludes each quadrant \(b\ge b_0,c\ge c_0\); the exact remainder has 2,424 thin prefixes.

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | \(B_+,C_+,D_+\) | Bit lengths of \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 23,359 | 50,43 | 128 | 128; 261; 335 | 217,208 |
| 23,367 | 55,46 | 128 | 128; 2,110; 2,184 | 234,222 |
| 23,373 | 55,46 | 128 | 128; 1,426; 1,500 | 231,220 |
| 23,379 | 50,43 | 128 | 128; 487; 561 | 222,212 |
| 23,383 | 50,43 | 128 | 128; 537; 611 | 223,213 |
| 23,389 | 55,46 | 128 | 128; 4,411; 4,485 | 241,228 |
| 23,397 | 50,43 | 128 | 128; 685; 758 | 226,215 |
| 23,401 | 50,43 | 128 | 128; 668; 741 | 225,215 |
| 23,409 | 55,46 | 128 | 138; 2,784; 2,857 | 238,225 |
| 23,419 | 55,46 | 256 | 256; 2,190; 2,329 | 238,226 |
| 23,421 | 55,46 | 256 | 256; 3,850; 3,989 | 243,230 |
| 23,431 | 55,46 | 256 | 256; 3,463; 3,602 | 242,230 |
| 23,433 | 55,46 | 256 | 256; 2,907; 3,046 | 241,229 |
| 23,439 | 55,46 | 256 | 277; 2,777; 2,915 | 241,229 |
| 23,443 | 55,46 | 256 | 316; 3,521; 3,659 | 243,231 |
| 23,449 | 60,49 | 512 | 512; 10,416; 10,686 | 254,241 |
| 23,457 | 60,49 | 512 | 579; 15,382; 15,651 | 258,244 |
| 23,461 | 70,55 | 512 | 704; 3,191,391; 3,191,660 | 304,284 |
| 23,463 | 65,52 | 512 | 856; 854,399; 854,668 | 294,275 |
| 23,467 | 60,49 | 1,024 | 1,400; 17,428; 17,957 | 262,249 |
| 23,479 | 70,55 | 4,096 | 819,766; 236,904; 827,841 | 308,301 |
| 29,83 | 50,43 | 128 | 128; 2,167; 2,272 | 223,216 |
| 31,71 | 50,43 | 128 | 256; 3,661; 3,772 | 229,222 |
| 31,73 | 65,52 | 1,024 | 4,524,250; 1,885,104; 4,525,542 | 315,314 |

## Endpoint-spaced negative pairs

For the nine listed negative-limit pairs use the [endpoint-spaced thin-prefix proof](v2-twenty-negative.md) with \(A=22,G=88080385,J=4194303\). Its exact \(R,\epsilon\) use the largest possible **integer** last prime from the strict ordered sign, not an assumed prime gap. Then its refined frozen mixed denominator and separate retained-power \(D_T\) give the following two-tail inequality. The proof is unchanged: \(p>A\) here, and in particular all three odd primes exceed every prime divisor of \(A\), as needed for the last-ray nonvanishing. This leaves 1,377 negative thin prefixes.

| \(p,q\) | \(R\) | \(b_*,c_*\) | Smallest-factor upper envelope \(U_0\) | Bit length of \(U\) | \(D_T\) |
|---|---:|---:|---:|---:|---:|
| 23,487 | 78,477 | 108,54 | 22,484,493,007 | 126 | 36 |
| 23,491 | 33,893 | 105,53 | 98,636,180,232 | 122 | 35 |
| 23,499 | 16,071 | 103,51 | 1,106,853,914 | 119 | 34 |
| 23,503 | 12,789 | 103,51 | 793,854,414 | 118 | 34 |
| 23,509 | 9,835 | 102,50 | 310,146,526 | 117 | 34 |
| 23,521 | 6,802 | 101,50 | 211,080,659 | 115 | 33 |
| 23,523 | 6,478 | 101,50 | 208,814,600 | 115 | 33 |
| 29,89 | 7,744 | 89,66 | 276,252,114 | 110 | 43 |
| 37,53 | 13,730 | 83,75 | 4,229,222,165 | 110 | 48 |

At each remaining prefix use the global \(R\) and the uniform last-two exponent cutoff, then recover the unknown last prime by a ceiling rather than scanning primes through \(R\).

## Exact replay and surrogate integer weights

The [replay](verify_v2_twentyone_three_odd_primes.js) uses the [fixed support and mixed routines](v2-five-three-odd-prime.md), the [positive-prefix tail cut](v2-eighteen-other.md), and the [affine ceiling-run inverse](v2-sixteen-p17.md). In the bounded branch it uses [the exact surrogate scaling lemma](surrogate-ceiling.md) to preserve every interval, ceiling, and tie when the first free prime power \(v^f\) is larger than a certified surrogate. It then applies the congruence by modular exponentiation and reconstructs the true cofactor only on a survivor. The surrogate is used on 258,301 exponent columns, covering 11,670,697 ceiling runs; only 26,057 of their actual cofactors need rebuilding. This is an exact representation reduction, not a claim that modular exponentiation always beats direct bigint arithmetic for these small inputs.

Run Node.js 18+ with all ten selectors below. A separate `negative 1 --plain-weights` comparison disables the surrogate and asserts the same intervals, candidates, congruence passes, and terminal tests in that shard.

| Mode | Coverage | Ordinary mixed pairs | Ordinary late pairs | Bounded ceiling runs | Terminal tests |
|---|---|---:|---:|---:|---:|
| `lower` | 16,205 prescribed prefixes | 57,888 | 1,215,124 | 81,769 | 52 |
| `upper1` | 8,496 fixed supports plus ordinary positive pairs | 4,346,162 | 0 | 866,481 | 4,282 |
| `upper2` | 2,214 fixed supports plus ordinary positive pairs | 820,592 | 0 | 185,633 | 539 |
| `near 1` | 570 positive thin prefixes | 2,151,655 | 0 | 420,559 | 166 |
| `near 2` | 578 positive thin prefixes | 4,582,393 | 0 | 406,830 | 199 |
| `near 3` | 634 positive thin prefixes | 8,472,338 | 0 | 688,791 | 387 |
| `near 4` | 642 positive thin prefixes | 3,398,845 | 0 | 2,696,871 | 457 |
| `negative 1` | 468 negative thin prefixes | 0 | 0 | 4,037,818 | 320 |
| `negative 2` | 451 negative thin prefixes | 0 | 0 | 3,010,151 | 199 |
| `negative 3` | 458 negative thin prefixes | 0 | 0 | 3,459,797 | 590 |
| **Total** | Entire ordered support | **23,829,873** | **1,215,124** | **15,854,700** | **7,191** |

The affine intervals contain 22,154,048 admissible \(D\)-values. The 7,191 terminal tests comprise 4,236 fully fixed tests, 901 ordinary mixed tests and 2,054 bounded inverse tests. No equality occurs.
