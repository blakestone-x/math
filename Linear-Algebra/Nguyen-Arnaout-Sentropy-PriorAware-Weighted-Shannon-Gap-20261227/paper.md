# Prior-aware sentropy stability and fractional row-sum comparison

**Candidate refinements only, 27 December 2026. No current open-source conjecture resolution or independent novelty claim for ALT.**

Priority correction: Nguyen, Couch, Bansal, Morgan, Tam, Li, R. Arnaout, R. Arnaout, *Which Similarity-Sensitive Entropy (Sentropy)?*, arXiv:2511.03849v4 (March 30 2026), https://arxiv.org/pdf/2511.03849v4 . Direct latest PDF already proves original uniform Conjectures 1 and 2 using normalized positive contraction and the Araki–Lieb–Thirring inequality, in Theorem 1 and Lemma 3, pp4–5 Eqs16–22. The old v3 PDF and PMC indexed article still present them as conjectures, but must not be cited as current-open. The v4 Appendix C pp14–15 explicitly says earlier conjectures were resolved and credits Hoffman for the integer power row-sum inequality. Its Theorem 2 states only integer α≥0, which authors say reflects their intended earlier claim. Exact Hoffman paper, *Three observations on nonnegative matrices*, J. Res. NBS 71B (1967) 39–41, Theorem A (submitted/dated 1966), credits London 1966. Earlier v3 Eq24 literally stated any α≥0, https://arxiv.org/pdf/2511.03849v3 printed p18. Fractional powers of general symmetric nonnegative matrices may be undefined over reals; our counterexample uses strictly positive definite matrices, so there is no such ambiguity. The current v4 integer statement remains correct.

The weighted comparison itself is prior-derived by v4 Eq3 replicating identical types and applying the uniform theorem, followed by continuity for arbitrary positive weights. We supply the direct weighted proof to establish equality and a quantitative sharp entropy-gap refinement. No claim that this explicit refinement is absent from all literature. Current default branch repo exact ID, Vendi Leinster Cobbold, and broad title checked before this note: no matching theorem. Conventional exact weighted stability/fractional Hoffman searches yielded the source and classical integer literature, not a verified identical result; specialist catalogs not exhaustive.

## 1. Weighted Vendi vs LCR: exact equality and sharp Shannon gap

Let \(Z\) be a real symmetric PSD similarity matrix with \(Z_{ii}=1\), \(0\le Z_{ij}\le1\). Let \(p_i>0\), \(\sum p_i=1\); zero masses may simply be deleted. Write
\[
A=\operatorname{diag}(\sqrt p)Z\operatorname{diag}(\sqrt p),\quad
d_i=(Zp)_i,\quad D=\operatorname{diag}(d_i),\quad
M=D^{-1/2}AD^{-1/2}.
\]
All \(d_i\ge p_i>0\), \(A\) PSD of trace one, and \(D-A\) PSD since for every real x
\[
x^\top(D-A)x=\tfrac12\sum_{ij}p_ip_jZ_{ij}
(x_i/\sqrt{p_i}-x_j/\sqrt{p_j})^2.
\]
Thus \(0\preceq M\preceq I\). Define \(V_q=(\operatorname{tr}A^q)^{1/(1-q)}\), \(L_q=(\sum_i p_i d_i^{q-1})^{1/(1-q)}\) for positive q≠1, with their usual positive-order limits at 0,1,∞. Source LCR definition v4 Eq2, source observation replication Eq3, spectrum normalization Eq4.

Classical ALT, exactly as used in v4, gives for q>1
\[
\operatorname{tr}A^q\le \operatorname{tr}(D^q M^q)
\le \operatorname{tr}(D^q M)=\sum_i p_i d_i^{q-1},
\]
reversed for 0<q<1. Taking powers, \(V_q\ge L_q\), and by continuity also q=0,1,∞. This is a direct weighted version of prior theorem, not a new matrix inequality. To see it is already logically implied by the uniform one, for rational \(p_i=m_i/N\) repeat type i exactly \(m_i\) times. The replicated matrix divided by N is \(UAU^\top\) for an isometry U whose column i is normalized constant on its m_i coordinates. Hence its nonzero spectrum and empirical ordinariness are precisely the displayed weighted quantities. Approximate positive irrational p by rationals; rank at q=0 is constant under invertible diagonal weighting, so positive-order continuity also poses no issue there.

