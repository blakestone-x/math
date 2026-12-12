# Antipodal bounds for several covering multiplicities

**Question.** Can one strengthen the Krotov–Potapov table at multiplicities three and four using only a quadratic inequality on the antipodal ball operator? Yes. The following are proposed lower bounds, each for distinct binary words and closed balls. The twofold column is included for comparison with the [sharper polynomial certificates](proof.md). This particular certificate can be weaker than other certificates for the same lengths.

| Length | Twofold | Threefold | Fourfold |
|---:|---:|---:|---:|
| 8 | — | — | 119 |
| 10 | 195 | 295 | 385 |
| 12 | 652 | — | 1292 |
| 14 | 2251 | 3392 | 4466 |
| 16 | 7898 | — | 15694 |
| 18 | 28217 | 42449 | 56085 |
| 20 | 101757 | — | 202430 |

Write \(N=2^n\), \(B=I+A_1\) for the closed unit ball operator and \(P\) for translation by the all-ones word. For an indicator \(f\) of mass \(m\), set \(g=Bf-u\mathbf1\ge0\), \(E=(n+1)m-uN\) and \(S=\sum g^2\). Assume even \(n\) and \(2\le u<n\). Put \(\sigma=1\) for \(n=2\bmod4\) and \(-1\) otherwise.

The commuting symmetric product \(PB\) has Walsh eigenvalues \(x_j=(-1)^j(n+1-2j)\), because complementing a word changes a weight-\(j\) character by \((-1)^j\). They all equal \(-\sigma\) modulo four. Thus \((x_j+\sigma)(x_j-3\sigma)\ge0\). At weight zero retain the full slack \(c=(n+1)^2-3-2\sigma(n+1)\). Since \(0\le f^TPg\le E\), applying this inequality to \(f\) gives
\[
 S\ge L=(3+2\sigma u)m-2\mathbf1_{\sigma=-1}E -2uE-u^2N+c m^2/N.
\]
The upper estimate on the mixed product is essential when the sign is negative.

For a second inequality, let \(O\) be the set of vertices with odd excess. The identity \(B^2=I\pmod 2\) follows from counting intersections. Thus \(B\mathbf1_O=f-u\mathbf1\pmod2\). For even \(u\), each codeword sees an odd site. For odd \(u\), each *noncodeword* sees an odd site. Such a site with excess \(t\) sees \(u+t\) codewords and \(n+1-u-t\) noncodewords. Therefore \(\sum_x w(g(x))\le H\), with
\[
\begin{array}{c|cc}
 &w(t)& H\\\hline
u\text{ even}&(u+1)t-(t\bmod2)(u+t)&(u+1)E-m\\
u\text{ odd}&(n-u)t-(t\bmod2)(n+1-u-t)&(n-u)E-(N-m).
\end{array}
\]
The costs vanish at 0 and 1, and are strictly positive for \(2\le t\le n+1-u\). In particular \(H\ge0\). Set \(D(0)=0\), then take \(D(h)\) to be the maximum of \(D(h-1)\) and all \(D(h-w(t))+t(t-1)\) for these latter values with \(w(t)\le h\). Induction on the budget proves \(S\le U=E+D(H)\) by removing one site at a time. No constraint on the number of sites is required for this upper bound.

For each entry, take \(m\) one less than displayed. The attached checks.txt gives the exact positive integer \(N(L-U)\) and the ingredients. Reproduce with python3 exact.py using only integer arithmetic. Smaller coverings can be padded to size \(m\). This proves the table.

**An infinite family.** Write \(p=m/N\), \(e=E/N\). A weaker, closed-form upper bound for \(S/N\) is \(e+(n+1-u)H/(uN)\) for even \(u\) and \(e+H/N\) for odd \(u\). These follow by bounding each bonus by the corresponding multiple of its cost. For \(n=2\bmod4\), evaluate the lower bound minus this upper bound at the unrounded Theorem 6(c) density \(p=[(n+1)u+(u\bmod2)]/[n(n+2)]\). The differences simplify to
\[
\frac{(n-u)(n+1)(n+2u)}{n^2(n+2)}\quad (u\text{ even}),\qquad
\frac{2(n-u-1)(nu+u+1)}{n^2(n+2)}\quad (u\text{ odd}).
\]
Hence strict improvement before rounding for \(2\le u\le n-2\). For \(4\mid n\) and even \(u\), at the Theorem 6(a) density \(u(n+3)/(n(n+4))\) the difference is \((n^2-nu+n-3u)/(n(n+4))>0\) in this range. For each fixed even multiplicity the density difference in the inequalities tends to one, and for fixed odd multiplicity on the first progression it is asymptotic to \(2u/n\). The derivative in density is \(O_u(n^2)\) on [0,1], so rounding preserves strict improvement for all sufficiently large lengths in these families. This argument uses Theorem 6 to exclude smaller densities.

**Sources.** [Krotov and Potapov, §IV.B, Theorem 6 and table, p. 8](https://arxiv.org/pdf/1902.00023#page=8) give 291 and 3365 for threefold at 10 and 14, and 118, 376, 1280, 4389 and 15565 for fourfold at 8 through 16. The parity idea in [Yang's twofold draft](https://github.com/SeverinVisionary/oeis-a004045/blob/main/PAPER.md) motivates the odd-site argument. These are comparisons with specific sources. Absolute priority is unconfirmed.
