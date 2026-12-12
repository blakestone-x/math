# No solutions at dyadic exponent twenty with exactly three odd primes

**Theorem.** There is no integer \(1048576p^bq^cr^d\) in [OEIS A245212](https://oeis.org/A245212) with \(p<q<r\) distinct odd primes and \(b,c,d\ge1\). This is an exact computer-assisted proof at \(v_2(n)=20\), not a statement at higher dyadic exponents or with four or more odd prime factors. With the preceding exclusions it forces divisibility by \(2^{21}=2097152\) in the class with exactly three distinct odd prime divisors.

## Ordered support and precise normalization

Use the [normalized equation and ordered vertex bound](three-odd-prime.md) with
\[
 A=21,\quad t=2^{21}=2097152,\quad G=20t+1=41943041,\quad J=t-1=2097151,
 \quad U(2^{20})=21\cdot2^{20}=22020096 .
\]
The dyadic factor in \(n\) is \(2^{20}\), not \(t\). Thus \(\alpha=G/t,\ \beta=J/t\) and a solution must satisfy \(A=\alpha h_p h_q h_r+\beta S_p S_q S_r\), where \(h_u=H(u^e)/U(u^e)\) and \(S_u=\sigma(u^e)/U(u^e)\). Since \(\alpha L_pL_qL_r>A\) is necessary, the next triple \((59,61,67)\), having product \(10113851305453/481673871360<21\), meets the strict cutoff. Hence
\[
 p\in\{3,5,7,11,13,17,19,23,29,31,37,41,43,47,53\}.
\]
The individual bound \(\alpha h_p(b)<21\) excludes \(p=3,5,7\) entirely, limits \(p=11,13\) to \(b=1\), \(p=17\) to \(b\le4\), and \(p=19\) to \(b\le9\). The left side at the respective first excluded exponents is exactly
\[
 293601287/12582912,\quad461373451/20971520,\quad89877945/4194304,\quad
 8095006913/380633088,\quad3732930649/177209344,\quad
 125232147697447/5955311894528,\quad1485390854781662141523/70717778255739355136.
\]
All exceed 21. No resonance \(p=A=21\) is possible; 21 is composite.

For each prescribed first factor use \(\lambda=\alpha h_p(b),\ \nu=\beta S_p(b),\ D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\). The necessary penultimate sign \((\lambda+\nu/D_0)L_q^2>A\) gives these exact starts. A common sieve through 250,000 covers the separate certified row caps.

| \(p\) | \(b\) | \(D_0\) | Greatest admissible odd integer \(q\) | Admissible prime count |
|---:|---:|---:|---:|---:|
| 11 | 1 | 7 | 3,233 | 452 |
| 13 | 1 | 4 | 435 | 78 |
| 17 | 1 | 4 | 149 | 28 |
| 17 | 2 | 4 | 401 | 72 |
| 17 | 3 | 4 | 2,687 | 383 |
| 17 | 4 | 14 | 94,219 | 9,081 |
| 19 | 1 | 4 | 121 | 22 |
| 19 | 2 | 4 | 217 | 39 |
| 19 | 3 | 4 | 361 | 64 |
| 19 | 4 | 4 | 593 | 100 |
| 19 | 5 | 4 | 1,039 | 167 |
| 19 | 6 | 4 | 2,239 | 325 |
| 19 | 7 | 4 | 16,751 | 1,928 |
| 19 | 8 | 7 | 17,149 | 1,967 |
| 19 | 9 | 18 | 136,299 | 12,681 |

## Positive and negative mixed-limit supports

For \(p\ge23\), \(\alpha L_p<A\) and \(\alpha L_pL_q^2>A\) bounds \(q\). If \(\alpha L_pL_q<A\), the ordered vertex sign also bounds \(r\). If \(\alpha L_pL_q>A\), double \(E_0\) until \(\alpha h_p(E_0)h_q(E_0)>A\), then fix at least one exponent below \(E_0\). Equality is impossible: after clearing denominators the left numerator \(Gpq\) is odd, while the target \(At(p-1)(q-1)\) is even.

There are ten positive-limit pairs with \(E_0>64\). Apply the [explicit doubly frozen upper/lower-gap proof](v2-eighteen-near.md) with the above \(G,J,t,A\). For each pair, with one exponent below \(E_0\), use the exact mixed gap to bound the other two exponent factors in the quadrant \(b\ge b_0,c\ge c_0\). The negative signs arising from fixed thin prefixes in the envelope satisfy \(S_0(v-1)\le2H_0\), verified exactly, and use the bounded last-two lemma. Here any exceptional prime \(r\mid2U_0\) at one such prefix must divide its exponent factor, since the prime divisors of 21 are below \(r\); then \(H_0/\sigma_0\) exceeds that exponent factor, retaining the uniform estimate. In the quadrant, the two retained-tail signs and the threshold comparisons \(p^{b_0}>T_X,\ q^{c_0}>T_Y\) of that proof are checked exactly. This excludes the listed quadrants, with the following constants:

| \(p,q\) | \(b_0,c_0\) | \(E_0\) | Uniform \(B_+,C_+,D_+\) | Bit lengths of \(T_X,T_Y\) |
|---|---:|---:|---:|---:|
| 23,197 | 55,45 | 128 | 71; 970; 1,013 | 217,207 |
| 23,199 | 55,45 | 128 | 77; 482; 527 | 212,203 |
| 23,211 | 55,45 | 128 | 147; 1,803; 1,875 | 225,215 |
| 23,223 | 55,45 | 512 | 782; 13,508; 13,684 | 248,237 |
| 23,227 | 65,50 | 1024 | 130,521; 38,570; 130,632 | 277,272 |
| 23,229 | 65,50 | 2048 | 244,266; 195,803; 244,478 | 289,283 |
| 29,71 | 55,45 | 128 | 203; 4,649; 4,715 | 226,219 |
| 29,73 | 65,50 | 1024 | 2,394,527; 931,204; 2,394,726 | 303,302 |
| 31,61 | 55,45 | 128 | 200; 2,079; 2,140 | 218,213 |
| 37,47 | 70,55 | 512 | 2,617,623; 87,556; 2,617,836 | 291,296 |

This leaves 1,050 positive-limit thin prefixes. Separately the [endpoint-spaced negative-limit proof](v2-twenty-negative.md) cuts the pairs \((23,233),(23,239),(23,241)\) to 452 thin prefixes, with no enumeration of \(r\). In the resulting negative thin-prefix replay the global ceiling \(R\) supplies a uniform last-two exponent cutoff from the [logarithmic two-exponent lemma](uniform-last-two.md), applying to all remaining last primes. An exception \(r\mid2U_0\) again divides the retained exponent factor, so the \(H_0/\sigma_0\) ratio preserves nonvanishing. This covers the entire negative thin prefix without invoking a separate late last-prime branch.

## Exact replay

The [combined checker](verify_v2_twenty_three_odd_primes.js) uses the [fixed support and ordinary mixed routines](v2-five-three-odd-prime.md), the [positive-tail accelerator](v2-eighteen-other.md), and [the bounded ceiling-run inverse](v2-sixteen-p17.md). The ordinary late exponent loop uses both a \(D=d+1\) cap and the cap \(CD<K\), hence never needs \(D>\lfloor K/2\rfloor\) even before the \(C\)-dependent part. The tests permit a surviving composite last-base integer to reach the exact algebraic equality check; this enlarges the tested domain.

Run the combined checker under Node.js 18+ with modes `lower`, `upper`, `near`, and `negative`. The [small negative-envelope checker](verify_v2_twenty_negative.js) has no args. All scopes assert their exact counts.

| Mode | Coverage | Ordinary mixed pairs | Ordinary late pairs | Bounded ceiling runs | Exact equality tests |
|---|---:|---:|---:|---:|---:|
| Lower regular | 27,387 prescribed \((p,b,q)\) prefixes | 161,428 | 1,656,943 | 159,913 | 84 |
| Upper regular | 4,478 fully fixed supports plus ordinary positive-limit pairs | 2,819,727 | 0 | 604,851 | 1,823 |
| Positive near pairs | 1,050 thin prefixes | 2,689,167 | 0 | 3,968,308 | 1,194 |
| Negative thin pairs | 452 prefixes | 0 | 0 | 3,348,233 | 695 |
| **Total** | Entire ordered support | **5,670,322** | **1,656,943** | **8,081,305** | **3,796** |

The bounded intervals contain 11,527,697 admissible values of \(D\). The 3,796 terminal tests comprise 1,287 fully fixed, 288 ordinary mixed, and 2,221 bounded inverse checks. No equality occurs.
