# Non-Gaussian graph-range extremality for Gaussian scale-mixture gradient fields

January 2, 2027. Concise companion to the exact finite Benjamini–Schechtman Gaussian range theorem [P]. This is a new path-comparison consequence of the unimodal tree theorem and Mark Sellke's existing FKG–Gaussian correlation mechanism. We explicitly credit Sellke for convex-set domination under decreasing interaction factors, and make no first edge-removal-monotonicity claim.

## 1. Statements

Let G be a finite connected simple graph on n≥1 vertices with one root fixed at zero. For real vertex labels write \(R(x)=\max_v x_v-\min_v x_v\). For a probability measure ν on \((0,\infty)\), define the even Gaussian scale-mixture density
\[
 k(z)=\int_0^\infty(2\pi s)^{-1/2}e^{-z^2/(2s)}\,d\nu(s).
\]
It is a probability density by Tonelli; it is strictly positive and strictly decreasing for z>0, finite there since the integrand is bounded by a constant times \(1/|z|\) uniformly in s. It may be infinite at zero, a null hyperplane for each nonloop edge. Define the pinned graph Gibbs density proportional to \(\prod_{uv\in E(G)}k(x_u-x_v)\) whenever its partition function \(Z_G\) is finite and positive.

**Theorem 1.** For every such G and ν with \(0<Z_G<\infty\), its Gibbs span is stochastically dominated by the span of a path with n−1 i.i.d. steps of density k. Equality of the two laws holds if and only if G is a path. In particular among all normalizable such graphs of a prescribed order the path is the unique extremizer in this law sense. The finite-positive-partition requirement is automatic if \(\int s^{-1/2}d\nu(s)<\infty\), which includes ordinary Gaussian, Laplace, Student-t and symmetric mixtures bounded at the origin. We do not require finite variance or mean of k. No assertion is made for fields with undefined/infinite partition functions.

**Theorem 2 (arbitrary additional confining factors).** Suppose a connected simple graph admits a spanning tree with common increment density k as above. Give every non-tree edge an arbitrary nonnegative measurable even factor \(w_e(z)\) nonincreasing for \(z\ge0\); it need not be a density, integrable, positive everywhere, or a Gaussian mixture. More generally these factors may act on any real linear forms of the pinned vertex labels. Assume the resulting partition function is finite and positive. The same stochastic span upper bound holds. Equality characterization is not asserted for this general version (e.g. constant extra factors have no effect). The graph-to-tree symmetric convex set comparison in the proof is a specialization of Sellke's existing theorem.

As in [P], span means the difference of maximum and minimum heights; on a continuous non-Gaussian field there is no claim about counting distinct labels, discrete homomorphisms, or the ordinary ±1 Benjamini–Häggström–Mossel strong conjecture.

## 2. Exact comparison with the tree

Fix a spanning tree T. Its pinned density \(\prod_{e\in T}k(x_u-x_v)\) integrates to one because the change of variables to the oriented tree-edge differences is a linear triangular map of absolute determinant one after ordering vertices away from the root. Equivalently draw independent variances \(s_e\sim\nu\) and conditionally independent Gaussian increments of those variances; write \(s=(s_e)\). Let \(C_T(s)\) be the covariance matrix of the anchored vector given s. If B is the invertible matrix mapping the oriented edge increments to the vertex heights, then
\[
                         C_T(s)=B\operatorname{diag}(s)B^T.
\]
It is positive definite and increases in the positive semidefinite order as each \(s_e\) increases.

Let W(x) be the product of additional factors \(w_e(\ell_e(x))\), where each linear form \(\ell_e\) is a pinned edge difference or a general linear form. The resulting probability law is the T-field tilted by W. Write \(C_r=\{x:R(x)\le r\}\), a centrally symmetric convex set given by all ordered pair inequalities \(x_u-x_v\le r\), including the root. We show for every centrally symmetric convex Borel C, not merely \(C_r\),
\[
       \frac{\mathbb E_T[{\bf1}_C(X)W(X)]}{\mathbb E_T W(X)}
                       \ge \mathbb E_T{\bf1}_C(X). \tag{1}
\]
This is exactly the convex-set comparison from Sellke's FKG–Gaussian correlation inequality (Theorem 2.7, Proposition 2.9, Theorem 2.10 in [S]). For completeness the especially elementary tree-latent specialization follows from the ordinary Gaussian correlation inequality and product Harris association as follows.

