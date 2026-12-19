# Six-mark arithmetic mean convergence for projective monomial curves

December 19, 2026 UTC. Independently internally audited.

Let G_b be the number of minimal homogeneous binomial generators for a uniformly chosen primitive ordered sextuple (0,p1,p2,p3,p4,b), and G its Haar-and-weight distributional limit (3835, 3880). Then E G_b→E G through all positive integer degrees. There is no assumption on internal or endpoint spacing. The proof concerns the first mean, not higher moments or the corresponding arithmetic mean for seven or more locations.

## Notation and deterministic edges

Let R=max(1,λ_4(b^{-1/4} L_b)) for the standard congruence kernel, and X=b^{1/4}R. For all dyadic R-shells choose shortest dual numerator radius U≈b^{3/4}/R with a sufficiently large constant. Thus U≪b^{3/4}, X≈b/U. At exact order ℓ|b set U'=C Uℓ/b, disregard orders with U'<1, and match all coordinates by one unit h modulo ℓ to a lattice y≡hx mod ℓ in mark/numerator coordinates. All appearances of b^{o(1)} below consist of bounded divisor and logarithmic powers; fixed small constant shifts of power-exponent constraints are interpreted as O(1/log b).

Use the spanning-tree edge model, short height bound 2b, and one-/two-coordinate clearance from 3896. Stop each edge with original chosen representatives, then, only in exceptional edge estimates, change these representatives using the cluster cap moves: those moves never affect far coefficients, and preserve the common-variable component and total degree. Edge classes remain injectively determined by differences of the new representatives, as their supports remain disjoint. If several pivot or rank classes overlap, sum upper bounds.

Consider the responsibility of a single endpoint cluster of k=3 or 4 interior locations near true zero within width b^{1-u0}; assume all other coordinates are at distance ≥η b from the cluster. For k=4 there are no other interior locations. For bilateral/central applications k=3 outside lies either in the opposite strip or in the central window. At a short edge H≤C X/η there are O(η^{-4}R⁴) difference vectors in the congruence lattice ball. For tall edges choose one fat pivot per sign support, at least fixed dimension constant times H. Centrals are individually O(X/η) by the one-pivot argument in 3889; an opposite-cluster fat pair is impossible by two-pivot clearance at a gap ≫b, as in 3896. Thus charge the edge to a cluster with both fat pivots there, including the true endpoint. Every far coordinate is O(X/η) on such an edge by two-coordinate clearance between it and a fat pivot separated by ≫η b. The single-pivot clearance at a lower mark p individually bounds its exponent by O(Xb/p). For short edges, every active coefficient is already O(X/η), so exceptional cap counting works also there. For k=4 the opposite true endpoint is O(X) directly by summing the weight relation and the individual bounds, and we may take η constant.

Write A for the dyadic width of the greatest lower mark, B for the second-greatest, and C for the third-greatest in case k=4. In each case the actual mark exceeds half its width. Put α=A/b, β=B/b, γ=C/b. The following lists the inflated rectangular fractions for tall edges after eliminating both fat pivots and solving the slab on the opposite true endpoint. A far active coordinate has additional η^{-1} loss but no small fraction:
- k=3, highest pivot is the largest lower mark: (α,α,1); pivot gap n≤A.
- k=3, both pivots among the three bottom locations (including zero): (α,β,1); n≤B.
- k=4, highest pivot is the largest lower mark: (α,α,α); n≤A.
- k=4, highest pivot is the second-largest lower mark: (α,β,β); n≤B.
- k=4, pivots among the three bottom locations: (α,β,γ); n≤C.

