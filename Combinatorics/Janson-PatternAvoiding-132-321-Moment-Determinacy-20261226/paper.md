# exact Stieltjes moment threshold for every 132- and 321-avoiding pattern limit

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed. Priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 672c792c3add122760db40fbdb19219e5b57991aefa57cf17c732e7cdf3f29fc.

2026-12-26. Two independently assigned cold mathematical audits passed. The general argument below is an elementary Gaussian-line tail SUBMEASURE estimate. In particular it does not assume existence or smoothness of a density for the whole law. This is stronger than a moment-growth observation, which alone cannot establish indeterminacy.

## 1. Primary question and existing work

Svante Janson, *Patterns in random permutations avoiding the pattern 132*, Combinatorics, Probability and Computing 26 (2017), 24–51, DOI 10.1017/S0963548316000171, https://arxiv.org/abs/1401.5679 and https://arxiv.org/pdf/1401.5679. Primary PDF checked directly: Theorem 7.5, Eqs. (7.11)–(7.16), printed pp.24–26, Example 7.8 pp.27–28 and Remark 8.1 p.29. For each fixed pattern σ avoiding 132, the correctly rescaled occurrence count has limit Λσ=Ψσ(e), with e the normalized Brownian excursion, and every mixed moment converges. Example 7.8 asks whether the power integrals \(Z_p=\int_0^1 e(t)^pdt\), whose Stieltjes Carleman sum converges for integer p≥5, are actually moment indeterminate. Remark 8.1 expresses the broader belief that the limit variables in general need not be determined by moments. The paper deliberately proves distributional convergence and moment convergence separately. The exact answer below includes every pattern, not only monotone patterns.

The other primary source is Janson, *Patterns in random permutations avoiding the pattern 321*, Random Structures & Algorithms (2019), DOI 10.1002/rsa.20806, https://arxiv.org/abs/1709.08427 and https://arxiv.org/pdf/1709.08427. Theorem 1.2, Eq. (1.10), printed p.3 (also Subsection 2.4, Eq. (2.6), p.7), proves the limiting excursion functional and all mixed moments for every 321-avoiding pattern. We apply the same exact criterion to this entire family. We do NOT claim a new limit-distribution theorem, nor the other problem about polytope volumes in its Problem 3.2.

Important prior: P. Hörfelt, *The moment problem for some Wiener functionals: corrections to previous proofs (with an appendix by H. L. Pedersen)*, J. Appl. Prob. 42 (2005), 851–860, DOI 10.1239/jap/1127322032, direct publisher PDF https://www.cambridge.org/core/services/aop-cambridge-core/content/view/7DACBC49C9AF30F7CF3B12C60214EA61/S0021900200000826a.pdf/div-class-title-the-moment-problem-for-some-wiener-functionals-corrections-to-previous-proofs-with-an-appendix-by-h-l-pedersen-div.pdf . Theorem 1 assumes the increasing transform ψ∘Φ is **both globally Lipschitz and convex** on Wiener path space, with an explicit weighted integral condition on ψ, and implies indeterminacy. Its power integral example, and indeed the theorem itself applied to a linear Brownian-bridge transformation followed by a vector-valued L^p norm, already gives indeterminacy of \(Z_p\) for p>4. Thus the monotone power-integral question alone was derivable from prior, and must not be presented as a first resolution. The contribution below is an exact criterion for homogeneous locally Lipschitz Gaussian functionals, without convexity or globally Lipschitz root, and the resulting complete individual-pattern classification including nonconvex excursion functionals. The explicit vanishing-moment generalized-gamma perturbations are classical Stieltjes-class constructions, not claimed new. Carleman's condition is classical and credited. Hörfelt also contains a printed reversed inequality for the classic Gaussian absolute-power statement in the introductory paragraph; the actual threshold and its power-integral theorem are as used here.

Conventional direct search on 2026-12-26 for author/source ID, Brownian excursion moment indeterminacy, nonconvex homogeneous Gaussian moment determinacy, and the exact source questions found the preceding prior and no directly matching all-pattern classification. Indexed TrueTuring/LeftToSolve/aiXiv/WRS searches using the source ID and moment question did not show a match. Complete independent external priority is unverified. Current repository exact connector searches for 1401.5679, 1709.08427 and the pattern moment-indeterminacy terms gave no file results. No public edits.

## 2. Statements

