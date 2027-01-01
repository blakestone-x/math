# Bonnet's elongated-body approximation conjecture from volume-sensitive approximation, and full-rank anti-degeneracy of Poisson hyperplane cells

Blake Stone — January 1, 2027

## Abstract

Gilles Bonnet (2016) conjectured an improvement of circumscribed-polytope approximation for elongated convex bodies, throughout the full range \(1\le i<j\le d-1\), with elongation exponent one. Using Arya and Mount's 2025 volume-sensitive approximation theorem, Alexandrov–Fenchel, and a parallel-body regularization, we establish the stronger exponent
\[
g=\frac{j(d-i)}{d(j-i)}
\]
and an explicit polynomial cutoff in the number of facets, for every \(1\le i<j\le d\). The proof gives a two-regime nonasymptotic bound including the highly degenerate regime. We then combine the improved approximation with sharp Hausdorff continuity of intrinsic-volume ratios and Bonnet–Calka–Reitzner's facet integration method to establish exponential anti-degeneracy of typical Poisson hyperplane cells, conditioned on many facets, for *all* \(i<j\le d\), removing their earlier restriction \(j\le\lceil(d-1)/2\rceil\). We also obtain a moving-threshold superexponential estimate, and all-rank anti-degeneracy conditioned on large mean-width-type content. In particular appropriately normalized large or many-faceted cells have a uniformly positive inradius with high probability. The 2025 approximation theorem and the 2018 Poisson complementary theorem are explicit antecedents.

## 1. Problem and main geometric theorem

Write \(V_m\) for the Steiner intrinsic volumes in dimension \(d\ge2\), and put
\[
R_{i,j}(K)=V_j(K)^{1/j}/V_i(K)^{1/i},\qquad 1\le i<j\le d,
\]
for a full-dimensional compact convex body \(K\). Let \(E_n(K)\) be the infimum of the Hausdorff distance to a circumscribed polytope with at most \(n\) facets. We do not need the infimum to be attained. Put \(B=B^d\), \(v_m=V_m(B)>0\). Constants \(C,c>0\) may depend on the fixed dimension and indices, and later also on the directional law of the tessellation. Define
\[
\nu=\frac{2}{d-1},\quad
g=g_{d,i,j}=\frac{j(d-i)}{d(j-i)},\quad
a=a_{d,i,j}=\frac{g(j-1)(d-1)}{2(d-j+1)}.
\tag{1}
\]

The exact historical source is G. Bonnet, *Polytopal approximation of elongated convex bodies*, arXiv:1612.04706v1 (December 14, 2016), https://arxiv.org/pdf/1612.04706, p.2 immediately after Theorem 1.1. Published in Advances in Geometry 18 (2018), 105–114, DOI 10.1515/advgeom-2017-0038. Bonnet's theorem assumes \(1\le i<j\le\lceil(d-1)/2\rceil\), and has an improvement by a power of the small elongation ratio in the classical approximation scale \(n^{-2/(d-1)}\), provided \(n\) exceeds a fixed power of the reciprocal elongation parameter. The author conjectures that the theorem holds throughout \(1\le i<j\le d-1\) and with elongation exponent one. The source also gives a smooth-body asymptotic bound with that exponent, and explains that the nonasymptotic nonsmooth case is the problem.

**Theorem 1 (all-rank improved approximation).** For \(1\le i<j\le d\), \(0<\epsilon\le1\), \(R_{i,j}(K)\le\epsilon\), and all integers \(n\) above a dimensional and index-dependent constant,
\[
\boxed{
E_n(K)\le C V_1(K)
\max\left\{n^{-2d/((d-1)(j-1))},\ \epsilon^g n^{-2/(d-1)}\right\}.
}
\tag{2}
\]
In particular, for \(n\ge C\epsilon^{-a}\),
\[
\boxed{
E_n(K)\le C\epsilon^g V_1(K)n^{-2/(d-1)}.
}
\tag{3}
\]
The bounds do not require a smooth boundary, lower inradius, or aspect-ratio uniformity. For \(j\le d-1\), \(g>1\), whereas for \(j=d\), \(g=1\). Thus (3) proves the asserted approximation improvement of Bonnet's conjecture, and strengthens its exponent for its stated range, with an explicit polynomial cutoff. No assertion that the new exponent or cutoff are themselves optimal is made.

