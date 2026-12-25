# Exact heavy-tail perimeter variance for degenerate planar random walks

**Private review candidate, December 25, 2026.** The theorem below is an all-sequence asymptotic for the space-time convex hull, not just a power-law upper/lower order. Its proof awaits independent audits. Priority is provisional. The previously published counterexample to the blanket logarithmic variance conjecture is credited explicitly.

## 1. Statement and prior

Let \(\xi_1,\xi_2,\ldots\) be iid real variables, \(E\xi_1=0\), and put \(S_j=\sum_{i=1}^j\xi_i\), \(S_0=0\). Write \(K_n=\operatorname{conv}\{(j,S_j):0\le j\le n\}\) and \(P_n=\operatorname{per}(K_n)\), where the perimeter of a segment is twice its length. Suppose
\[
p(x):=\Pr(|\xi_1|>x)=x^{-\alpha}\ell(x),\qquad 2<\alpha<3,
\]
with positive slowly varying \(\ell\) at infinity. In particular \(E\xi_1^2<\infty\). No assumption of symmetry, continuity, or a limiting ratio between the positive and negative tails is imposed.

**Theorem.** Along every integer sequence \(n\to\infty\),
\[
\operatorname{Var}P_n \sim C_\alpha n^3p(n),
\qquad
C_\alpha=\alpha\int_0^1\int_0^\infty
\left(\sqrt{t^2+x^2}+\sqrt{(1-t)^2+x^2}-1\right)^2
x^{-\alpha-1}\,dx\,dt.
\]
The constant is finite, strictly positive, and depends only on \(\alpha\). Thus \(\operatorname{Var}P_n/\log n\to\infty\) throughout this regular-variation regime.

Alsmeyer, Kabluchko, Marynych and Vysotsky (AKMV), *How long is the convex minorant of a one-dimensional random walk?*, Electronic Journal of Probability 25 (2020), paper 105, arXiv:1909.12322v2, Remark 1.4, Theorem 1.5 and Corollary 1.6, establish logarithmic-order variance for each hull boundary under a finite third moment; for heavy tails they give a lower bound on a single boundary (their equation (8)), but only an upper bound on the full perimeter. They identify controlling the covariance of the two boundaries as an obstacle. Akopyan and Vysotsky, *Large deviations of convex hulls of planar random walks and Brownian motions*, Annales Henri Lebesgue 4 (2021), DOI 10.5802/ahl.100, Introduction, also discuss this missing superlogarithmic result. McRedmond and Wade's *The convex hull of a planar random walk: perimeter, diameter, and shape*, arXiv:1803.08293, Conjecture 1.13, is the broader logarithmic variance question with drift orthogonal to the centered increment line.

A direct contemporary prior exists: Zixuan He, *A power-law failure of logarithmic perimeter variance*, WRS-P003073-v1 (Dec 4, 2026), DOI 10.5281/zenodo.24805527, https://worldresearchstate.com/research/papers/WRS-P003073/v/1/, already disproves the McRedmond–Wade conjecture and obtains order \(n^{3-\alpha}\) for symmetric Pareto increments by a single-jump lower bound and the convex-minorant cycle upper bound. We do **not** claim the disproof, power-law order for that example, or all aspects of the one-big-jump mechanism as new. The candidate contribution is the exact leading constant for every two-sided absolute regularly varying tail with arbitrary asymmetry and slowly varying factor; the proof tracks both hull boundaries jointly. Direct WRS prior screen identified the preceding related result, inspected by a separate literature reviewer. Indexed queries for the exact coefficient and the heavy-tail degenerate perimeter variance also did not identify an exact match. This is not a guarantee of priority. The finite-third-moment joint fluctuations and the borderline index 3 are not claimed here.

## 2. Preliminary geometry and mean

Let \(D_n=P_n-2n\). Every hull contains its endpoint segment, so \(D_n\ge0\). By inclusion in the rectangle of width \(n\) and height \(\max S_j-\min S_j\), monotonicity of perimeter gives
\[
0\le D_n\le2(\max_j S_j-\min_j S_j)\le4\max_j|S_j|.
\tag{1}
\]
Both monotonicity and Lipschitz continuity
\[
|\operatorname{per}(A)-\operatorname{per}(B)|\le2\pi d_H(A,B)
\tag{2}
\]
for planar compact convex sets follow from the support-function integral over the direction circle, including segments.