A Stieltjes law is determinate if among probability measures on [0,∞) all its nonnegative integer moments determine it uniquely. This is the notion relevant to the positive occurrence-count limits.

**Gaussian functional theorem.** Let X be a centered Gaussian random element in a separable real Banach space E, with support all of E (otherwise restrict to its closed linear support). Let F:E→[0,∞) be nonzero, positively homogeneous of degree d>0, and Lipschitz on every norm ball, with a finite constant depending on the ball. Then the law of F(X) has all moments and is Stieltjes determinate iff d≤4. More precisely, it has a dominated positive submeasure with density
\[
c x^{-(d-1)/d}\exp(-C x^{2/d})\,{\bf 1}_{[R,\infty)}(x)
\tag{1}
\]
for some c,C,R>0. For d>4 it admits an explicit nonzero signed perturbation with all polynomial moments zero, dominated in total variation by its law. The conclusion does not require the law itself to be absolutely continuous. The assumption Lipschitz on every norm ball is deliberate; no result for arbitrary measurable homogeneous functionals is asserted.

**132-avoiding pattern classification.** For any fixed \(\sigma\in S_k(132)\), let
\[
D(\sigma)=1+\#\{i< k:\sigma_i>\sigma_{i+1}\},\quad
d=k-D(\sigma)=\#\{i<k:\sigma_i<\sigma_{i+1}\}.
\]
Use the source normalization \(n^{-(k+D(\sigma))/2}\). Its limit Λσ is Stieltjes determinate iff d≤4. In particular every individual limit with at least five ascents is indeterminate, and every one with at most four ascents is determinate. The decreasing pattern (d=0) has constant limit 1/k! and is determinate. Patterns not avoiding 132 have identically zero counts and are trivial separately.

**321-avoiding pattern classification.** For any fixed \(\sigma\in S_m(321)\), let ℓ be its number of nonempty indecomposable direct-sum blocks, as in the source, with lengths \(m_1,\ldots,m_\ell\). Use normalization \(n^{-(m+\ell)/2}\). Its limit Wσ is Stieltjes determinate iff \(d=m-\ell\le4\); indeterminate iff \(m-\ell\ge5\). For the identity permutation d=0 and limit 1/m!. Patterns containing 321 have zero counts separately. By the elementary permutation symmetries these statements also transfer to the other length-three avoidance classes.

**Power integrals.** \(Z_p=\int_0^1 e(t)^pdt\) is Stieltjes determinate for \(0<p\le4\) and indeterminate for \(p>4\); for p=0 it equals 1. For p≥1 the indeterminacy conclusion here is explicitly prior-derived from Hörfelt as well as from our theorem. For p<1 use Gaussian moment upper bound directly (no Lipschitz assertion at zero).

No assertion here that individual indeterminacy implies indeterminacy of every mixed/joint family is made. In particular one variable may be a power of another determinate variable; a joint law may encode information absent from a marginal moment problem. All statements concern the actual individual limiting laws or the specified general scalar functional. Nor is the complement of the Stieltjes threshold automatically a statement about Hamburger determinacy allowing arbitrary signed-axis support.

## 3. Gaussian functional theorem: proof

### 3.1. A useful one-dimensional Gaussian direction

For a centered Gaussian Radon law on a separable Banach space, write \(\mathcal H\subseteq E\) for its Cameron–Martin space. The support is the norm closure of \(\mathcal H\). Given full support and F continuous nonzero, choose \(h\in\mathcal H\) with F(h)>0. Normalize h to Cameron–Martin norm one by positive scaling. The Gaussian isonormal coordinate of h gives a standard normal real variable Z, such that
\[
X=Zh+Y,\qquad Z\perp Y
\tag{2}
\]
where Y is a centered Gaussian E-valued random element. For clarity, this is the usual Gaussian coordinate decomposition: for any \(\ell\in E^*\), \({\rm Cov}(\ell(X),Z)=\ell(h)\); hence every \(\ell(Y)\) is uncorrelated with Z and jointly Gaussian with it. Separability gives the independence of Y and Z using countably many separating linear functionals. The coordinate can equivalently be constructed from the L² closure of the linear Gaussian functionals of X. Choose M>0 with \(\Pr(\|Y\|\le M)>0\). No small-ball estimate is necessary; a sufficiently large M gives this by finiteness of the norm.