First truncate all factors w_e at a finite constant, so W is bounded. For each fixed s, the centered Gaussian law \(\gamma_s\) of X has covariance \(C_T(s)\). For every w_e, its superlevel sets after composition with a linear form are centrally symmetric convex slabs (possibly empty/full, open/closed or unbounded); their finite intersections are still such sets. Iterated layer-cake and the classical Gaussian correlation inequality for two symmetric convex sets give
\[
     E_{\gamma_s}({\bf1}_C W)\ge \gamma_s(C)\,E_{\gamma_s} W,
\]
by grouping the indicator and the intersection of all other superlevel sets. Likewise, Anderson's covariance comparison, applied to these intersections and integrated over level parameters, shows that
\[
            L(s):=E_{\gamma_s}W,\qquad q(s):=\gamma_s(C)
\]
are both coordinatewise nonincreasing functions of s. To recall the covariance comparison: for \(\Sigma_2\succeq\Sigma_1>0\) write the second Gaussian as the first plus an independent centered Gaussian of covariance \(\Sigma_2-\Sigma_1\). Anderson's inequality for translates of C says each translate has probability at most the centered probability; average over the added vector. Boundaries of convex sets do not cause an issue, as all these Gaussian laws have full-dimensional densities and boundary of a convex set with nonempty interior has Lebesgue measure zero; lower-dimensional convex sets have probability zero. The layer-cake argument for empty/full slabs includes the constant cases.

The law of s in the T-field is the independent product \(\nu^{\otimes(n-1)}\). Its Harris association gives \(\mathbb E q(s)L(s)\ge\mathbb E q(s)\mathbb E L(s)\) for bounded coordinatewise nonincreasing functions. This elementary inequality follows in one variable from \(\frac12 E[(f(S)-f(S'))(g(S)-g(S'))]\ge0\) for independent S,S', and in several variables by induction, conditioning on one variable and preserving monotonicity of conditional averages. Integrating the conditional Gaussian correlation bound proves (1) when EW>0. For unbounded factors use nonnegative truncations \(\min(w_e,M)\), whose products increase to W almost everywhere, and monotone convergence of both numerator and denominator; positivity of the limiting denominator ensures it is positive for all sufficiently large M. The given finite denominator permits dividing and passing to the limit. This proof needs no moment or bounded-density assumption on the mixture and no density assumption on ν (atoms allowed). It also explicitly handles the case of zero factors on some region. This is the known Sellke comparison, not a novel general correlation inequality.

Apply (1) to \(C_r\). The tree field's common density k is symmetric unimodal, hence by [P, Theorem 2] its span is stochastically dominated by the ordinary i.i.d. (n−1)-step k-walk span. Composition proves Theorem 2 and the weak inequality in Theorem 1. For G with a common k on all its edges, take w_e=k on non-tree edges. The functions satisfy the required monotonicity. Positivity of the partition is automatic since all edge differences outside a finite union of null hyperplanes have positive finite densities. Boundedness of k at zero ensures finiteness, since each non-tree factor is bounded by k(0) and the T-field integrates to one. More generally the stated \(0<Z_G<\infty\) is the exact normalizability hypothesis. We do not claim that every singular k at zero yields a finite partition.

## 3. Strict equality only for a path

We prove two strict statements to avoid any inference of strictness from weak FKG inequalities alone.

### 3.1. A nonpath tree

Recall [P, §2–3] the following exact survival notation: \(F_T(r,x)\) is the probability all labels of a rooted T with root height x lie in [0,r]. For x<y and x+y≤r, its difference \(F_T(r,y)-F_T(r,x)\) is nonnegative and nondecreasing as r grows (paired reflection formula (3) of [P]). For our k, this difference is strictly positive and strictly increases under every enlargement h>0 whenever T has at least one edge and \(0\le x<y,\ x+y<r\).