The primary recent input is S. Arya and D. M. Mount, *Optimal Volume-Sensitive Bounds for Polytope Approximation*, Discrete & Computational Geometry 74 (2025), 839–871, DOI 10.1007/s00454-025-00780-z, Theorem 1, https://link.springer.com/article/10.1007/s00454-025-00780-z, earlier arXiv:2303.09586 and SoCG 2023. They prove that for a convex body \(H\) whose width in every direction is at least \(t>0\), there exists an outer \(t\)-approximating polytope with at most
\[
C_d\left(\frac{\operatorname{vol}_d(H)^{1/d}}{t}\right)^{(d-1)/2}
\tag{4}
\]
facets, absorbing the constant relating the volume diameter to \(\operatorname{vol}_d^{1/d}\). We use this theorem, not any original new volume-sensitive cap estimate. The earlier area-sensitive result of Arya, da Fonseca and Mount (SoCG 2012; arXiv:2306.15648; DCG DOI 10.1007/s00454-025-00815-5) is closely related and already gives bounds in terms of surface area. Our geometric contribution is the quantitative transfer from (4) to the historical elongation conjecture and its all-scale strengthening. Our subsequent Poisson application uses this transfer rather than assuming new fact about the tessellation.

## 2. Elongation controls higher intrinsic volume radii

Use the normalized sequence \(b_m=\log(V_m(K)/v_m)\) for \(1\le m\le d\) and \(b_0=0\). Alexandrov–Fenchel implies that \(m\mapsto b_m\) is discretely concave. Consequently \(b_i/i\le b_1\). For every \(m\ge j\), the concavity of slopes gives
\[
\begin{split}
\frac{b_m}{m}-b_1
&\le \frac{b_m}{m}-\frac{b_i}{i}\\
&=\frac{m-i}{m}\left(\frac{b_m-b_i}{m-i}-\frac{b_i}{i}\right)\\
&\le \frac{m-i}{m}\left(\frac{b_j-b_i}{j-i}-\frac{b_i}{i}\right)\\
&=\frac{j(m-i)}{m(j-i)}\left(\frac{b_j}{j}-\frac{b_i}{i}\right).
\end{split}
\tag{5}
\]
In particular if \(R_{i,j}(K)\le\epsilon\), the ball normalization factors depend only on fixed indices, and
\[
V_m(K)\le C V_1(K)^m \epsilon^{j(m-i)/(j-i)},\quad j\le m\le d.
\tag{6}
\]
For \(m<j\) use the ordinary intrinsic-volume power inequality \(V_m(K)\le C V_1(K)^m\), also following from concavity of \(b_m\); for \(m=0\) use \(V_0=1\). Formula (5) proves an exact normalized AF consequence, not the first isoperimetric inequality involving intrinsic volumes. Its exponent for \(m\ge j\) is sharp in this comparison: take boxes with \(i\) semiaxes equal to one and remaining semiaxes equal to \(\delta\); the box formula gives \(R_{i,j}\asymp\delta^{(j-i)/j}\) and \(V_m^{1/m}/V_1\asymp\delta^{(m-i)/m}\).

Normalize \(V_1(K)=1\) for the approximation argument. For \(0<t\le1\), the Steiner formula and (6) give
\[
t^{-d}|K+tB|
\le C\left(\sum_{m=0}^{j-1}t^{-m}
+\sum_{m=j}^d\epsilon^{j(m-i)/(j-i)}t^{-m}\right).
\tag{7}
\]
For \(m<j\), the largest summand is \(t^{-(j-1)}\). For \(j\le m\le d\), the exponent of the \(m\)-dependent expression is affine in \(m\); maximum occurs at \(m=j\) or \(m=d\). Moreover
\[
\epsilon^j t^{-j}\le
\max\{t^{-(j-1)},\epsilon^{gd} t^{-d}\}.
\tag{8}
\]
To check (8), if \(t\ge \epsilon^j\) then \(\epsilon^j t^{-j}\le t^{-(j-1)}\). Otherwise set \(t<\epsilon^j\). The desired second comparison is equivalent to \(t^{d-j}\le\epsilon^{gd-j}\). If \(d=j\) it is equality, since \(g=1\). If \(d>j\), \(t^{d-j}\le\epsilon^{j(d-j)}\), and
\[
gd-j=\frac{j(d-j)}{j-i}\le j(d-j)
\]
since \(j-i\ge1\). As \(0<\epsilon\le1\), this proves the comparison. Combining the estimates in (7),
\[
t^{-d}|K+tB|\le C\max\{t^{-(j-1)},\epsilon^{gd}t^{-d}\}.
\tag{9}
\]

