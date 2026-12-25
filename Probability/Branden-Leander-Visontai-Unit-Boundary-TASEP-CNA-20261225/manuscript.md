# Negative association, even after conditioning and external fields, of stationary open TASEP at unit entry/exit

Blake Stone, 25 December 2026. Candidate answer to the **q=0 negative-association part** of Brändén–Leander–Visontai Question 1, not the whole question and not a real-stability claim.

## Source and theorem

Petter Brändén, Madeleine Leander and Mirkó Visontai, *Multivariate Eulerian polynomials and exclusion processes* (arXiv:1405.6919v2, §6 Question 1), ask whether the stationary distribution of the n-site open asymmetric simple exclusion process at \(\alpha=\beta=1,\gamma=\delta=0,q\ne1\) is negatively associated and whether its multivariate partition function is stable. They explicitly identify \(q=0\) as an open special case. Here particles hop right at rate 1, left at rate q, enter site 1 at rate \(\alpha\) when site 1 is vacant, and leave site n at rate \(\beta\) when site n is occupied; simultaneous events have probability zero. A vector is negatively associated (NA) when increasing functions of disjoint coordinate sets have nonpositive covariance.

**Theorem.** For every n≥1 the stationary open TASEP (\(q=0,\alpha=\beta=1,\gamma=\delta=0\)) is conditionally negatively associated under all external fields, in the following precise sense. Given an arbitrary set of sites fixed to any specified occupancy pattern of positive probability and arbitrary positive numbers \(h_1,\dots,h_n\), reweight stationary probabilities by \(\prod_i h_i^{\eta_i}\) and condition on the fixed occupancy pattern. For any disjoint remaining sets of sites and increasing real functions f,g of their respective occupations,
\[
E_{h,\mathrm{cond}}[fg]\le E_{h,\mathrm{cond}}f\,E_{h,\mathrm{cond}}g.
\]
In particular, the answer to the NA clause of Question 1 is yes in its explicitly highlighted q=0 case. This is an application of established lattice-path matroid negative dependence via an exact parity-coordinate representation; it does not prove a new general matroid inequality.

## Exact representation from the matrix ansatz

Let D=I+S and E=I+Sᵀ be infinite matrices indexed by nonnegative integers, where \(S_{i,i+1}=1\), with all other entries zero. Products of finitely many of these banded matrices have finite entries and sums. The relation \(SS^\top=I\) gives DE=D+E. Also \(e_0^\top E=e_0^\top\) and \(D e_0=e_0\). Brändén–Leander–Visontai Theorem 2.1 with α=β=ξ=1,q=0 directly gives the stationary probability of word \(\eta\) proportional to
\[
w(\eta)=e_0^\top\prod_{i=1}^n M_{\eta_i} e_0,\qquad M_1=D,\quad M_0=E.
\]
Indeed its recursion is w(u10v)=w(u1v)+w(u0v), w(0v)=w(v), w(u1)=w(u), w(empty)=1; the matrix relations exactly match. Every word has positive weight since each matrix has unit diagonal.

The matrix entry product counts paths on nonnegative integer heights, starting and ending at 0, with one step per site. A 1 permits a level or +1 step; a 0 permits a level or −1 step (the latter only from positive height). These paths carry no further weight. Convert one path (and its word) to an ordinary Dyck path of length \(2n+2\) as follows. Prepend an upstep U, replace each height-step by one of the four pairs
\[
1,\text{up}\mapsto UU,\qquad 1,\text{level}\mapsto UD,\qquad
0,\text{level}\mapsto DU,\qquad 0,\text{down}\mapsto DD,
\]
and append a downstep. The absolute Dyck height before pair i equals \(2H_{i-1}+1\) with H the matrix height. Both level pairs stay nonnegative even at H=0; DD stays nonnegative exactly when H≥1. Pair endpoint height is \(2H_i+1\), and the final downstep reaches zero. Conversely every Dyck path of length \(2n+2\) starts U, ends D, and has odd positive height before and after each of the displayed interior pairs; decode the first step and net height change uniquely. This is a bijection, including all four possibilities and the zero-height boundary. In particular \(\eta_i=1\) iff the ordinary Dyck step at time \(2i\) is U.

Thus the entire stationary occupation vector has exactly the distribution of upstep indicators at positions \(2,4,\ldots,2n\) in a uniformly chosen Dyck path of semilength n+1. The partition function normalizer is the Catalan number \(C_{n+1}\). The matrix ansatz is established work; the familiar two-colored Motzkin/Dyck representation is also established, e.g. open TASEP at unit boundaries in *Approximating the Stationary Distribution of the ASEP with Open Boundaries*, Commun. Math. Phys. (2024), DOI 10.1007/s00220-024-05033-3. The explicit short derivation above fixes the required even coordinates and boundary convention independently.

## Matroid transfer

A Dyck path's upstep index set is a basis of the Catalan matroid on [2n+2] (Ardila 2003; Bonin–de Mier–Noy 2003). The Catalan matroid is a lattice-path matroid. Cohen–Tetali–Yeliussizov (arXiv:1505.06710, Theorem 9 and Remark 11) prove lattice-path matroids are negatively correlated; their injection preserves the per-coordinate total upstep multiplicity of each pair of paths, hence proves the Rayleigh property for arbitrary positive product weights as explicitly stated in Remark 11. Lattice-path matroids are minor-closed, as recalled there. Sohoni is also credited in that paper for the balanced property of generalized Catalan/Schubert matroids.