Indeed k is strictly decreasing in absolute value away from zero (each Gaussian integrand has that property) and strictly positive. At a root with one child, the unmatched integral over z∈[x+y,r] in the reflection formula is strictly positive: for z>x+y, \(k(z-y)-k(z-x)>0\), both arguments of k are positive, and child survival is positive for any interior z since finitely many increments can all lie sufficiently close to zero, an event with positive probability. This integral remains nondecreasing on the original region and has a strictly positive extra part when r is replaced by r+h. The paired integral is nonnegative and nondecreasing by [P, Lemma 4]. This proves the strict statement for single-child roots. For multiple branches all branches attached by an edge have the same strict property by the just-described one-child argument; product difference identity from [P] shows strictness since all raw survival values for these interior root positions and even endpoints (by one-sided small increments) are positive. More explicitly one strict positive difference factor multiplied by a positive raw factor from another branch increases strictly while all remaining terms are nondecreasing. This also covers any density singular at zero by integrating only positive-measure regions away from the singularity. We only apply strictness with x,y interior, where positivity is immediate.

In a nonpath tree select two positive-length bare arms A,B at a branching vertex as in [P]. Choose the temporary root at a leaf and a most distant branching vertex; the remaining rooted tree C contains at least the edge toward the root, so both B and C are nontrivial. Write T' for the bare-arm merge. The difference of integrated span CDFs is exactly [P, Eq. (6)]
\[
 D(r)=\int_{0\le x<y\le r}K_a^r(x,y)
     [F_B(r,y)-F_B(r,x)] [F_C(r,y)-F_C(r,x)]\,dxdy .
\]
On the open positive-measure region \(0<x<y,\ x+y<r\), both bracketed differences are strictly positive by the preceding argument, and \(K_a^r(x,y)>0\) almost everywhere (all k-factors positive, integration domain of positive volume for a>1). The global integrand is nonnegative; hence \(D(r)>0\) for every r>0. Thus T and T' cannot have the same span law: by [P, Eq. (5)] equal laws would give D=0 for all r. Since [P] already gives stochastic domination along all merges to the path, the first strict difference proves the nonpath tree is not equal in law to the path. No need to assert strict CDF difference at every r for a tree. Singleton and the two-vertex tree are paths.

### 3.2. A graph with an extra edge, common mixture case

Suppose G is not a tree, and fix a spanning tree T. Give all extra edges the common Gaussian mixture density k. Expand them by their own positive latent variances \(t=(t_e)\sim\nu^{\otimes m}\), m=|E(G)\setminus E(T)|>0. For fixed s,t, the conditional tilted Gaussian law on anchored vertices is centered with covariance
\[
 C_G(s,t)=\left(C_T(s)^{-1}+
             \sum_{e\notin T} t_e^{-1}\ell_e\ell_e^T\right)^{-1}.
 \tag{2}
\]
This follows from multiplying the centered Gaussian density by the positive Gaussian factors and normalizing. Every s,t in the integration space is finite and strictly positive. The update matrix in the parentheses is nonzero positive semidefinite since there is a nonloop extra edge, so \(C_T(s)-C_G(s,t)\) is nonzero positive semidefinite (inversion is injective and order reversing). Both covariances positive definite.

For any fixed r>0, the set \(C_r\) is bounded, convex, symmetric and has nonempty interior in the anchored vector space. We use strict covariance comparison for this set. Let X be a nondegenerate centered Gaussian with smaller covariance, and W an independent centered Gaussian with the nonzero difference covariance. For any deterministic z≠0,
\[
              \Pr(X+z\in C_r)<\Pr(X\in C_r).
\]
Here is a justification of strictness. The function \(f(t)=\Pr(X+tz\in C_r)\) is even, real analytic in t (integrate the Gaussian translate on the bounded set), and log-concave by the classical Prékopa theorem applied to the log-concave Gaussian density times the convex-set indicator. It has a maximum at 0 by Anderson or by even log-concavity. If f(1)=f(0), log-concavity and maximality force f constant on [0,1], hence by real analyticity on all ℝ. But it tends to zero as |t|→∞ by boundedness of C_r, while f(0)>0. Contradiction. Since the difference Gaussian W has a nonzero covariance, W≠0 almost surely even if its law is supported on a proper subspace. Averaging strict translate inequality yields the strict covariance inequality. Consequently for every finite positive s,t in (2),
\[
                  \gamma_{C_G(s,t)}(C_r)>\gamma_s(C_r)=q(s).
\tag{3}
\]