The lower and upper hull boundaries are respectively the graph minorant and majorant, and their lengths \(L_n^-,L_n^+\) obey \(P_n=L_n^-+L_n^+\). For centered increments of variance \(\sigma^2\), AKMV's cycle representation (their Eq. (12), credited to Abramson et al.) identifies the law of \(L_n^--n\) with the sum, over cycles of an independent uniform permutation of \(n\) labels, of independent marks with length-\(j\) law
\[
Y_j=\sqrt{j^2+S_j^2}-j.
\tag{3}
\]
Independence of marks is conditional on the cycle partition, by disjoint iid increment groups. AKMV Eq. (1) gives the same distribution for the other boundary; equivalently reflect the increment law in the representation, which leaves the squares unchanged. As \(E Y_j\le E S_j^2/(2j)=\sigma^2/2\) and the expected number of \(j\)-cycles is \(1/j\),
\[
E D_n\le \sigma^2 H_n=O(\log n).
\tag{4}
\]
Since \(n^3p(n)=n^{3-\alpha}\ell(n)\) grows faster than every fixed logarithmic power, \((E D_n)^2=o(n^3p(n))\). It suffices to determine \(E D_n^2\).

## 3. A uniform small-jump bound

**Lemma.** For any centered iid increments \(X\) with variance at most \(V\) and finite \(E|X|^3\), the full perimeter excess satisfies, with an absolute constant \(C\) independent of the law and of \(n\),
\[
E(P_n-2n)^2\le C\left[V^2(1+\log n)^2+E|X|^3\right].
\tag{5}
\]
In particular the bound applies to a triangular array of centered truncation laws with uniformly bounded variance.

Fix \(j\). Split each increment at \(|X|\le j\) and center each part, so the sum of \(j\) increments has the decomposition \(A_j+B_j\), where \(A_j\) sums \(j\) iid centered small parts and \(B_j\) sums \(j\) iid centered large parts. The two sums need not be independent. For \(F_j(s)=\sqrt{j^2+s^2}-j\), \(|F_j(s)-F_j(t)|\le |s-t|\) and \(F_j(s)\le s^2/(2j)\). Consequently
\[
E Y_j^2\le \frac{E A_j^4}{2j^2}+2E B_j^2.
\]
The fourth moment of a centered sum is the sum of fourth moments plus six times the sum of pairwise products of variances. Using \(E|Z-EZ|^4\le16 E|Z|^4\) and the variance bound gives
\[
E Y_j^2\le C\left(V^2+j^{-1}E[X^4\mathbf1_{\{|X|\le j\}}]+ jE[X^2\mathbf1_{\{|X|>j\}}]\right).
\]
Tonelli and an elementary reciprocal-square tail estimate imply
\[
\sum_{j=1}^n j^{-2}E[X^4\mathbf1_{\{|X|\le j\}}]
\le C E|X|^3,\quad
\sum_{j=1}^n E[X^2\mathbf1_{\{|X|>j\}}]\le E|X|^3.
\]
For the first inequality, on \(|X|<1\) use \(|X|^4\le |X|^3\); otherwise sum from \(j\ge\lceil |X|\rceil\). For the second, the number of integers \(1\le j<|X|\) is at most \(|X|\).

To pass from marks to the second moment, let \(C_j\) denote the permutation cycle count. Counting ordered distinct cycles shows \(E C_j=1/j\) and
\[
E[C_i(C_j-\mathbf1_{\{i=j\}})]\le (ij)^{-1};
\]
indeed the latter equals \((ij)^{-1}\) when \(i+j\le n\), and is zero otherwise. One can count each chosen ordered disjoint pair of label subsets and cyclic orders, then allow an arbitrary permutation of the complement. By conditional mark independence and nonnegativity, the second moment of the cycle sum is at most
\[
\sum_{j=1}^n \frac{E Y_j^2}{j}
+\left(\sum_{j=1}^n\frac{E Y_j}{j}\right)^2.
\]
The first term is bounded by \(C(V^2H_n+E|X|^3)\), and the second by \(V^2H_n^2/4\). Apply this to either boundary separately, then use \((a+b)^2\le2(a^2+b^2)\). No joint independence or covariance estimate is needed for this uniform upper bound. This proves (5).

## 4. Single large jump: exact limiting contribution

Fix \(\varepsilon>0\), and put \(b=\varepsilon n\), \(q_b=p(b)\), \(N_b=\sum_{i=1}^n \mathbf1_{\{|\xi_i|>b\}}\). At fixed \(\varepsilon\), regular variation with \(\alpha>2\) gives
\[
nq_b\to0,\quad E[|\xi_1|\mathbf1_{\{|\xi_1|>b\}}]=O_\varepsilon(np(n)),\quad
E[\xi_1^2\mathbf1_{\{|\xi_1|>b\}}]=O_\varepsilon(n^2p(n)).
\tag{6}
\]
These follow by integrating the tail (Karamata), with the boundary term included. For the law conditioned on \(|\xi_1|\le b\), denote the mean by \(\mu_b\); since \(E\xi_1=0\),
\[
|\mu_b|\le \frac{E[|\xi_1|\mathbf1_{\{|\xi_1|>b\}}]}{1-q_b}=O_\varepsilon(np(n)).
\tag{7}
\]
Its variance is uniformly bounded, and its centered partial sums have maximal expected square \(O(n)\) by Doob's inequality.