For clarity, on a matroid's bases, reweighting by any positive element weights \(v_e\) makes a homogeneous probability measure (all bases have fixed cardinality). The Rayleigh inequality gives pairwise negative correlation for every such weighting. Conditioning on presence or absence of an element with positive probability gives the weighted basis distribution of its contraction or deletion respectively, with deterministic loops/coloops discarded when appropriate. The finite family of all such weighted minor measures is therefore homogeneous, pairwise negatively correlated, and closed under single-element conditionings. The Feder–Mihail theorem for homogeneous measures now gives conditional negative association of every member of the family (Borcea–Brändén–Liggett, arXiv:0707.2340, Theorem 4.8, directly inspected). Equivalently Theorem 4.10 there gives CNA+ for a projection of a homogeneous Rayleigh measure (PHR), exactly the Catalan basis projection used here. This is the standard weighted form of their balanced-matroid argument: the theorem assumes only homogeneity, closure under conditioning and pairwise negative correlation (see Feder–Mihail, *Balanced matroids*, STOC 1992, 26–38, and the homogeneous-measure formulation in Borcea–Brändén–Liggett, arXiv:0707.2340). No assertion that Rayleigh implies NA for arbitrary nonhomogeneous measures is used.

Apply this to the Catalan basis distribution with \(v_{2i}=h_i\) at the n observed even coordinates and weight one at all other coordinates. By the exact Dyck representation, reweighting these coordinates induces exactly the required external fields on the TASEP vector. Fixing the observed pattern is exactly conditioning those basis-membership events; the weighted minor distribution remains NA. Marginalizing to the remaining observed even coordinates preserves NA because the functions of disjoint sets of those coordinates are also increasing functions of disjoint sets in the whole basis vector. This establishes all assertions.

## Consequences and precise limitations

For any remaining site subset T, conditional tilted occupancies satisfy, for every real t, the product moment generating function upper bound
\[
E\exp(t\sum_{i\in T}\eta_i)\le\prod_{i\in T} E\exp(t\eta_i).
\]
For t≥0 use NA and induction over the positive increasing factors; for t≤0 all factors positive decreasing, and NA holds for two decreasing functions as well (replace each by its negative), enabling the same induction. Thus all standard independent-Bernoulli Chernoff bounds using the corresponding one-site means apply, even for arbitrary positive external fields and conditioning. For example if \(\mu=\sum_{i\in T}E\eta_i\) and \(u>0\), \(\mathbb P(\sum_{i\in T}\eta_i\ge\mu+u)\le\exp[-(\mu+u)\log(1+u/\mu)+u]\) when μ>0; μ=0 trivial. This is a direct consequence, not a separate independent discovery.

No claim is made for q>0 other than the symmetric q=1 prior in Brändén et al.; the full q≠1 question therefore remains open beyond this case. We do not assert stability of the multivariate q=0 polynomial: weighted Rayleigh matroids need not be strongly Rayleigh, and the full (unprojected) Catalan matroid basis polynomial in fact has known non-HPP examples. That does not automatically disprove stability of the even-coordinate projection. The original source also credits classical Narayana polynomial real-rootedness for the univariate q=0 specialization; no novelty claimed there.

## Prior art, direct search and verification

Primary original: https://arxiv.org/pdf/1405.6919, v2 §6, Question 1, printed p11; Theorem2.1 p3. Brändén–Leander–Visontai already proved symmetric q=1. Primary matroid theorem and explicit weighted extension: https://arxiv.org/pdf/1505.06710, Theorem9 and Remark11, pp7–9; weighted extension as cited. Original Catalan matroid: Federico Ardila, *The Catalan matroid*, JCTA104 (2003), 49–62, DOI10.1016/S0097-3165(03)00121-3. Feder–Mihail as above. Earlier Sohoni balanced Schubert matroids credit as reported in CTY §2; source title *Rapid mixing of some linear matroids?* not relied upon or bibliographically guessed. Related lattice-path matroid negative dependence thesis (University of Waterloo, 2015) independently supports weighted Rayleigh; full HPP counterexample in a 2025 KTH thesis https://www.diva-portal.org/smash/get/diva2:1957251/FULLTEXT01.pdf, §4. Exact target source internal math repository query no result. Fresh indexed exact queries ASEP negative association Catalan matroid, TASEP negative association Dyck, ASEP real stability q and original authors, all locate the two separate established literatures, no exact explicit TASEP transfer. Direct WRS 25 Dec 2026 12,635 PDF versions: 1405 6919, asep negative association, asep partition function stable, asep real rootedness all zero. Because this follows from established theorems in a short argument, priority is expressly provisional pending expert confirmation; at most an explicit synthesis answering the distinguished subcase.

Independent finite enumeration compares the Dyck projection multiplicities to the matrix ansatz recursion for all 1,022 words of lengths 1 through 9, with all comparisons passing (exact checker Branden-Leander-Visontai-TASEP-Dyck-Parity-Exact-Checker-20261225.py, 639B SHA256 620b5f8914863ab034f2a3c40e0cbd8921782d047a78c6070d6e5458d06c3fe9). Complete primary proof above is independent of that check. No external peer review or Lean claim.