## 3. Parallel-body transfer and facet subsets

The set \(H=K+tB\) has width at least \(2t\) in every direction, so (4) applies at error \(t\). The resulting outer approximant \(Q\supset H\supset K\) is within Hausdorff distance \(2t\) of \(K\). By (9), its facet count is at most
\[
C\max\{t^{-(j-1)},\epsilon^{gd}t^{-d}\}^{(d-1)/(2d)}.
\tag{10}
\]
Choose
\[
t=D\max\{n^{-2d/((d-1)(j-1))},\epsilon^g n^{-\nu}\}
\]
for a sufficiently large fixed constant \(D\ge1\). For \(n\) above a fixed constant this has \(t\le1\) uniformly for \(\epsilon\le1\). Both expressions inside the maximum in (10) are then at most \(n^{2d/(d-1)}\) multiplied respectively by \(D^{-(j-1)}\) and \(D^{-d}\). Choose \(D\) so that their required powers absorb the constant \(C\) in (10). The resulting polytope has at most \(n\) facets. Restoring \(V_1(K)\) proves (2). The first term is bounded by the second if \(n^{-2(d-j+1)/((d-1)(j-1))}\le\epsilon^g\), equivalently \(n\ge\epsilon^{-a}\), proving (3). This supplies the explicit polynomial cutoff permitted by the historical conjecture. An infimum need not be realized, since we have actually constructed an eligible approximant via the cited theorem.

For later use we give the following stronger version for a polytope presented by its facets. Let \(P=\bigcap_{r=1}^{N} H_r^-\) be a bounded full-dimensional polytope all of whose displayed inequalities define its distinct facets, and let \(P_J=\bigcap_{r\in J}H_r^-\). Whenever \(R_{i,j}(P)\le\epsilon\) and \(N\ge n\ge C\epsilon^{-a}\), there is a subset \(J\subset[N]\) of size at most \(n\) with
\[
P\subset P_J,\qquad d_H(P,P_J)\le C\epsilon^g V_1(P)n^{-\nu}.
\tag{11}
\]
Indeed apply (3) with \(\lfloor n/d\rfloor\), enlarging the fixed threshold and constant. For each approximant halfspace \(\{x:u\cdot x\le s\}\), its threshold satisfies \(s\ge h_P(u)\). Choose a point of \(P\) maximizing \(u\cdot x\). By the standard normal-cone description of a polytope at that point, \(u\) is in the cone generated by the active outward facet normals. Conic Carathéodory reduces the expression to at most \(d\) of them with nonnegative coefficients. The conjunction of their original inequalities implies \(u\cdot x\le h_P(u)\le s\), by evaluating their weighted right-hand sides at the chosen point. Taking the union of these selections for all approximant facets gives at most \(n\) original halfspaces, whose intersection lies between \(P\) and the approximant. No simplicity assumption is necessary. Padding \(J\) with unused indices, if desired, preserves the bound and achieves exactly \(n\) indices.

This subset step is related to Bonnet–Calka–Reitzner's approximation Lemmas 3.2 and 3.4; the selection by normal cones here explicitly works even without their simplicity condition. It is not a novelty claim for conic Carathéodory.

## 4. Full-rank Poisson hyperplane anti-degeneracy

We now turn to a distinct consequence: the removal of the rank restriction in the many-facet/large-content shape bounds of G. Bonnet, P. Calka and M. Reitzner (BCR), *Cells with many facets in a Poisson hyperplane tessellation*, arXiv:1608.07979v1, https://arxiv.org/pdf/1608.07979, Adv. Math. 324 (2018), 203–240, DOI 10.1016/j.aim.2017.11.016. Their Theorems 1.3 and 1.5 establish anti-degeneracy only for \(1\le i<j\le\lceil(d-1)/2\rceil\), based on their elongation approximation Lemma 3.4. We use their probability input, together with (11) and the sharp geometric ratio continuity from the companion paper.