Indeed, when a mark is a fat pivot its individual bound gives H≪Xb/p at its scale, bounding every surviving coordinate except those with a superior already-individual bound. When a larger mark is not used as a pivot its individual bound still applies; this leaves exactly the displayed number of inflated lower widths. In every case for gap n, let S=max(1,λ_4(n^{-1/4}K_n)) be the normalized last minimum of the alternate projected index-n kernel and Y=n^{1/4}S. The midpoint two-pivot argument gives H≪bY/n and slab row coefficient at the opposite true endpoint ≥1/2, so the Voronoi box count in 3896 gives the edge bound
\[
 \ll \eta^{-4} (\gamma_1\gamma_2\gamma_3)^{-1}(b/n)^{3/4}(R^3S+S^4).
\]
The gap-free short class uses the largest-pivot category with a dummy width A instead of a gap, i.e. all low widths A.

## Good shell averages

With any named pivot pair, difference one original mark to its gap with width N≤ its category's pivot width, doubling the numerator box if needed. The remaining restricted widths are those in the preceding list, with product b³γ1γ2γ3 (the far mark's unrestricted width in k=3 contributes b). The remaining condition counts the gap with width N; for short edges instead use the low width A and require no specific gap. Rank-two shapes contribute
\[
 b^{o(1)} R_{\rm shell}^{-4} \gamma_1\gamma_2\gamma_3 N/b
\]
to probability. Indeed sum over units the narrow gap count O(U'N), multiply each rank-two factor O(U'W/ℓ), and in k=3 allow O(U) choices for the outside mark. For a chain of rank-one original nested boxes, replace the j factors in the narrow chain (including gap) by their standard ray bound O(b^{o(1)} (U')^{j-1}N), and keep outer rank-two factors. The error-to-main ratio is at most the reciprocal of U times the product of the j−1 corresponding small fractions. This follows by dividing the respective expressions and summing g=b/ℓ (or directly using the shrink of each occurrence of U' compared with U, as in 3896/3899). Rank-two status of an original box survives padding, and a rank-one chain which upgrades to rank two after padding has only better bounds with the upgraded classification. Therefore call a sample good whenever all boxes needed are rank two or the rank-one ratio is O(1). In k=3, all A-ray bad thresholds are U<α^{-2} or U<(αβ)^{-1} respectively, and in the mixed B-ray/A-rank-two case U<β^{-1}. For k=4 highest A, no all-A-ray threshold is needed in the exceptional analysis; with A-rank-two, B-ray bad thresholds U<β^{-2} or U<(βγ)^{-1} apply to the last two rows; a C-ray with B-rank-two can be bad only if U<γ^{-1}. A chosen original witness suffices, since overcounting over possible witnesses preserves each upper bound.

Consequently E[R⁴; good and gap bin]≪b^{o(1)}γ1γ2γ3 N/b after summing logarithmically many R-shells. For S, the 3891/3896 conditional moment lemma applies exactly: at fixed gap n, all freely sampled interval widths are ≥n, including the lower/free pivot width when both are interior; after replacing the two true-endpoint coefficients by b and the negative pivot via a bounded unimodular change, the nonfixed coefficients are an invertible integer triangular image of free marks. Their residue point masses are O(ℓ^{-3}) at every ℓ|n. The fixed coefficient is b up to sign, and there are O(b³γ1γ2γ3) original choices for any fixed n. The moment is O(b^{o(1)}(1+gcd(n,b)²/n)), and the last fraction sums to O(Nτ(b)) on each dyadic gap bin. Thus S⁴ has the same weighted expectation bound as R⁴ without any good restriction. Hölder gives the same bound for R³S. Multiplying by the deterministic edge count yields η^{-4}b^{o(1)}(N/b)^{1/4}; summing gaps and low widths gives η^{-4}b^{-u0/4+o(1)}. The short good bound from the dummy category is smaller. Dyadic shells, mark width choices and gap choices cost logarithms only; on the good short class no alternate lattice is required.

## Ray charges and the localized two-cap gain

Use the weighted ray estimate in 3896/3899: for L_H=min(U'/|x0|,H/y0) and any s≥2, the sum over rays and multipliers of gcd(y0,b) L_H^s is ≪ b^{o(1)}H(U')^{s-1}; this follows by the bound O(b^{o(1)}U'H/t²) for its weighted tails. On a ray the positive marks are t_i y0. The congruence at the last uncapped cluster coordinate in the height box costs O(gcd(t_i y0,b)), using gcd(t_i y0,b)≤gcd(t_i,b)gcd(y0,b) and Σ_{t≤L}gcd(t,b)≤Lτ(b). A far, unrestricted mark's choices O(U) times its unchanged exponent width O(X/η) give O(b/η). A rank-two outer width W's O(U'W/ℓ) choices times its unchanged exponent width O(Xb/W) give O(b). These are products of pointwise upper bounds, not independence hypotheses.

We will use the following refined local two-cap estimate. For normalized 0<q1<q2<n with q2≤D≤n/2, cap q1 by D via the 0,q1,q2 circuit, and cap q2 by O(Λ) via the geometric move of 3897, using n−q2≥n/2. Both moves decrease the sum of the two free exponents, hence coexist. The summed cap product for all such pairs at n is
\[
 \ll n^{o(1)}(D^3\sqrt n+D^2 n).
\]
To prove it, split by V≈n/Λ≤O(√n); the two-width exact-order estimate of 3897 (use both widths D, without reflecting or changing the first width) counts O(n^{o(1)}[D²V²/n+DV]) primitive pairs. Multiply by Dn/V and sum dyadic V. The exact gcd strata preserve q2≤n/2, and one sums the same power expressions with D,n divided by each divisor, so the bound remains valid for unnormalized pairs. Hence for t3≤L_H and the first two multiplicities ≤L_J, when the actual third mark exceeds H/2 and J≤H/4, the summed cap products times gcd(t3 y0,b) are
\[
 \ll b^{o(1)}\gcd(y0,b)(L_J^3 L_H^{3/2}+L_J^2 L_H^2).
\]
The comparability t3 y0>H/2 gives L_J≤(2J/H)L_H and t1,t2≤t3/2. Compare two other bounds for the same sum: the unrestricted local two-cap bound of 3897 gives ≪b^{o(1)}gcd(y0,b)L_H^4 (sum at fixed t3 is O(t3^{3+o(1)})); direct chain circuits cap the first by t2 and second by t3 and give ≪b^{o(1)}gcd(y0,b)L_J^3 L_H². For these direct moves, first cap the low coordinate and then the next, which does not alter the first, or note that both decrease total free sum. Analogous four-ray recursion uses the accompanying tiny four-mark theorem: with all marks on a ray and t4≤L_A, sum over the first three is O(t4^{4+o(1)}), so the weighted sum is ≪b^{o(1)}gcd(y0,b)L_A^5.

## Exceptional exhaustion

Suppress b^{o(1)} and η^{-1} factors, the latter appearing only from the single far-coordinate cancellation in k=3. All four marks on a ray: the L_A^5 recursion yields A U^4/b⁴≤A/b for k=4. This does not require a good threshold or a small-width lower cutoff.

With just the bottom two marks on a ray (k=3 with width B or k=4 with width C), cap the first by the second multiplicity, solve the second congruence, and use the weighted count with L_W³ for W=B or C. Two other coordinates, unrestricted or rank-two, cancel to b², yielding W U²/b². With U≤min(O(b^{3/4}),b/W), this is at most min(O(W b^{-1/2}),1/W)≪b^{-1/4}.

Next a three-ray group: its largest mark has width H and second-largest width J. In k=3 this means H=A,J=B and the remaining coordinate is far/unrestricted, while in k=4 (A-box rank two, B-box rank one) H=B,J=C and the fourth mark is rank-two. In both cases the unused coordinate cancels to b. The large-pivot exception U<(H/b)^{-2} has cost H U³/b³ by the unrestricted local L_H⁴ recursion. It is bounded by min(O(H b^{-3/4}),b³/H⁵)≪b^{-1/8}. The same argument covers short edges in k=3 (short in k=4 is already in the four-ray or good category).

For the small-pivot exception U< b²/(HJ), set a=log_b H, h=log_b J and v=log_b U. The unrestricted and direct local counts give exponents
\[
 E_1=a+3v-3,\qquad E_2=3h-2a+4v-3
\]
for the cost, using weighted ray tail summation. If both are nonnegative, a≥3−3v and E2≤3−5a+v by h≤2−a−v, so a≤(3+v)/5. As v≤3/4, equality throughout is forced: (a,h,v)=(3/4,1/2,3/4). At that point J≤H/4 for all large b. The two localized cap terms give exponents E3=3h−2a+(7/2)v−3 and E4=2h−a+3v−3, strictly negative there (−3/8,−1/2). For an explicit margin take δ=1/100. If E1,E2≥−δ, then a≥3−3v−δ and a≤(3+v+δ)/5. Hence v≥3/4−3δ/8, a≥3/4−δ and a≤3/4+δ/5, and h≤1/2+11δ/8. In particular h<a by a fixed gap and E3≤−3/8+49δ/8, E4≤−1/2+15δ/4, both below −δ. Constant factors give only O(1/log b) perturbations and do not affect a fixed negative power. This exhausts every nested possibility with a nontrivial exceptional ray.

## Endpoint removal

Use the central-window first-moment convergence of 3889 at a sufficiently small fixed exponent u0, and choose u0>u1>u2>u3>u4>u5>0 decreasing by factors greater than 100. Among the five disjoint annuli in the distance of a mark from its nearest endpoint with boundaries b^{-u_j} and b^{-u_{j+1}}, some is empty because there are only four interior marks. Use half-open annuli with exact ties put on a consistent neighboring side; choose u0 slightly less than a proved central-window exponent so that one mark remains in the near cluster in the excluded region. For an empty annulus all marks are either in near strips of width b^{1-u_j} or central with η=b^{-u_{j+1}}. For long edges the responsible fat pivots lie in a single cluster; if that cluster has at most two internal marks, use 3896 and 3891 with the far-clearance bounds for the opposite cluster as well. If it has three or four, use the proof above and drop arithmetic restrictions on far marks. Short edges may be charged to any nonempty near cluster. For all classes the preceding proofs lose at most a fixed fourth power of η^{-1} (in the short count or slab), while good averages gain b^{-u_j/4} or the earlier lower-cluster b^{-u_j/4}. The exceptional fixed-power gains from two- and three-ray groups are likewise retained by choosing the original u0 small enough. Four-ray exceptions gain A/b≤O(b^{-u_j}) and do not require an η loss. The excluded region therefore contributes o(1); the central-window theorem proves convergence. No larger-dimension arithmetic mean or limiting variance is inferred.

Reference basis: the [Haar mean](../higher-mark-finite-haar-generator-mean-3880/theorem.md), exact-order estimates of 3883, [shrinking-window mean](../higher-mark-shrinking-endpoint-windows-3889/theorem.md), [isolated strip](../higher-mark-isolated-endpoint-strip-3891/theorem.md), [bilateral cluster and projected pivot bounds](../higher-mark-multiple-endpoint-cluster-bounds-3896/theorem.md), [three-mark local caps](../three-near-mark-unrestricted-tiny-cluster-3897/theorem.md), [five-mark convergence](../five-mark-unrestricted-mean-convergence-3899/theorem.md), and [four-mark local caps](../four-near-mark-tiny-cluster-3907/theorem.md). The localized mixed-corner charge and four-ray recursion are essential; neither an ambient width lower cutoff nor unweighted high-order Markov bound suffices.

Run `node check-shells.cjs` for exact shell exponents, exact order ratio and gcd gap moment regressions; the analytic proof supplies their general validity.


Run `node check.cjs` for 1,989,987 mixed-corner checks, 33,369 each of two-/three-ray upper checks, 1,158 exact-order checks and 7,260 rational gap sums. These supplement the analytic argument. No external peer review or priority is claimed.