On \(N_b=1\) with the big jump at index \(i\), the \(n-1\) other increments are independent draws from the small conditional law, independent of the large draw. Fix the value \(z\) of that large draw. The scaled graph \((j/n,S_j/n)\) differs, uniformly in \(j\), by the small-increment partial sums divided by \(n\) from the path that has just the jump \(z/n\) at step \(i\). The expected square of the maximum difference is at most \(C/n+C\mu_b^2\), uniformly in \(i,z\). Taking convex hulls does not increase the Hausdorff distance between sets of corresponding vertices.

The single-jump hull is generated by its four endpoints
\[
(0,0),((i-1)/n,0),(i/n,z/n),(1,z/n).
\]
Replacing its second endpoint's first coordinate by \(t=i/n\) changes Hausdorff distance by at most \(1/n\). The resulting polygon has perimeter
\(1+\sqrt{t^2+x^2}+\sqrt{(1-t)^2+x^2}\), where \(x=|z|/n\). This formula holds at \(t=0,1\) by continuity even when vertices coincide. Set
\[
g(t,x)=\sqrt{t^2+x^2}+\sqrt{(1-t)^2+x^2}-1\ge0.
\]
By (2), on the conditional event the expected square difference between \(D_n/n\) and \(g(i/n,|z|/n)\) is \(O(n^{-1}+\mu_b^2)\), uniformly in \(i,z\). Furthermore \(g(t,x)\le2x\). The large conditional law \(X_n=|\xi_1|/n\mid |\xi_1|>\varepsilon n\) has uniformly bounded second moment, by (6) and \(q_b/p(n)\to\varepsilon^{-\alpha}\). Cauchy–Schwarz therefore yields
\[
\sup_i\left|E[(D_n/n)^2\mid N_b=1,\text{index }i]
-E[g(i/n,X_n)^2]\right|=o(1).
\tag{8}
\]
By independence and identical jump probabilities, the conditional index is uniform; also \(\Pr(N_b=1)=nq_b(1-q_b)^{n-1}\). The law of \(X_n\) converges weakly to the Pareto law on \([\varepsilon,\infty)\) with survival \((x/\varepsilon)^{-\alpha}\). Its squared variables are uniformly integrable: for \(R\ge\varepsilon\) the conditional second-moment tail is bounded by \(C_\varepsilon R^{2-\alpha+\eta}\) for any fixed \(0<\eta<\alpha-2\), uniformly all sufficiently large \(n\), by Potter bounds and tail integration. One may independently choose the uniform index \(I_n\) so that \(I_n/n\Rightarrow U[0,1]\). The function \(g^2\) is continuous and bounded by \(4x^2\); weak convergence plus this uniform integrability gives
\[
\lim_{n\to\infty}\frac{E[D_n^2\mathbf1_{\{N_b=1\}}]}{n^3p(n)}
=\alpha\int_0^1\int_\varepsilon^\infty g(t,x)^2x^{-\alpha-1}\,dx\,dt.
\tag{9}
\]
No signed-tail limit enters, because the ideal single-jump perimeter depends on the absolute jump.

## 5. Two or more large jumps are negligible

For any realization of the big-index set and large values, the remaining increments are independent draws from the small conditional law. Their partial sums, taken in chronological order with zeros at large indices, have expected squared maximum at most \(C(n+n^2\mu_b^2)\), uniformly in this conditioning. Thus by (1) the excess squared restricted to \(N_b\ge2\) is bounded in expectation by a constant times
\[
(n+n^2\mu_b^2)\Pr(N_b\ge2)
+E\left[\left(\sum_i|\xi_i|\mathbf1_{\{|\xi_i|>b\}}\right)^2\mathbf1_{\{N_b\ge2\}}\right].
\]
The first probability is at most \(n^2q_b^2/2\). For the second expectation, expanding the square gives exactly
\[
nE[\xi_1^2\mathbf1_{\{|\xi_1|>b\}}]\,[1-(1-q_b)^{n-1}]
+n(n-1)\big(E[|\xi_1|\mathbf1_{\{|\xi_1|>b\}}]\big)^2.
\]
The off-diagonal term already forces at least two jumps. By (6)–(7) this entire contribution is \(O_\varepsilon(n^4p(n)^2)+O_\varepsilon(n^3p(n)^2+n^6p(n)^4)\), which divided by \(n^3p(n)\) tends to zero since \(np(n)\to0\). Therefore
\[
E[D_n^2\mathbf1_{\{N_b\ge2\}}]=o_\varepsilon(n^3p(n)).
\tag{10}
\]

