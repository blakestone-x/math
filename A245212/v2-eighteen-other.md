# Dyadic exponent 18: exact nonresonant complement

**Theorem.** No number \(262144p^bq^cr^d\) with \(p<q<r\) distinct odd primes, \(p\ne19\), and \(b,c,d\ge1\) belongs to [OEIS A245212](https://oeis.org/A245212). The resonant case \(p=19\) is [proved separately](v2-eighteen-p19.md).

Use \(A=19,\ \alpha=9437185/524288,\ \beta=524287/524288\) in the [normalization and ordered support theorem](three-odd-prime.md). The condition \(\alpha L_pL_qL_r>A\) restricts \(p\le47\): at \((53,59,61)\) its left side is strictly smaller than \(19\) by direct rational comparison. The individual condition \(\alpha h_p(b)<19\) excludes \(p=3,5,7\), limits \(p=11\) to \(b=1\), \(p=13\) to \(b\le2\), and \(p=17\) to \(b\le8\). At the respective first excluded exponents the exact values of \(\alpha h_p(b)\) are
\[
 \frac{66060295}{3145728},\quad
 \frac{20761807}{1048576},\quad
 \frac{141557775}{7340032},\quad
 \frac{1821376705}{95158272},\quad
 \frac{43986719285}{2303721472},\quad
 \frac{2363299903271881259}{124348401185718272},
\]
all greater than 19.

For a fixed prefix let \(\lambda=\alpha h_p(b),\ \nu=\beta S_p(b),\ D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\). The penultimate-prime condition \((\lambda+\nu/D_0)L_q^2>A\) yields these exact starts:

| \(p\) | \(b\) | \(D_0\) | Greatest admissible odd integer \(q\) | Number of admissible primes \(q\) |
|---:|---:|---:|---:|---:|
| 11 | 1 | 4 | 835 | 140 |
| 13 | 1 | 4 | 219 | 41 |
| 13 | 2 | 9 | 28,941 | 3,144 |
| 17 | 1 | 4 | 111 | 22 |
| 17 | 2 | 4 | 205 | 39 |
| 17 | 3 | 4 | 353 | 64 |
| 17 | 4 | 4 | 623 | 107 |
| 17 | 5 | 4 | 1,267 | 198 |
| 17 | 6 | 4 | 4,863 | 644 |
| 17 | 7 | 6 | 16,689 | 1,922 |
| 17 | 8 | 16 | 87,955 | 8,531 |

For \(p\ge23\), \(\alpha L_p<19\), and \(\alpha L_pL_q^2>19\) bounds \(q\). If \(\alpha L_pL_q<19\), the ordered support theorem bounds \(r\) as well, giving fully fixed prime supports. If \(\alpha L_pL_q>19\), double \(E\) until \(\alpha h_p(E)h_q(E)>19\) and fix one of the first two exponents below \(E\). Mixed limiting equality cannot occur: clearing positive denominators equates an odd integer \(9437185pq\) with \(19\cdot524288(p-1)(q-1)\). For the only five positive-limit supports with this \(E>64\), use [the exact doubly frozen tail proof](v2-eighteen-near.md) instead, leaving 508 thin prefixes.

## Exact terminal procedures

Use the [fixed-support and mixed algorithms](v2-five-three-odd-prime.md), with the [affine interval and ceiling-run inverse](v2-sixteen-p17.md) in the bounded negative branch. The modular terminal screen is allowed to test composite last-base candidates as well as primes, but equality never occurs. The positive mixed branch additionally uses the following exact tail cut before its exponent loop.

For fixed prefix \(m\), set \(H=H(m),S=\sigma(m),U=U(m)\), \(v\) the next known base, \(w=v-1\), \(Y=v^f,Z=r^d\), and use the positive branch's already computed \(C=f+1\le C_+\), \(D=d+1\le D_+\). The cut is used only when \(H>Sw\). If \(r\mid2U\), handle it separately at fixed support, as in the original mixed algorithm. Otherwise clear \(w^2/Y\) in the \(v\)-factor. The \(v\)-frozen gap \(g_0\) has correction \((Sw-DH)/Y<0\), so \(g_0\ge1\) at a solution. Put
\[
 E_+=D_+H+Sw,\quad N_+=(D_+-1)Hvw C_++Svw,\quad
 R_+=2(N_++1)+1.
\]
For \(Y>2E_+\), the gap and numerator errors are below \(1/2\), hence \(g>1/2,\ N<N_++1\) and the last-gap inequality gives \(r<R_+\). Set \(Z_0=8(Hv^2C_++SwvR_+)\). If \(Z\ge Z_0\), freeze both tails; the two errors are at most \(E_+R_+^2/Y\) and \((Hv^2C_++SwvR_+)/Z\), and their frozen integer is nonzero by the [uniform last-two proof](uniform-last-two.md), since \(r\nmid2U\). If \(Z<Z_0\), retain the last factor and freeze just \(v\); its error numerator \(H H(r^d)-Sw\,\sigma(r^d)\) is positive, so the frozen integer cannot vanish, and the absolute error is at most \(2E_+ Z_0/Y\). Thus a nonexceptional solution has
\[
 Y\le\max\{2E_+,\,8E_+R_+^2,\,8E_+Z_0\}.
\]
The exact source uses this only to shorten its upper \(f\)-range, preserving all exceptional fixed support handling.

## Replay

Run [the exact certificate](verify_v2_eighteen_other.js) under Node.js 18+, with modes `lower`, `upper` and `near`. The `near` mode can alternatively be split into its five pair selectors, for instance `near 23,97`. Each mode's scope and replay totals are asserted.

| Scope | Coverage | Ordinary mixed pairs | Late pairs | Bounded ceilings | Terminal checks |
|---|---:|---:|---:|---:|---:|
| Lower | 14,852 prescribed \((p,b,q)\) | 56,534 | 768,722 | 96,412 | 25 |
| Upper regular | 2,284 fully fixed supports plus ordinary positive-limit pairs | 504,564 | 0 | 126,275 | 864 |
| Five near pairs | 508 prefixes | 813,733 | 0 | 1,842,805 | 460 |
| **Total** | Entire nonresonant scope | **1,374,831** | **768,722** | **2,065,492** | **1,349** |

The bounded intervals contain 2,903,293 admissible integer values of \(D=d+1\). The upper regular terminal checks comprise 765 fixed-support, 15 ordinary mixed and 84 bounded inverse checks; the near checks comprise 20 ordinary mixed and 440 bounded inverse checks. All are negative.
