# Dyadic exponent twenty-two: adaptive reduction at resonant prime 23

**Theorem.** If \(4194304\cdot23^bq^cr^d\) belongs to [A245212](https://oeis.org/A245212) for distinct odd primes \(23<q<r\), \(b,c,d\ge1\), then \(b\le134\) and \((b,q)\) belongs to one of exactly 17,300 generated supports: 9,842 positive-gap and 7,458 bounded negative-gap cases. There is no negative late branch to replay. The reductions in this note do not test any \(c,d,r\).

Use \(A=p=23\), \(t=2^{23}=8388608\), \(G=22t+1=184549377,\ J=t-1=8388607,\ U(2^{22})=96468992\). The dyadic factor in the original integer is \(4194304=2^{22}\), not \(t\). The [linear-log resonant bound](resonant-linear-bound.md) gives \(23^b<2^{4025}\). Exact comparison \(23^{889}<2^{4025}<23^{890}\) bounds \(b\le889\). With \(B=b+1\le890<t/2\), the [resonance lemma](resonant-p-a.md) gives \(D_0=4,\ q\le396B\). Put
\[
 P=H(2^{22}23^b),\quad S=\sigma(2^{22}23^b),\quad M=2U(2^{22}23^b),\quad \Delta=M-P .
\]
The checker computes the exact integer \(q\)-cap from \((4P+S)q^2>4M(q-1)^2\), checks \(S<4\Delta\), and verifies that \(\Delta q=M\) never occurs at an admitted prime. The smallest available \(q\) is 29.

## Baseline and residue-scaled freezes

Apply the [earlier row-wise bit envelope](v2-sixteen-p17-adaptive.md) with \(G<2^{28},J<2^{23},w,p<2^5,p^2<2^{10}\), and minimum base 29. The proof bounds the last two exponent factors in the positive, bounded-negative and late-negative envelopes and uses the nonzero frozen last gap and discrepancy estimates to compare their tails with the exact powers. It excludes 735 whole rows. The 154 not excluded at that stage are \(1,\dots,152,154,160\). Support-wise application excludes 22,286 more pairs, leaving 70,388 with maximum \(b=151\).

Next apply the [a18 branchwise residue-scaled comparison](v2-eighteen-p19-adaptive.md) with the actual constants \(p=23,G,J\) above. Every frozen identity that includes the first prime is a nonzero multiple of 23 at a solution. Consequently the omitted discrepancy need only be below 23, not below 1. The coarse old branch counts after this refinement are 9,842 positive, 7,481 bounded-negative-only, 5,534 late-negative-only and 4,793 both-negative; the union contains 27,650 supports with \(b\le134\). The residue-scaled theorem also gives the explicit tight tail thresholds and does not assume an asymptotic estimate.

## New lifted ceiling and exact startup exclusion

The [lifted ceiling theorem](resonant-lifted-ceiling.md) proves that every admissible prefix has the uniform \(P/S\ge43\), \(0.99\le\Delta/S\le1.01\), and \(q-1<3P/S\). In the negative branch define
\[
 u=q\left[4P(q-1)+(S(q-1)-2P)_+\right],\qquad v=4M(q-1)^2 .
\]
Write \(\widehat\gamma=u/v\). The theorem gives \(u<v\), the necessary strict comparison \(u(q+2)>v(q+1)\), and the exact inclusive ceiling \(r\le\lfloor v/(v-u)\rfloor\). This ceiling is at most the old twice-gap ceiling, so no late branch remains. In particular supports with high slope \(q-1>2P/S\) are impossible whenever \(4(P+S)(S-\Delta)\le S^2\). The checker verifies that this last integer inequality holds at precisely \(1\le b\le308\) in its finite initial domain, covering every final \(b\).

The lifted test excludes an additional 10,350 supports; 10,327 of these are high-slope. The old 9,842 positive branches survive unchanged, and 7,458 negative branches survive with explicit bounded \(r\). The new last-base bound can also feed back into the same residue-scaled bounded-tail cutoff; it happens not to remove any additional support after the lifted startup test in this instance. The remaining first-exponent rows are \(1,\ldots,134\) except \(127,132,133\). The [standalone exact checker](verify_v2_twentytwo_p23_adaptive.js) takes no arguments and asserts all these counts.