Let \(\Xi\) be a stationary Poisson hyperplane process in \(\mathbb R^d\), intensity parameter \(\rho>0\) and even directional probability measure \(\varphi\) on the unit sphere, under the BCR assumptions. We assume that \(\varphi\) is well spread in their sense: on some spherical cap of positive radius it bounds below a positive multiple of spherical surface area measure. This in particular implies nonconcentration on a great subsphere. Write \(Z\) for the stationary typical cell, \(f(Z)\) for its number of facets, and
\[
\Phi(K)=\int_{S^{d-1}} h_K(u)\,\varphi(du)
\tag{12}
\]
for their content. The parameter \(\rho\) here denotes the quantity denoted \(\gamma\) in BCR; it is not the geometric exponent \(g\) in (1). The typical cell is almost surely a bounded full-dimensional polytope in this setting.

We need the following exact results from BCR:
- Theorem 2.2, formula (2.8) together with (2.6): for a measurable translation- and scale-invariant shape restriction \(S\), and \(n\ge d+1\),
\[
\mathbb P(f(Z)=n,\ Z\in S)=
c_\Xi\frac{(n-d)!}{n!}
\int\mathbf1\{P_n\text{ has }n\text{ facets},\,c(P_n)\in[0,1]^d,\,
\Phi(P_n)<1,\,P_n\in S\}\ d\widetilde\mu^n.
\tag{13}
\]
Here \(P_n\) is the intersection of \(n\) oriented closed halfspaces in the list, each of which defines a facet on the displayed event, and \(c_\Xi=\rho^d/\rho^{(d)}\) is independent of \(n\) and \(S\), with \(\rho^{(d)}\) the cell intensity in their notation. The measure on oriented halfspaces \(\widetilde\mu\) has the parameterization \(dt\,\varphi(du)\) for \(\{x:x\cdot u\le t\}\), exactly as in their (4.2); any fixed measure convention gives the same conclusion with constants. The choice of center \(c(P)\) can be any admissible measurable translation-covariant positively homogeneous center, and we use the Steiner point, which belongs to \(P\).
- The same Theorem 2.2 says \(\Phi(Z)\) and the normalized shape of \(Z\) are independent conditionally on \(f(Z)=n\), and \(\Phi(Z)\mid f(Z)=n\) has the Gamma law of shape \(n-d\) and rate \(\rho\).
- Theorem 4.3 (or Theorem 1.2 of the introduction) yields for all sufficiently large \(n\),
\[
\mathbb P(f(Z)=n)\ge c_\Xi c_\varphi^n n^{-\nu n}
\tag{14}
\]
for a fixed \(c_\varphi>0\), using the well-spread hypothesis and \(\nu=2/(d-1)\).

The companion theorem on intrinsic-volume monomials gives, for arbitrary nested or nonnested convex bodies of positive dimension,
\[
|R_{i,j}(L)-R_{i,j}(K)|
\le C\left(\frac{d_H(L,K)}{\min(V_1(K),V_1(L))}\right)^b,
\qquad b=\min\{1/i-1/j,1/j\},
\tag{15}
\]
when the relative distance is at most one. We need this only for \(K\subset L\) full-dimensional. The proof is independent of stochastic geometry and uses John semiaxes and Steiner relative estimates. See Blake Stone, *Sharp Hausdorff continuity of intrinsic-volume ratios and the complete monomial collapse classification*, January 1, 2027, Theorem 1 and Corollary 2. Immutable companion: https://github.com/blakestone-x/math/blob/eb2936d706a41754bd4ebf7ecf13292a39cafae3/Geometry/BonnetCalkaReitzner-IntrinsicVolumeMonomials-ExactContinuityStratification-SharpHausdorffHolder-20270101/paper.md .