For the specific Brownian excursion applications one may avoid abstract Gaussian support facts. Put \(B=(b_1,b_2,b_3)\) for three independent standard Brownian bridges, regarded as an element of the continuous vector-valued endpoint-zero path space with sup norm. The Cameron–Martin space is the dense class of absolutely continuous endpoint-zero paths with square integrable derivative. Given such h with \(\sum_i\int|h_i'|^2=1\), realize \(b_i(t)=W_i(t)-tW_i(1)\) using independent Brownian motions and set \(Z=\sum_i\int_0^1h_i'(t)dW_i(t)\). It has variance 1; the bridge covariance with it is \(h_i(t)-t(h_i(1)-h_i(0))=h_i(t)\), exactly. This verifies (2) directly for the source laws.

### 3.2. Moment upper bound and determinacy

By homogeneity and the Lipschitz constant on the unit ball, \(F(0)=0\) and
\[
0\le F(x)\le K\|x\|^d.
\tag{3}
\]
Fernique's Gaussian norm theorem gives \(\mathbb E e^{a\|X\|^2}<\infty\) for some a>0. (For three Brownian bridges the ordinary Brownian maximum bound gives the same conclusion directly.) Using \(s^r\le(r/(2ae))^{r/2}e^{as^2}\), for all positive integers m,
\[
\mathbb E F(X)^m \le K^m C_0 (dm/(2ae))^{dm/2}.
\]
Each moment is finite and the Stieltjes Carleman sum satisfies
\[
\sum_{m\ge1}(\mathbb EF(X)^m)^{-1/(2m)}
\ \ge c_0\sum_{m\ge1}m^{-d/4}.
\]
It diverges when d≤4, including equality (harmonic series). Carleman's criterion gives determinacy. We will not infer indeterminacy merely from the failure of this sum beyond d=4.

### 3.3. Dominating the WHOLE far tail by a positive density

Set \(\eta=F(h)>0\). From continuity at h there is δ>0 such that \(F(h+w)\ge\eta/2\) whenever \(\|w\|\le\delta\). For all y with \(\|y\|\le M\) and every \(a\ge M/\delta\), homogeneity gives
\[
F(ah+y)=a^d F(h+y/a)\ge(\eta/2)a^d.
\tag{4}
\]
On the same residual event \(F(y)\le KM^d\). Take a sufficiently large fixed R, and let \(r_j=2^jR\), \(j\ge0\). For each j set \(A_j=(4r_j/\eta)^{1/d}\), large enough that \(A_j\ge M/\delta\), and \(R>KM^d\). The continuous function \(g_y:[0,A_j]\to[0,\infty)\), \(g_y(a)=F(ah+y)\), has \(g_y(0)<r_j\) and \(g_y(A_j)\ge2r_j\). Thus its image contains the whole shell \([r_j,2r_j]\). It need not be monotone, convex, or differentiable.

If \(L\) is the Lipschitz constant of F on the unit ball, homogeneity shows that its Lipschitz constant on a ball of radius T is at most \(L T^{d-1}\), since
\[
|F(u)-F(v)|=T^d|F(u/T)-F(v/T)|\le LT^{d-1}\|u-v\|.
\]
For the segment in question take \(T=M+A_j\|h\|>0\). Thus g_y has Lipschitz constant at most \(L\|h\| T^{d-1}\le C_1 r_j^{(d-1)/d}\); for d<1 use the lower bound \(T\ge A_j\|h\|>0\) when bounding the negative power, and for d≥1 use the upper bound. Here L>0 because F is nonzero, and \(\|h\|>0\).