## 6. The residual no-big-jump event

Conditioning on \(N_b=0\), all increments are iid with the small conditional law. Couple these increments with their centered versions by subtracting \(\mu_b\) from each. The graph vertices change vertically by at most \(n|\mu_b|\); by (2), the perimeter difference is at most \(2\pi n|\mu_b|\). Its square \(O(n^2\mu_b^2)=O_\varepsilon(n^4p(n)^2)\) is negligible on the target scale.

The centered conditional law has uniformly bounded variance, and its third absolute moment is at most
\[
4\frac{E[|\xi_1|^3\mathbf1_{\{|\xi_1|\le b\}}]}{1-q_b}+4|\mu_b|^3.
\]
By (5) and the square triangle bound,
\[
E[D_n^2\mathbf1_{\{N_b=0\}}]
\le C\left((1+\log n)^2+ E[|\xi_1|^3\mathbf1_{\{|\xi_1|\le \varepsilon n\}}]/(1-q_b)+|\mu_b|^3+n^2\mu_b^2\right).
\]
Here \(C\) can be chosen uniformly in fixed \(\varepsilon\) and all sufficiently large \(n\) (since eventually \(1-q_b\ge1/2\) and the conditional variance is bounded by twice the original second moment).

Karamata gives
\[
E[|\xi_1|^3\mathbf1_{\{|\xi_1|\le b\}}]\sim\frac{\alpha}{3-\alpha}b^3p(b);
\]
to see the coefficient, integrate \(3\int_0^b t^2p(t)\,dt-b^3p(b)\), valid even with atoms at \(b\). For fixed \(\varepsilon>0\), \(b^3p(b)/(n^3p(n))\to\varepsilon^{3-\alpha}\). Thus
\[
\limsup_{n\to\infty}\frac{E[D_n^2\mathbf1_{\{N_b=0\}}]}{n^3p(n)}
\le C_\alpha'\varepsilon^{3-\alpha}
\tag{11}
\]
with constant independent of \(\varepsilon\). The limit \(n\to\infty\) is taken first; no uniform Karamata claim over moving \(\varepsilon\) is used.

## 7. Integrability and completion

Write \(h_t(x)=\sqrt{t^2+x^2}-t\), with \(h_0(x)=x\). Then \(g(t,x)=h_t(x)+h_{1-t}(x)\), and
\[
0\le h_t(x)\le\min(x,x^2/(2t))\quad (t>0).
\]
For \(0<x\le1\), split the \(t\)-integral at \(t=x\) to obtain
\[
\int_0^1 g(t,x)^2\,dt\le4\int_0^1 h_t(x)^2\,dt
\le4\left(x^3+\frac{x^4}{4}\int_x^1t^{-2}\,dt\right)\le5x^3.
\]
For \(x\ge1\), \(g\le2x\). The weighted double integral defining \(C_\alpha\) is finite by \(\alpha<3\) at zero and \(\alpha>2\) at infinity, and strictly positive because \(g(t,x)>0\) at every \(x>0\).

For each \(\varepsilon>0\), decompose \(E D_n^2\) by \(N_b=0,1,\ge2\). Equations (9)–(11) bound the liminf by the integral restricted to \(x\ge\varepsilon\), and the limsup by that integral plus \(C_\alpha'\varepsilon^{3-\alpha}\). Let \(\varepsilon\downarrow0\), obtaining \(E D_n^2\sim C_\alpha n^3p(n)\). Finally \(\operatorname{Var}P_n=\operatorname{Var}D_n\) and (4) makes the squared mean negligible. This proves the theorem.

## 8. Interpretation and limits

At typical fluctuation scale, a drift-orthogonal finite-variance walk can have minorant fluctuations on a logarithmic scale. Its full perimeter variance, however, is determined in this regime by exceptionally large vertical jumps with height comparable to the horizontal extent. The jump's uniform location and exact quadrilateral perimeter determine the leading constant. The theorem does not establish a joint central limit theorem for both hull boundaries; it cannot be read as an assertion that variance-scale normalization produces Gaussian or even nondegenerate weak limits.

The proof uses classical regular variation, cycle decomposition for individual hull boundaries, and elementary geometric stability. The novelty under review is the joint-perimeter exact rare-event coefficient and its full regularly varying scope, not those constituent tools. No external peer review or formal proof replay is claimed.