For completeness set
\[
A=\max\left\{a,\ \frac{(1/b-g)_+}{\nu}\right\}>0,\qquad
m=m(\epsilon)=\left\lceil C_1\epsilon^{-A}\right\rceil .
\tag{16}
\]
For sufficiently large fixed \(C_1\) depending only on the dimension and the indices, the following estimates hold. Constants in the probability theorem may additionally depend on \(\varphi\) and the process parameters.

**Theorem 2.** Fix arbitrary \(1\le i<j\le d\). There exist constants \(C,C_1\ge1\), \(\epsilon_0>0\) such that for \(0<\epsilon<\epsilon_0\) and all sufficiently large \(n>2m(\epsilon)\),
\[
\boxed{
\mathbb P(R_{i,j}(Z)\le\epsilon\mid f(Z)=n)
\le C^{n+2m}\epsilon^{g(n-2m)} ((2m)!)^\nu n^{2m}.
}
\tag{17}
\]
In particular, for every fixed sufficiently small \(\epsilon>0\),
\[
\limsup_{n\to\infty}\frac1n\log\mathbb P(R_{i,j}(Z)\le\epsilon\mid f(Z)=n)
\le \log C+g\log\epsilon<0.
\tag{18}
\]
For every \(0<\theta<1/A\), the moving threshold has
\[
\limsup_{n\to\infty}\frac1{n\log n}
\log\mathbb P(R_{i,j}(Z)\le n^{-\theta}\mid f(Z)=n)
\le -g\theta.
\tag{19}
\]
No sharpness of these probabilistic upper exponents is asserted. For every sufficiently small fixed \(\epsilon\),
\[
\lim_{x\to\infty}\mathbb P(R_{i,j}(Z)\le\epsilon\mid\Phi(Z)>x)=0
\tag{20}
\]
as well. In particular the case \((i,j)=(1,d)\) excludes every lower-dimensional degeneration after normalization by \(V_1\).

### 4.1. Bounds on normalized polytopes

First, \(\Phi(K)\ge c_\varphi\operatorname{diam}(K)\). For a diameter chord in direction \(e\), its direction-\(u\) width is \(\operatorname{diam}(K)|u\cdot e|\), hence \(w_K(u)\) is at least this. Evenness of \(\varphi\) expresses (12) as half the integral of \(w_K\). The minimum of \(\int |u\cdot e|\,d\varphi(u)\) over unit \(e\) is strictly positive by continuity, compactness and nonconcentration in great subspheres. We also have \(V_1(K)\le C_d\operatorname{diam}(K)\) by containing-ball monotonicity. Thus any polytope in the normalized integral (13), where \(\Phi(P)<1\), has uniformly bounded diameter, first intrinsic volume, and location, since its Steiner point belongs to \([0,1]^d\cap P\). These constants depend at most on \(d,\varphi\).

Fix such a polytope \(P=P_{[n]}\) whose ratio satisfies \(R_{i,j}(P)\le\epsilon\), where \(n>2m\). The subset approximation (11) with \(n\) in that formula replaced by \(m\), and padding to exactly \(m\), gives a core \(I\subset[n]\) such that
\[
d_H(P,P_I)\le C_2\epsilon^g V_1(P)m^{-\nu}.
\tag{21}
\]
This is applicable because \(m\ge C\epsilon^{-a}\) by (16) and sufficiently large \(C_1\). Every prefix subset \(J\) with \(I\subset J\subset[n]\) has
\(P\subset P_J\subset P_I\), hence also satisfies (21) in place of \(P_I\). All such \(P_J\) are bounded, full-dimensional, and each displayed halfspace in \(J\) is an actual facet of \(P_J\): an original facet's relative-interior point can be chosen with all the other original inequalities strict, and it still certifies a facet when inequalities are removed. Distinct original facets yield distinct irredundant inequalities.

Since \(V_1(P_J)\ge V_1(P)\), the relative distance for (15) is bounded by \(C_2\epsilon^g m^{-\nu}\). Equation (16) ensures \(b(g+A\nu)\ge1\), so (15) gives
\[
R_{i,j}(P_J)\le\epsilon+C(\epsilon^g m^{-\nu})^b\le C_3\epsilon.
\tag{22}
\]
With \(\epsilon_0\) small this is an admissible elongation parameter at most one. All these intermediate polytopes have diameter and \(V_1\) bounded independently of \(\epsilon,n\), by their inclusion in \(P_I\) and (21). Their common containing body \(P_I\) lies in a fixed disk or ball \(B_0\), because \(P\) was uniformly bounded in location. Enlarging \(B_0\) if necessary, this is the same ball for every normalized list, \(\epsilon<\epsilon_0\), \(n>2m\).