For a Borel set \(D\subset [r_j,2r_j)\), its inverse image S under g_y within [0,A_j] maps ONTO D. A Lipschitz map of a subset of the real line has outer Lebesgue measure of its image at most its Lipschitz constant times the Lebesgue measure of the set; this follows directly by interval covers and remains valid without injectivity. Therefore
\[
{\rm Leb}\{a\in[0,A_j]:g_y(a)\in D\}
 \ge C_1^{-1}r_j^{-(d-1)/d}{\rm Leb}(D).
\]
The normal density of Z on [0,A_j] is bounded below by \((2\pi)^{-1/2}e^{-A_j^2/2}\). Conditional on Y=y in the residual event, (2) yields
\[
\Pr(F(X)\in D\mid Y=y)
 \ge c_1 r_j^{-(d-1)/d}e^{-C_2r_j^{2/d}}{\rm Leb}(D).
\]
The constants are independent of y, j and D. Integrate over the positive-probability residual event. Since \(r_j\le x<2r_j\) on the shell, reduce c and increase C if necessary to obtain the pointwise lower function \(c x^{-(d-1)/d}e^{-Cx^{2/d}}\). Sum over the disjoint half-open shells to obtain, for every Borel \(D\subseteq[R,\infty)\),
\[
\Pr(F(X)\in D)\ge
\int_D c x^{-(d-1)/d}e^{-Cx^{2/d}}dx .
\tag{5}
\]
This proves (1) as a measure domination. It is stronger than a large-deviation lower probability of intervals of fixed proportional width. In particular no gaps of zero Lebesgue density in the entire far-tail absolutely-continuous component are possible. No conclusion that this component is the whole law is required. Nor did we condition on an event of positive probability that the residual is divided by h pointwise near the endpoints; only its Banach norm mattered.

### 3.4. Explicit moment-preserving perturbation without using a full-density Krein hypothesis

Suppose d>4. Choose a real \(\beta\) with \(2/d<\beta<1/2\); put \(b=\tan(\pi\beta)>0\). Define the signed density
\[
q_R(x)={\bf 1}_{(R,\infty)}(x)
 e^{-(x-R)^\beta}\sin\bigl(b(x-R)^\beta\bigr).
\tag{6}
\]
For every integer j≥0, by substituting s=y^\beta into the gamma integral,
\[
\begin{aligned}
\int_0^\infty y^j e^{-y^\beta}\sin(b y^\beta)\,dy
 &=\frac1\beta {\rm Im}\int_0^\infty s^{(j+1)/\beta-1}e^{-(1-ib)s}ds\\
 &=\frac{\Gamma((j+1)/\beta)}{\beta}
 \,{\rm Im}(1-ib)^{-(j+1)/\beta}=0.
\end{aligned}
\]
Indeed, \(1-ib=\sec(\pi\beta)e^{-i\pi\beta}\), with real part positive, and the resulting phase is \(\pi(j+1)\). All integrals are absolutely convergent. Binomial expansion of \((R+y)^m\) now shows
\[
\int_{[0,\infty)}x^m q_R(x)dx=0
\qquad(m=0,1,2,\ldots).
\tag{7}
\]
The density q_R is not zero a.e. Since β>2/d, its absolute value divided by the lower density in (5) tends to zero at infinity; on a finite interval beginning at R>0 the denominator is positive continuous and hence the ratio is bounded. There is consequently \(\epsilon>0\) such that \(\epsilon |q_R(x)|dx\le\mu(dx)\), where \(\mu=\mathcal L(F(X))\). The measures
\[
\mu_\theta(dx)=\mu(dx)+\theta\epsilon q_R(x)dx,\qquad -1\le\theta\le1,
\tag{8}
\]
are nonnegative probability measures on [0,∞), and are mutually distinct. Equation (7) includes m=0, preserving their mass, and proves equality of all their polynomial moments. This proves Stieltjes indeterminacy and gives an explicit affine family even when no full density is known.

The entire argument is self-contained after standard Gaussian support/Fernique and Carleman theorems. It is compatible with the 2005 Hörfelt/Pedersen convex approach, but the present lower bound does not use the convexity hypothesis or a transformed globally Lipschitz condition.

## 4. Application to actual excursion functionals in the 132 source

The normalized Brownian excursion has the standard representation \(e(t)\overset{d}=\|(b_1(t),b_2(t),b_3(t))\|_2\) for three independent standard Brownian bridges; this is stated explicitly in Janson 321 paper Eq. (2.6) and invoked in the 132 source Example 7.7. Use the Banach space of continuous vector paths vanishing at both endpoints, with norm \(\|B\|=\sup_t\|B(t)\|_2\). The map to \(|B|(\cdot)\) is 1-Lipschitz in the uniform norm and positively homogeneous of degree one.

Theorem 7.5 of the 132 source establishes a continuous excursion functional Ψσ with Λσ>0 a.s. for every allowed pattern. Its Eq. (7.16) is an integral of the leading degree \(d=k-D(\sigma)\) terms of the white-vertex assignment count in the black-height profile. This gives positive homogeneity of degree d. We must also verify uniform local Lipschitz constants, rather than confusing continuity on the infinite-dimensional path space with this stronger condition.