To integrate, for fixed s,t let \(L(s,t)=E_{\gamma_s}\prod_{e\notin T}(2\pi t_e)^{-1/2}e^{-\ell_e(X)^2/(2t_e)}\). It is strictly positive and finite for all such s,t. The posterior joint latent law has density L(s,t)/Z_G against the independent products of ν, by Tonelli and conditional Gaussian normalization. Its total mass finite positive by hypothesis. Its s-marginal has density \(L(s)=\int L(s,t)d\nu^{\otimes m}(t)\) divided by Z_G. This L(s) is exactly \(E_{\gamma_s}\prod_{e\notin T}k(\ell_e(X))\); may be infinite on a prior-null set only under the finite partition assumption. It is coordinatewise nonincreasing by the same layer-cake Anderson argument (truncations and monotone limits). Harris for bounded truncated L and q followed by monotone convergence yields \(E q L/Z_G\ge E q\). Strict inequality (3) integrated over the posterior, a probability measure of total mass one, therefore gives
\[
            \Pr_G(R\le r)>\mathbb E[q(s)L(s)]/Z_G
                          \ge \Pr_T(R\le r)\qquad(r>0).
\]
This proves a strict comparison to any spanning tree for every positive finite r. Composition with the weak tree-to-path theorem excludes equality in law for every G with extra edges. Together with §3.1, this proves Theorem 1. For arbitrary non-mixture or constant extra factors only the weak comparison is claimed, as stated.

## 4. Source attribution

[S] Mark Sellke, *Localization of Random Surfaces with Monotone Potentials and an FKG-Gaussian Correlation Inequality*, actual arXiv:2402.18737, https://arxiv.org/pdf/2402.18737#page=7, Theorem 2.7 (FKG-Gaussian correlation for log-supermodular centered Gaussian mixtures), Proposition 2.9 and Theorem 2.10 pp.7–8 (product Gaussian mixture potentials and convex-set comparison under symmetric decreasing tilts), Remark 2.8 (maximum-field observable motivation, not path extremality), and Lemma 2.12. Sellke's exact comparison includes the edge-removal monotonicity used here; its use with product likelihood and independent tree variances is a direct specialization. We also credit his Proposition 2.1 product/conductance FKG background and prior Gaussian mixture representations discussed in §1. The present claim is NOT that graph monotonicity or the FKG-Gaussian correlation theorem is new. Royen's Gaussian correlation, Anderson's inequality, and Prékopa log-concavity are standard imported theorems.

[P] Own *Exact Gaussian graph-range domination and the Benjamini–Schechtman conjecture*, actual January 2, 2027 main df2fc7fa6f557d78b9874e50183d2793e4a02303 proof 13367929674f823d4f0c74b751bf6c9dd12b3be9, folder Probability/BenjaminiSchechtman-BergerJiMetz-GaussianGraphRange-Exact2000Conjecture-AllSymmetricUnimodalTreeIncrements-ReflectiveStopLossSurgery-20270102. Its Theorem 2 gives finite path domination for all common symmetric unimodal real densities on arbitrary trees. The new graph-path theorem is the combination of this result with Sellke's earlier comparison, together with exact strictness. Benjamini–Schechtman 2000 original named conjecture is already solved in [P] for ordinary Gaussian; we do not claim a second first solution. Final frozen receipt: actual Sellke primary arXiv:2402.18737 Theorem 2.7, Proposition 2.9, Theorem 2.10 and Remark 2.8 read, exact correlation/edge-tilt antecedent credited. Current directed search and independent normalized native dual 18:26–18:30 UTC AIRR 5,413/WRS 14,045 records found no exact finite common-mixture graph span optimizer, nearest unrelated conditioned-GW range and generic finite-graph DLR. Own actual main df2fc7fa6f557d78b9874e50183d2793e4a02303 full relevant Probability, Graph, Combinatorics, Discrete Mathematics, Analysis, Functional Analysis and Mathematical Physics subtrees checked by Sellke/scale mixture/Gaussian graph/Gibbs path aliases; only intentional BSG parent. Independent cold HARD by director, combinatorics and discovery on complete proof: conditional layer cake GCI, covariance and product Harris, finite positive partition normalization including unbounded k(0), strict nonpath tree reflection integral, strict Gaussian translate via log-concavity and analytic bounded-set decay, posterior integration all reconstructed. No gap. Exact theorem is the new path-range consequence, with Sellke edge comparison fully credited. Frozen.