**Exact quantitative Shannon gap.** Alt trace inequality and \(F(1)=G(1)=1\) for \(F(q)=\operatorname{tr}A^q\), \(G(q)=\operatorname{tr}(D^q M^q)\) imply \(F'(1)\le G'(1)\), by taking right difference quotients. Spectral differentiation is valid for q>0 including zeros (the term \(0^q\) is identically zero). The product derivative and cyclic trace give
\[
\operatorname{tr}A\log A\le \sum_i p_i\log d_i+\operatorname{tr}(D M\log M).
\]
With \(0\log0=0\) and \(-t\log t\ge t(1-t)\) for \(0\le t\le1\),
\[
\boxed{\log(V_1/L_1)\ge-\operatorname{tr}(DM\log M)
 \ge\operatorname{tr}(D(M-M^2))
 =\sum_{ij}\frac{p_i p_j Z_{ij}(1-Z_{ij})}{d_j}.}
\]
Last identity uses \(M_{ij}=\sqrt{p_i p_j}Z_{ij}/\sqrt{d_i d_j}\), \(\operatorname{tr}DM=\sum p_i=1\), and \(\sum_i p_i Z_{ij}=d_j\). Thus the entropy gap controls an explicit nonnegative weighted measure of non-binary similarities.

The constant one in the last lower bound is sharp for the class. Take two equal weights and similarity matrix \(Z=\left(\begin{smallmatrix}1&s\\s&1\end{smallmatrix}\right)\), \(0<s<1\). Here \(D=(1+s)I/2\), eigenvalues of M are 1 and \(t=(1-s)/(1+s)\). ALT is equality since D scalar, and the ratio of the actual entropy gap to the displayed sum is \(-\log t/(1-t)\to1\) as s↓0. This proves sharpness at exactly the stated normalization, no claim of unattained infimum outside this class.

**Equality.** For 0<q<∞, q≠1, the second ALT comparison is strict unless every eigenvalue of M is 0 or 1: indeed D^q positive definite, and M−M^q (or reverse) nonzero PSD if any eigenvalue lies in (0,1). For q=0, \(V_0=\operatorname{rank}(A)=\operatorname{rank}(M)\), \(L_0=\sum p_i/d_i=\operatorname{tr}(M)\), so equality likewise iff M is a projection. For q=1 the quantitative gap implies equality only when each Z entry is 0 or 1. These criteria coincide: on each connected component of the positive-entry graph, the normalized nonnegative PSD matrix M has positive eigenvector \(D^{1/2}\sqrt p\) with eigenvalue 1 and is irreducible, so its eigenvalue 1 is simple by Perron–Frobenius. Hence if M a projection, each component has rank one, and Z with diagonal one and nonnegative entries is exactly an all-ones block. Conversely if Z has such a block partition, A in each block is rank one with nonzero eigenvalue equal to block mass and every d_i in the block is that mass. V and L coincide for every order. Also a zero-one PSD Z is such a partition because Gram unit vectors with inner product one are identical. This establishes the complete equality classification for all finite nonnegative orders.

At q=∞, \(V_\infty=1/\lambda_{\max}(A)\), \(L_\infty=1/\max_i d_i\). Equality is weaker: some positive-entry connected component must have every d_i equal to the global maximal d. Indeed \(d_{\max}I-A=(d_{\max}I-D)+(D-A)\) is a sum of PSD matrices. Its kernel consists of vectors supported on indices attaining dmax and satisfying \(x_i/\sqrt{p_i}=x_j/\sqrt{p_j}\) on every positive edge. A nonzero such vector exists exactly under the stated condition. Thus one must not extend the block-ones equality assertion to q=∞.