Here is a direct verification of the source construction, using its Eqs. (7.11)–(7.14). Write black indices \(b_1<\cdots<b_D\), the first index and each index immediately after a descent. All other indices are white. For fixed black positions \(0<x_1<\cdots<x_D<1\) put
\[
H_i=f(x_i),\qquad M_{ij}=\min_{t\in[x_i,x_j]}f(t),\quad i<j,\quad M_{ii}=H_i.
\]
Use symmetry \(M_{ji}=M_{ij}\). For each white index j let b(j) be the preceding black index, and g(j) its rank among black indices. In a discrete tree the white vertex lies on the root-to-black ancestor path for b(j) and must take a left step next. Its left-height y_j is thus an integer coordinate between 0 and the height of its associated black endpoint (excluding the endpoint); each permissible integer coordinate selects at most one such vertex. In the leading homogeneous term it is a real coordinate \(0\le y_j\le H_{g(j)}\).

For an earlier vertex i, its meet height with the black vertex b(j) is \(M_{g(i),g(j)}\) if i is black (define g(i) its rank). If i is white, it equals \(\min(y_i,M_{g(i),g(j)})\). This is the elementary rooted-tree identity: an ancestor of the endpoint of one of two root paths either lies below their common prefix endpoint on that path, or belongs to their common prefix. Left-height is nondecreasing along a root path, so the identity also holds for left-heights of meets (even if several consecutive right steps have identical left-height). For i and j associated with the same black endpoint, the cross-height is simply y_i. The source imposes the ancestor/nonancestor conditions by comparing y_j with these meet heights, and additionally compares y_j with the meet height of b(j) and each later black vertex. These are precisely (7.11)–(7.14), including the within-block white-height comparisons. Strict vs nonstrict inequalities only alter boundary hyperplanes and lower-degree terms of the lattice count.

Consequently the real white-coordinate domain is described by a fixed finite Boolean combination of inequalities comparing \(y_j\) to \(H_i\), \(M_{ij}\), another \(y_i\), or \(\min(y_i,M_{ab})\), and \(y_j\ge0\). Comparisons to the last minimum are equivalently Boolean combinations of the two individual comparisons. All comparisons of coordinates to each other are independent of f. This captures the only moving scalar thresholds, the finitely many \(H_i,M_{ij}\); no differentiability of f or of the pairwise minima is required. Denote the domain by \(P(f;x)\subset[0,\|f\|_\infty]^d\). Its ordinary d-dimensional volume is the continuum leading white-assignment count. To see this explicitly, replace left-height integer bounds by scaled real bounds and view the count as a mesh Riemann sum; the boundary is contained in the finitely many coordinate or coordinate-difference hyperplanes just listed. Indeed, apart from O((1+H)^{d-1}) boundary lattice choices at scale H, the normalized count tends to this volume. Source Eq. (7.15) accounts for the separately negligible forbidden choices of black ancestors; its asymptotic error is already justified there. Thus the source leading function \(\widetilde\Phi(f;x)\) can be taken to be this volume; Eq. (7.16) gives
\[
\Psi_\sigma(f)=2^{d/2}
 \int_{0<x_1<\cdots<x_D<1}{\rm vol}_d P(f;x)\,dx
\tag{9}
\]
on the source excursion paths. Equivalently, one may use the degree-d leading polynomial in the finitely many black heights and minima stated in the proof of source Theorem 7.5. The volume description makes the needed Lipschitz regularity valid even if leading polynomial expressions are viewed piecewise across height-order regions.

Fix T>0 and two nonnegative paths f,g of sup norm at most T. Write \(\Delta=\|f-g\|_\infty\). Every \(H_i\) and \(M_{ij}\) changes by at most Δ. Both domains lie in [0,T]^d. If a point belongs to exactly one of the domains, at least one atomic comparison to a moving threshold must have changed truth value. Such a comparison can change only in the slab where one coordinate \(y_j\) is within Δ of the original threshold. Each slab has volume at most \(2\Delta T^{d-1}\). There are at most a constant depending only on σ such comparisons, and comparisons between y coordinates do not move. Thus uniformly in x,
\[
|{\rm vol}_dP(f;x)-{\rm vol}_dP(g;x)|
 \le C_\sigma T^{d-1}\|f-g\|_\infty.
\tag{10}
\]
This also handles zero volumes and coincident minima. Scaling f by a>0 scales every moving threshold by a and the whole white-domain by a, so its volume is homogeneous of degree d. The cases d=0 need no slabs: all indices black, the source constant limit equals 1/k!, Example 7.13.