### 4.2. Many orders of the bounding facets

Starting at size \(n\), construct removals preserving the core \(I\). Suppose size \(k>2m\) remains, with index subset \(J\supset I\). By (22), apply (11) to \(P_J\) with target \(\lfloor k/2\rfloor\). This target is at least \(m\) and the elongation parameter in that application is a constant times \(\epsilon\), so the cutoff is satisfied by increasing \(C_1\) if needed; the constants are independent of \(k,\epsilon\). Obtain a retained approximation subset \(J_k\subset J\), \(|J_k|\le\lfloor k/2\rfloor\), such that
\[
d_H(P_J,P_{J_k})\le C_4\epsilon^g k^{-\nu}.
\]
The factor \(V_1(P_J)\) has been absorbed in the normalized constant using the uniform bound just proved. Removing any index in \(J\setminus(I\cup J_k)\) gives an intermediate intersection between \(P_J\) and \(P_{J_k}\), so the removal has Hausdorff cost at most \(C_4\epsilon^g k^{-\nu}\). There are at least
\(k-m-\lfloor k/2\rfloor\ge(k-2m)/2\)
such indices.

Continue until \(2m\) indices remain. Order the core \(I\) first, the other \(m\) remaining facets next, and the reversed removal sequence last. Therefore at least
\[
\prod_{k=2m+1}^{n}(k-2m)/2
=2^{-(n-2m)}(n-2m)!
\ge 2^{-n}(n-2m)!
\tag{23}
\]
distinct permutations of the original labeled facets have all the following properties (denote the reordered \(k\)-prefix intersection by \(P_k\)):
- \(P_m=P_I\subset B_0\) is bounded and full dimensional;
- \(P_k\) is bounded, full dimensional and has all its \(k\) displayed facets for every \(m\le k\le n\);
- \(d_H(P_k,P_{k-1})\le C_4\epsilon^g k^{-\nu}\) for \(2m<k\le n\).

These are properties invariant under the choice among the available removal orders. The choice of core or approximation subsets need not be measurable because (23) is a pointwise lower count, and the ordered-list properties are themselves measurable (Hausdorff distances of bounded polytopes and facet conditions are Borel). This is the BCR permutation strategy with the improved ratio exponent and no upper rank restriction. We also avoided any generic-hyperplane assumption in the deterministic selection.

### 4.3. Integrating ordered halfspace lists

For a fixed bounded convex body \(H\), an oriented halfspace \(\{x:u\cdot x\le s\}\) which cuts a facet from \(H\) and changes it by Hausdorff distance at most \(\eta\) must have
\(h_H(u)-\eta\le s\le h_H(u)\).
The lower bound follows by the support-function difference in direction \(u\); the upper bound follows because the halfspace actually cuts the body. Integrating \(s\) and \(u\) gives \(\widetilde\mu\)-measure at most \(\eta\), under the probability-direction convention. This is the elementary one-step estimate BCR use in their Lemma 4.5 and formula (4.2). With another fixed intensity convention it is at most a fixed multiple of \(\eta\), which would only modify \(C\).