We do not claim any new negative-order result; v4 already treats uniform full rank negative q. If Z is singular, the ordinary negative-order power convention can be problematic, so this statement remains q≥0.

## 2. Literal earlier fractional Eq24: reverse range and neighboring forward ranges

Let \(S\) be real symmetric PSD, entrywise nonnegative (entry bound 1 not needed), let \(r=S\mathbf1\) and \(R=\operatorname{diag}(r)\). Delete zero rows/columns if desired; remaining r_i>0. Then \(0\preceq S\preceq R\) by the ordinary graph Laplacian identity.

For \(1<\alpha<2\), put \(\beta=2-\alpha\in(0,1)\). On the support of S (or with positive regularization) spectral calculus gives
\[
\mathbf1^\top S^\alpha\mathbf1
=r^\top S^{-\beta}r,\qquad
\sum_i r_i^\alpha=r^\top R^{-\beta}r.
\]
The function \(x^{-\beta}\) is operator monotone decreasing on strictly positive matrices; equivalently
\[
x^{-\beta}=\frac{\sin(\pi\beta)}{\pi}
\int_0^\infty \frac{t^{-\beta}}{x+t}\,dt.
\]
The first quadratic form is finite even if S singular because r belongs to its range. Since \((S+tI)^{-1}\succeq(R+tI)^{-1}\) pointwise for t>0, integrate to obtain
\[
\boxed{\mathbf1^\top S^\alpha\mathbf1\ge \sum_i r_i^\alpha
\quad(1<\alpha<2).}
\]
This is exactly the opposite of v3 Eq24's literal fractional assertion. It is strict unless r is constant on every positive-entry connected component. To see strictness, write \(K=R-S\) PSD. The quadratic form of the difference of resolvents on vector v is zero iff \(K(R+tI)^{-1}v=0\), by conjugating \(S+tI=(R+tI)^{1/2}(I-(R+tI)^{-1/2}K(R+tI)^{-1/2})(R+tI)^{1/2}\). For v=r the diagonal entries of \((R+tI)^{-1}r\) are \(r_i/(r_i+t)\), strictly increasing with r_i. The kernel of K is exactly the vectors constant on each positive-edge component. Thus if some adjacent row sums differ, the integrand difference is strictly positive for every t>0. Zero rows make no difference. In particular the strict PSD rational matrix
\[
S=\begin{pmatrix}1&1/2\\1/2&1/2\end{pmatrix}
\]
has row sums 3/2 and 1, obeys every entry bound in v3, and gives a strict counterexample simultaneously for every real \(\alpha\in(1,2)\), with no numerical calculation.

The neighboring ranges follow from the increasing operator monotone powers: for 0<α<1, \(S^\alpha\preceq R^\alpha\), hence forward inequality; for 2<α<3 apply \(S^{\alpha-2}\preceq R^{\alpha-2}\) to r to obtain forward inequality. Strict unless componentwise equal row sums follows by the same resolvent argument with the integral representation of positive powers, \(x^\gamma=(\sin\pi\gamma/\pi)\int_0^\infty t^{\gamma-1}x/(x+t)dt\) for 0<γ<1. For α=3, the difference is exactly \(r^\top K r\), with the same equality criterion. At α=1,2 equality holds for all such matrices by definitions. If row sums constant per component then \(\mathbf1\) restricted to each component is an eigenvector, and equality holds in all these ranges anyway.

No all-real assertion above α=3 is made. Hoffman (1967) establishes all integer powers already, including for non-PSD entrywise nonnegative symmetric matrices. The v4 source is correct in stating the integer result; we only disprove the literal broader wording of the superseded v3. Both weighted stability and fractional reverse are elementary consequences of classical trace/operator monotonicity facts, not claims of new fundamental inequalities or current-source errors. No new named resolution count.
