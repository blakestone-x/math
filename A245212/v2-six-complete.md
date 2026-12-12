# Dyadic exponent six: complete three-odd-prime coverage

**Theorem.** No integer \(64p^b q^c r^d\), with \(p<q<r\) distinct odd primes and \(b,c,d\ge1\), belongs to [OEIS A245212](https://oeis.org/A245212).

Use the [smallest-prime complement](v2-six-except-7.md) for \(p\ne7\). For \(p=7\), the [resonance theorem](resonant-p-a.md) gives \(b\le127\). Put \(A=7,\ \lambda=\alpha h_7(b),\ \nu=\beta S_7(b),\ \delta=A-\lambda\) as in those proofs. Define high by \(\lambda L_q^2\le A-\delta/2\) and low by its strict reverse. The following certificates cover every row and inequality regime:

| Scope | Exact replay |
|---|---|
| \(p\ne7\) | [complement](verify_v2_six_except_7.js) |
| \(p=7,\ b\le64\), all \(q\) | [small-exponent checker](verify_v2_six_p7_small_exp.js) |
| \(p=7,\ 65\le b\le85\), low | [mid-low checker](verify_v2_six_p7_mid_low.js) |
| \(p=7,\ 86\le b\le125\), low | [middle-low proof](v2-six-p7-middle-low.md) and [checker](verify_v2_six_p7_middle_low.js) |
| \(p=7,\ b\le125\), high | [high-scope proof](v2-six-p7-high-scope.md) and [high checker](verify_v2_six_p7_high_through_125.js) |
| \(p=7,\ b=126,127\), high | [high-scope proof](v2-six-p7-high-scope.md) and [segmented top checker](verify_v2_six_p7_high_top.js) |
| \(p=7,\ b=126,127\), low, \(\gamma>A\) or \(\gamma<A,r\le R\) | [bounded top checker](verify_v2_six_p7_top_low_bounded.js) |
| \(p=7,\ b=126,127\), low, \(\gamma<A,r>R\) | [late top proof](v2-six-p7-top-late.md) and [checker](verify_v2_six_p7_top_late.js) |

Here \(\gamma=\lambda L_q\). Mixed nonresonance excludes \(\gamma=A\). For \(\gamma<A\), use \(R=1+\lfloor2\gamma/(A-\gamma)\rfloor\), or the sharper sign bound where available. The low bounded top replay separately checks the 26 exceptional supports with \(r\mid2U(64\cdot7^b)\) by exact positivity; the mid-low \(65\le b\le85\) replay similarly checks all 116 such support exceptions. These exceptions are not assumed away by the uniform exponent cutoff.

The mid-low \(65\le b\le85\) low replay used 12,891 q rows, screened 11,794,437 exponent pairs, recovered 1,397,761 cofactor candidates exactly, had no candidate reaching the final equality, and passed in 17.152 seconds. The top bounded-low replay used 202,255 q rows, screened 207,384,718 exponent pairs, recovered 2,758,344 exactly, and likewise had no candidate reaching the final equality (98.832 seconds). The remaining replay counts and all cutoff proofs are in the linked notes.

All branches are excluded by the proofs and exact replays. Nothing is asserted here for \(v_2(n)\ge7\) or for four or more distinct odd primes.