Let \(L_n(\epsilon)\) denote the integral on the right of (13) before its probability prefactor, for \(S=\{R_{i,j}\le\epsilon\}\). It is symmetric under permutations of the \(n\) labeled halfspaces. By (23), the fraction of all permutations which satisfy the ordered-list properties is at least \(2^{-n}(n-2m)!/n!\) on this event. Symmetrize the integral by permutations (exactly as BCR Lemma 4.4); then discard the original final size, center, and ratio restrictions on the right, keeping only the ordered-list properties. It follows that
\[
2^{-n}\frac{(n-2m)!}{n!}L_n(\epsilon)
\le \int \mathbf1\{\text{ordered-list properties}\}\,d\widetilde\mu^n.
\tag{24}
\]
The latter integral is bounded by repeated use of the one-step estimate: every step \(k>2m\) cuts an actual new facet from the fixed \(P_{k-1}\) and has Hausdorff cost at most \(\eta_k=C_4\epsilon^g k^{-\nu}\). Iterating Fubini from \(k=n\) to \(2m+1\) multiplies the integral by at most
\[
\prod_{k=2m+1}^n \eta_k
=(C_4\epsilon^g)^{n-2m}(n!/(2m)!)^{-\nu}.
\]
The base list of \(2m\) halfspaces has \(P_m\subset B_0\) and all its \(2m\) inequalities define facets of \(P_{2m}\subset P_m\). Hence each of the first \(2m\) oriented hyperplanes intersects the fixed ball \(B_0\). The \(\widetilde\mu\) measure of such oriented hyperplanes is finite (in the standard convention twice the radius of \(B_0\)). Thus the residual \(2m\)-fold integral is bounded by \(C_5^{2m}\) for a fixed \(C_5\ge1\), independently of \(m,\epsilon,n\). Combining these bounds with (24),
\[
L_n(\epsilon)\le
\frac{2^n n!}{(n-2m)!}
(C_4\epsilon^g)^{n-2m}
(n!/(2m)!)^{-\nu} C_5^{2m}.
\tag{25}
\]

Use the complementary identity (13), then the unconditional lower bound (14) and \(n!\ge(n/e)^n\). The constants \(c_\Xi\) cancel. For \(2m\ge d\) and \(n>2m\), \((n-d)!/(n-2m)!\le n^{2m}\). Thus
\[
\begin{split}
\mathbb P(R_{i,j}(Z)\le\epsilon\mid f(Z)=n)
&\le
\frac{2^n}{c_\varphi^n}
\frac{(n-d)!}{(n-2m)!}(C_4\epsilon^g)^{n-2m}
\frac{((2m)!)^\nu}{(n!)^\nu}\, C_5^{2m}n^{\nu n}\\
&\le C^{n+2m}\epsilon^{g(n-2m)}((2m)!)^\nu n^{2m}.
\end{split}
\]
Increase \(C_1\) so \(2m\ge d\). This proves (17) with \(C\) independent of \(\epsilon,n,m\). Fixing \(\epsilon\) makes \(m\) fixed; dividing its logarithm by \(n\) proves (18), negative after reducing \(\epsilon_0\).

For \(\epsilon=n^{-\theta}\) with \(\theta<1/A\), \(m=O(n^{A\theta})=o(n)\). Taking the logarithm of (17) gives the main term \(-g\theta n\log n\); the correction \(2mg\theta\log n\), the factorial term \(O(m\log(m+1))\), \(2m\log n\) and \(O(n+m)\) are all \(o(n\log n)\). This proves (19). If an event has zero probability the logarithmic upper bound is interpreted with \(\log0=-\infty\).

### 4.4. Large-content shape

Fix \(N\ge d+1\). By (14) choose \(n_0>N\) such that \(\mathbb P(f(Z)=n_0)>0\). By the BCR complementary theorem, conditional on \(f(Z)=n\) the content has gamma density of shape \(n-d\ge1\) and rate \(\rho\). Its upper tail is
\[
e^{-\rho x}\sum_{p=0}^{n-d-1}(\rho x)^p/p!,
\]
by successive integration by parts. The contribution of all \(n\le N\) to \(\mathbb P(\Phi(Z)>x)\) is at most \(e^{-\rho x}\) times a fixed polynomial of degree \(N-d-1\). The term \(n_0\) alone in the denominator is at least a positive constant times \(e^{-\rho x}x^{n_0-d-1}\) for large \(x\). Consequently
\[
\mathbb P(f(Z)\le N\mid\Phi(Z)>x)\longrightarrow0\quad(x\to\infty).
\]
The event \(R_{i,j}(Z)\le\epsilon\) depends only on normalized shape, and BCR prove that normalized shape and \(\Phi\) are independent conditionally on \(f(Z)=n\). Hence the conditional probability of that event under \(\Phi(Z)>x\) is at most
\[
\mathbb P(f(Z)\le N\mid\Phi(Z)>x)
+\sup_{n>N}\mathbb P(R_{i,j}(Z)\le\epsilon\mid f(Z)=n).
\]
For fixed sufficiently small \(\epsilon\), (18) makes the last supremum tend to zero as \(N\to\infty\). First send \(x\to\infty\), then \(N\to\infty\), proving (20) without needing a new asymptotic formula for the large-content probability.