For d≥1, (9)–(10), or directly composition with the norm map B↦|B|, verify all hypotheses of the Gaussian functional theorem for F(B)=Ψσ(|B|), with Lipschitz constant on every norm ball. The functional is nonnegative by the volume description and nonzero by Λσ>0 a.s. in the source. The Gaussian support of the bridge is the whole endpoint-zero continuous path space by the dense Cameron–Martin space. This proves the exact classification. It is not enough to know just that the input has a Gaussian representation or that Ψσ is continuous; (10) supplies the necessary stronger regularity.

## 5. Application to actual 321 limit

Theorem 1.2 in the second source gives precisely
\[
W_\sigma=w_\sigma\int_{0<t_1<\cdots<t_\ell<1}
 \prod_{i=1}^\ell e(t_i)^{m_i-1}dt_1\cdots dt_\ell
\]
with wσ>0. This is a homogeneous functional of total degree
\(\sum_i(m_i-1)=m-\ell\), nonnegative and nonzero. For a path f on [0,1] with f≥0 replace e by f. On paths bounded by T, each nonconstant factor \(f(t)^j\) changes by at most \(jT^{j-1}\|f-g\|_\infty\). Telescoping the product shows that the change of the whole integral is at most \(w_\sigma dT^{d-1}\|f-g\|_\infty/\ell!\) when d≥1. A factor of exponent zero is understood as the constant one. Composition with the same Gaussian vector bridge norm gives all hypotheses directly. For d=0 all blocks are singletons and the limit is constant. This proves the complete individual classification.

For the power-integral example \(Z_p\), p≥1 similarly has uniform local Lipschitz by the derivative estimate of x^p, of degree p. The theorem supplies both directions. For 0<p<1 the Gaussian upper moment bound alone uses \(Z_p\le\|e\|_\infty^p\) and Carleman, concluding determinacy. The Hörfelt prior applies to p>4 because \(Z_p^{1/p}\), regarded as a functional of three independent Brownian motions under the linear bridge map, is a globally Lipschitz convex L^p norm (scale ψ to be 1-Lipschitz); its integral condition is \(\int_a^\infty s^{-3/2}(s^{2/p}+O(\log s))ds<\infty\), exactly p>4. We therefore explicitly credit that prior inference and do not advertise the monotone case in isolation as new.

## 6. Further direct implications and limits

The effective criterion is the degree of homogeneity, not pattern length itself or number of inversions. For the 132 model a nonmonotone pattern with many descents can be arbitrarily long and still determinate, whereas any pattern with five ascents, however those ascents are distributed among increasing runs, is indeterminate. For the 321 model the excess of pattern length over number of direct-sum blocks is the relevant integer. This fully settles the individual-law question from Remark 8.1, within that primary theorem's exact family.

More generally a finite sum of nonnegative homogeneous Gaussian functionals with the same degree, each Lipschitz on balls, has that same threshold (if nonzero). Finite products have degree equal to the sum of the degrees and are Lipschitz on balls by the elementary product estimate. Thus e.g. every fixed product of actual individual source limits has the exact Stieltjes classification given by its total homogeneous degree. This is a scalar product-law statement, not a classification of the joint mixed moment problem. Similarly functions of independent bridge samples can be treated on the Banach product support. The proof does not require a convex norm of the input, globally Lipschitz d-th root, Gaussian-specific polynomial chaos structure, or a positive/full density hypothesis. Brownian continuity alone without the Gaussian representation, or homogeneous measurable functions with no local Lipschitz, are outside the theorem.

Independent audit scope: check the literal source normalization, D includes final descent convention, block meaning, bridge norm representation, the scalar white-height meet identity and finite atomic comparison slab argument, homogeneous scale of Lipschitz constants, Gaussian direction independence, exact measure domination for arbitrary Borel sets on half-open dyadic shells, and shifted gamma-integral phase/positivity of the perturbation. Both cold audits checked Hörfelt's earlier convex-transform theorem, which already implies monotone power-integral examples; no exact all-pattern extension was identified in the accessible prior search. No external acceptance or priority assertion.