### 4.5. Uniform inradius after normalization

Take \((i,j)=(1,d)\) and \(R_{1,d}=|K|^{1/d}/V_1(K)\). When it exceeds a fixed positive \(\epsilon\), after scaling to \(V_1(K)=1\) the body has volume at least \(\epsilon^d\) and diameter bounded by a dimensional constant (since \(V_1\) controls the length of every contained chord). Its John ellipsoid \(E\subset K\subset c+d(E-c)\) therefore has volume at least \(c_d\epsilon^d\) and largest axes bounded by the diameter. Its smallest semiaxis is at least \(c'_d\epsilon^d\). The inscribed ball of that ellipsoid is inside \(K\), so
\[
\frac{r_{\rm in}(K)}{V_1(K)}\ge c'_d\epsilon^d.
\]
Equations (18) and (20) thus give a fixed positive normalized inradius with probability tending to one conditioned on many facets or on large content. In particular normalized shapes avoid neighborhoods of *every* proper-dimensional convex set, not just the low-dimensional strata covered by BCR's original upper index restriction.

## 5. Related work and exact scope

- Gilles Bonnet, *Polytopal approximation of elongated convex bodies*, Advances in Geometry 18 (2018), 105–114, DOI 10.1515/advgeom-2017-0038; arXiv:1612.04706v1, p.2 immediately after Theorem 1.1. https://arxiv.org/pdf/1612.04706. Their historical conjecture is the geometric target. Their smooth-body asymptotic estimate is already credited; (2)–(3) are nonsmooth nonasymptotic bounds.
- Sunil Arya and David M. Mount, *Optimal Volume-Sensitive Bounds for Polytope Approximation*, Discrete & Computational Geometry 74 (2025), 839–871, DOI 10.1007/s00454-025-00780-z, Theorem 1. https://link.springer.com/article/10.1007/s00454-025-00780-z. The deep volume-sensitive input is entirely theirs. We use exactly its outer approximation, with its minimum-width hypothesis met by the parallel-body regularization.
- Sunil Arya, Guilherme D. da Fonseca and David M. Mount, *Optimal Area-Sensitive Bounds for Polytope Approximation*, SoCG 2012, arXiv:2306.15648, journal DOI 10.1007/s00454-025-00815-5. A close and earlier antecedent for shape-sensitive approximation; the stronger volume-sensitive input is essential to the exponent \(g>1\).
- G. Bonnet, P. Calka and M. Reitzner, *Cells with many facets in a Poisson hyperplane tessellation*, Adv. Math. 324 (2018), 203–240, DOI 10.1016/j.aim.2017.11.016, arXiv:1608.07979v1. https://arxiv.org/pdf/1608.07979. Their Theorem 2.2, Theorem 4.3, Lemmas 3.4, 3.6, 4.4, 4.5 and proof of Theorem 4.2 are the explicit probabilistic and combinatorial antecedents. We extend their anti-degeneracy conclusion beyond the original rank restriction, not the original complementary theorem or original facet-count tail.
- Blake Stone, *Sharp Hausdorff continuity of intrinsic-volume ratios and the complete monomial collapse classification*, January 1, 2027, Corollary 2. This supplies (15).
- R. Schneider, *Convex Bodies: The Brunn–Minkowski Theory*, 2nd expanded edition, Cambridge University Press, 2014. Alexandrov–Fenchel, Steiner, polytope normal cones and mixed-volume background are classical.

The results do not determine the limiting shape of the many-faceted or large-content Poisson hyperplane cell. They do remove the obstruction of any dimensional collapse for the full normalized shape under BCR's well-spread directional law, and quantify small intrinsic-volume ratios. Nor do we claim the elongation exponent \(g\) or finite-facet cutoff \(a\) are best possible; sharpness above pertains only to intrinsic-volume comparison (6), not the approximation rate. The result on Bonnet's conjecture is explicitly an application of the 2025 volume-sensitive approximation theorem. 
