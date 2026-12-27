# Exact centroids and all mixed moments of polygon triangulation polytopes: all lengths, and polynomial computation for all equilateral triangulations

Two independent internal mathematical audits passed; priority provisional.

## 1. Source and priority

Cantarella–Shonkwiler, The symplectic geometry of closed equilateral random walks in 3-space, Ann. Appl. Probab. 26 (2016), 549–596, DOI10.1214/15-AAP1100, arXiv:1310.5924 https://arxiv.org/pdf/1310.5924 . Source Thm21 and immediately following sentence, physical pp21–22, identify marginal chord means/moments with coordinate moments of the triangulation polytope, provide small n tables and ask for general explicit centroids. Source §6 physical p43 repeats explicit centroid question. Thm24 gives tight-rooted confinement small-n tables. Their Eq12 gives classical closed form for return-distance density of equilateral open random walk (Hughes, Moore–Grosberg prior). Prop20 gives second moment k(n−k)/(n−1), credited to Cantarella–Deguchi–Shonkwiler and Millett–Zirbel.

Important later primary prior: Cantarella–Chapman–Reiter–Shonkwiler, Open and closed random walks with fixed edgelengths in R^d, arXiv:1806.00079, direct §6 physical pp22–23 https://arxiv.org/pdf/1806.00079 , explicitly states the equilateral closed-polygon chord density proportional to 4πr² Φ_k(r)Φ_{n−k}(r). Their comparison is to the standard closed-walk distribution, and earlier source CS provides symplectic/action-angle measure and Eq12 ingredient. Accordingly our single-coordinate explicit box-spline formulas are a prior-derived evaluation/general-length geometric transfer, NOT a first derivation of the equilateral chord distribution. In particular the centroid formula from this density is not by itself a new theorem of equivalent strength. The broader computational result is all mixed moments for arbitrary triangulation via exact tree messages, including polynomial arithmetic and rational bit complexity for equilateral lengths and optional common rational diagonal cap. Shonkwiler–Theis DOI10.1137/25M1747610 §6 (arXiv2501.04885v3) already gives exact finite means in fan R=1 via marked zigzag linear extensions; that special case is prior as well. General polytopal spline and sum-product integrals on trees are standard mechanisms, not novel claims.

Conventional searches exact source centroid question, moment polytope chord formulas, tree spline integration, found the explicit CCRS density and tight R=1 recent paper, no exact all mixed moment complexity result; live repo code search exact source triangulation centroid/chord length returned zero. Priority provisional. This companion is distinct from previous source fan sampler, planar measure, permutation convergence, ST curvature and chord asymptotic, but same source program; do not inflate source problem counts or claim priority on already-known ingredients.

## 2. Definitions and all-length one-coordinate formula

A triangulation of an abstract n-gon with fixed strictly positive boundary lengths ℓ_1,...,ℓ_n, satisfying 2 maxℓ_i<Σℓ_i, has n−3 internal diagonals e; its moment polytope P in R^{n−3} consists of nonnegative diagonal lengths satisfying the three triangle inequalities on each triangle. Use ordinary Lebesgue measure on this polytope, normalized by volume. By CS action-angle theorem this is exactly the joint moment-map distribution for normalized symplectic polygon measure. We do not identify it with arbitrary raw induced Hausdorff measure.

Each chosen diagonal separates boundary lengths into subsets A,B each of size at least two (consecutive along boundary). For arbitrary set of positive edge lengths A of size m≥2, write L_A=Σ_{i∈A}ℓ_i, L_S=Σ_{i∈S}ℓ_i. Define
\[
V_A(r)=-\frac{1}{(m-2)!}
\sum_{S\subseteq A}(-1)^{|S|}(r+L_A-2L_S)_+^{m-2},\qquad r>0. \tag{1}
\]
At exponent zero, truncated power is indicator of strictly positive argument; choices of values at the finite knots do not affect integrals. This is a nonnegative compactly supported piecewise polynomial, with support closure [max(0,2 max_{i∈A}ℓ_i−L_A),L_A]. When m=2, it is the indicator of the interval between absolute difference and sum (away from endpoints). Then the marginal density of diagonal e is exactly
\[
\boxed{p_e(r)=\frac{V_A(r)V_B(r)}{\int_0^\infty V_A(t)V_B(t)\,dt}.} \tag{2}
\]
Hence every coordinate marginal moment, including expectation (centroid), is
\[
\mathbb E d_e^p =
\frac{\int_0^\infty r^p V_A(r)V_B(r)\,dr}{\int_0^\infty V_A(r)V_B(r)\,dr},\quad p\ge0. \tag{3}
\]
There is no unresolved integration in this formula: sort the nonnegative knots −L_A+2L_S, −L_B+2L_S together with 0 and min(L_A,L_B); on each interval [u,v] multiply the explicit polynomials in (1), giving Σ c_j r^j. Each integral contributes Σ c_j (v^{p+j+1}−u^{p+j+1})/(p+j+1). The centroid uses p=1. Coincident knots are consolidated, no generic-length perturbation needed. Formula is finite for all A and B. For equilateral lengths group terms by |S| with binomial coefficients, giving O(n) knots, polynomial arithmetic direct evaluation of any integer-order marginal moment.

### Geometric normalization proof

Let triangle indicator K(s,t,r)=1_{|s−t|≤r≤s+t}. Root the dual tree of triangles (augmented by a boundary leaf at each original side) at the chosen diagonal. Each side is a rooted binary tree representing subtended boundary lengths A or B. Define subtree message V_A(r) as its internal-diagonal slice volume at fixed attachment length r; if A consists of one boundary side i, interpret its message as the atom δ_{ℓ_i}. For an internal triangle with child subtrees A_1,A_2, Fubini gives
\[
V_{A_1\cup A_2}(r)=\int\!\int K(s,t,r)V_{A_1}(ds)V_{A_2}(dt), \tag{4}
\]
where internal-child messages are multiplied by Lebesgue ds or dt and leaves are atoms. Thus V_A is computed without assuming any probability relation. At the chosen central diagonal the full slice volume is the product V_A(r)V_B(r), proving (2) once (1) identified.

For that identification, take independent isotropic random vectors in R³ of lengths ℓ_i. Their sum for subtree A has radial law R_A. Write the measure w_A(dr)=r^{-1}P(R_A∈dr) on (0,∞); for a singleton w_i=δ_{ℓ_i}/ℓ_i. For at least two summands radial law is absolutely continuous, since conditional on two independent directions a dot product is continuous uniform on [-1,1]; recursion below shows no atom at r=0 including equal lengths. For independent isotropic summands of radial lengths s,t>0, the radius of sum has density r/(2st) on triangle interval. Therefore
\[
w_{A_1\cup A_2}(r)=\tfrac12\int\!\int K(s,t,r)w_{A_1}(ds)w_{A_2}(dt).
\]
All integrals finite: base leaf finite and recursion bounded by products of total masses, compact support. Comparing to (4) inductively gives
\[
V_A=2^{m-1}\Big(\prod_{i\in A}\ell_i\Big)w_A
\]
as density for m≥2 or measure for m=1. This also shows independence of unweighted message of the chosen binary triangulation within A.

By isotropy a coordinate Z_A of the vector sum has density
\[
f_A(z)=\frac1{(m-1)!\prod_{i\in A}(2\ell_i)}
\sum_{S\subseteq A}(-1)^{|S|}(z+L_A-2L_S)_+^{m-1}.
\]
Indeed each coordinate is independent uniform on [−ℓ_i,ℓ_i] (unit sphere R³), and inclusion-exclusion computes volume of the box truncated by sum ≤z+L_A (differentiate its CDF). This is the classical one-dimensional uniform-convolution box spline. Given R_A=r>0, projection is uniform on [−r,r], so for z>0, f_A(z)=\tfrac12∫_{z}^\infty w_A(r)dr. Since w_A has an integrable density for m≥2, differentiation a.e. gives w_A(r)=−2 f_A'(r). Substitute into the previous scaled message to obtain exactly (1). This recovers CCRS equilateral chord density and generalizes its explicit evaluation by geometry, without ambiguity about measure normalization.

Support positivity: for two fixed lengths, radial density is strictly positive in the interior of triangle interval. By induction, sum of independent isotropic random vectors has radial density positive almost everywhere in the open interval (max(0,2 maxℓ−Σℓ),Σℓ): the open triangle intervals over radii in the interior of support of partial sum cover this target interval, with positive open choices of partial radius. The singleton case works directly. For A and B, strict original polygon inequality implies each lower endpoint is strictly less than other side's upper endpoint; each interval itself has positive length. Their interiors overlap, so (2) denominator strictly positive. This argument also establishes full-dimensional positive Lebesgue volume for each triangulation P (by Fubini) without generic edge-length assumptions. Degenerate equality case excluded.

As a sanity check, exact rational implementation of (1)–(3), grouping unit-length subset terms by size and integrating polynomial coefficients using BigInt rational arithmetic, reproduces all Thm21 n=4,...,8 rows: n4 1; n5 17/15 twice; n6 7/6,5/4,7/6; n7 461/385,46/35,46/35,461/385; n8 73/60,1307/960,7/5,1307/960,73/60. New exact values for n9 first three distinct entries 112121/91035,42353/30345,133337/91035, symmetric; n10 6091/4900,111499/78400,1059/700,24197/15680, symmetric. These tests are only independent checks of the normalization, not the general proof.

## 3. All mixed moments by weighted tree convolution

Given arbitrary nonnegative integer exponents p_e for internal edges, and optional caps b_e>0, want the exact integral
\[
I(p)=\int_P \prod_e d_e^{p_e}1_{d_e\le b_e}\,d\mathbf d.
\]
Take any boundary leaf as root; orient all internal edges toward the root, leaving n−2 triangle vertices of indegree two plus parent edge. For each leaf message use δ_{ℓ_i}; on a triangle compute (4) with current child messages; for each internal outgoing edge e multiply its outgoing density at r by r^{p_e}1_{r≤b_e}. At the last triangle evaluate combined message at the final fixed boundary length, with no additional factor there. Fubini/Tonelli prove it equals I(p), because every internal length is integrated exactly once. The volume uses all p=0 and same caps. When volume>0, dividing yields normalized mixed moments for the capped polytope. If volume zero, algorithm returns unnormalized zero; no claim for lower-dimensional normalized measure. n3 is a point if triangle inequalities strict; dimension-zero convention volume1 and no internal moments. For n≥4 at least one root child message is an ordinary density, so final message is continuous before evaluation (dominated convergence and integration against a density); no endpoint convention ambiguity for the final scalar. Child endpoints may be assigned either value as they are integrated except for genuine boundary atoms which are kept exact.

The computational insight is the following exact decomposition, for s,t,r≥0:
\[
K(s,t,r)=1-1_{s+t<r}-1_{s-t>r}-1_{t-s>r}.
\]
Indeed three failure events are disjoint for nonnegative variables. Thus the triangle integration of two positive finite messages is their total mass product minus three univariate convolution CDF/tail integrals; reflect one or the other child for difference laws. This avoids multivariate polytope decomposition and handles arbitrary planar triangulations. Leaves may be delta measures; convolution with deltas is translation/reflection and with two deltas is a single atom. For other messages they are compactly supported piecewise polynomial densities. A convolution of two polynomial pieces supported on intervals [a,b],[c,d] has integral
\[
\int_{\max(a,z-d)}^{\min(b,z-c)}P(s)Q(z-s)\,ds
\]
if lower<upper, otherwise zero. Its breakpoints in z lie in {a+c,a+d,b+c,b+d}; on each interval endpoint branches are affine, giving an explicit polynomial in z by ordinary binomial expansion and integration of powers. Reflection only negates knots. CDF/tail integration preserves knots and raises degree by at most one. A triangle combined message before outgoing weight therefore has knots only at pairwise signed sums/differences of child knots, as well as 0 for restricting positive radii; multiplication by monomial and cap preserves these except adding the cap location. Total support bounded by sum of subtree boundary lengths, because triangle output length ≤s+t; eventual cancellation after the last knot is exact. No half-parameter knots needed.

This gives a finite exact algorithm for arbitrary real lengths/caps using arithmetic and comparisons (number of knots can be exponential for arbitrary unstructured lengths). It computes any specified mixed moment, not just product of individual means. Alternatively all desired moments of fixed order can be obtained by repeated runs.

## 4. Polynomial arithmetic and bit complexity for all equilateral triangulations

For ℓ_i=1, uncapped, each subtree unweighted or weighted message has integer knots with absolute value ≤number of its boundary leaves; after restriction to positive support at most O(n) knots. If all internal caps equal a single fixed real R (or some absent), child-knot induction shows every breakpoint is of form a+bR with integers |a|,|b|≤n, because leaf atoms are at1, zero is allowed and each cap adds R; the sets of edges/leaf counts in two child subtrees are disjoint, so additions and differences increase the coefficient absolute count only additively. Thus O(n²) knots even if R is arbitrary real or supplied as part of input. For a fan, common cap R is precisely standard rooted spherical confinement (with necessary R≥1 for original boundary radii). For other triangulations it is a different diagonal cap restriction, not claimed to be geometric root confinement. R>n may be truncated to n because no radius exceeds its subtree edge count.

Let P_total=Σ_e p_e and D=n+P_total+3. Each subtree degree bounded by the number of integrated internal diagonals + total powers in that subtree: triangle convolution may add at most two degree units for two ordinary child densities (one integration in convolution and one CDF); if one child is a singleton, at most one; if two singleton leaves, output is degree zero indicator. The number of these integrated ordinary child variables equals precisely count of internal descendants. Outgoing monomial adds its exponent. Thus all degrees≤D. Computing a piece-pair convolution uses polynomial arithmetic in D: expand Q(z−s) by binomial theorem, multiply by P(s), integrate polynomial in s, substitute affine endpoints and expand as polynomial in z. Pairwise piece counts polynomial in n, each pair creates at most four knots, aggregate by sorted candidate set. CDF integration, reflections and multiplication likewise polynomial. With O(n) triangle vertices, each specified mixed integral is therefore computable in polynomially many exact arithmetic operations in n+D. This includes the full centroid (n−3 first moments, plus volume) and all mixed moments up to any fixed total order (there are polynomially many multiindices for fixed order). No claim of polynomial cost in the binary length of arbitrarily huge degree p_e or exponential number of output moments.

If R is rational R=A/Q, positive integers in lowest terms (uncapped set Q=1), exact rational computation also has polynomial bit complexity in n+D+bitlength(R). After truncating R≤n, every knot is an integer multiple of 1/Q of magnitude O(n), so knot numerator bit size O(log n+log Q). We explain coefficient bounds in ordinary monomial basis to ensure no hidden denominator blowup. In one triangle convolution piece pair the only new denominators are from shifts by these knots (powers ≤D+2 of Q) and integrals of powers (integers ≤D+2 dividing (D+2)!). The convolution density and its CDF each use one integration, and endpoint substitution and continuity constants use only a bounded number of shifts. The operation therefore maps input coefficient common denominators Q^{u_i}((D+2)!)^{v_i} to a common denominator dividing Q^{u_1+u_2+C D}((D+2)!)^{v_1+v_2+C}, with absolute C (e.g. count all shifts from two integrations, two endpoint branches, and expansion). This holds simultaneously across all piece pairs because every knot denominator divides Q; sums over pairs do not generate independent denominators. Reflections, monomial multiplication and cap add none. Across O(n) disjoint-subtree combination steps, coefficient common denominator divides Q^{O(nD)}((D+2)!)^{O(n)}, and its bit size is polynomial.

For absolute coefficient magnitudes, in each piece pair each shift by a knot of magnitude≤2n increases coefficients by factor at most (D+3)2^{D+3}(1+2n)^{D+3}; integration divisors ≥1 do not increase magnitude; products and sums introduce factors polynomial in D and number O(n^4) of piece pairs. Thus every triangle output coefficient magnitude is at most exp(O(D log(n+2)+log(D+2))) times a polynomial in n, multiplied by the maxima of 1 and input coefficient magnitudes for both child subtrees. The same bound covers intermediate antiderivative coefficients, continuity evaluation and final root evaluation. Taking logarithms and summing over O(n) triangle vertices bounds all coefficient numerator bit sizes polynomially after incorporating the common denominator bound. Standard exact rational integer arithmetic and comparisons therefore yield polynomial total bit cost for rational common cap and equilateral lengths, with total degree parameter measured by its value (unary). The same reasoning extends to a fixed finite alphabet of rational edge lengths and cap values (knots bounded integer combinations with fixed alphabet size, polynomial count), but no full arbitrary-binary-length polynomial bound is claimed.

## 5. Scope and independent audit

Arbitrary-length explicit centroid/marginal moments are prior-derived from known chord density ingredients with new direct subtree normalization proof; the genuinely distinct additional computational theorem is exact all mixed moments and polynomial-time evaluation for equilateral (and common rational cap) arbitrary triangulations. Source is about action-angle polytope measure, not Euclidean polygon interior centroid. No arbitrary-polytope centroid complexity claim, no general #P contradiction, no priority claim on transfer operators or classical sum-product algorithms. Curvature monotonicity in confinement radius remains unproved here. Independent review should verify source CCRS prior, subtree-volume normalization, signed triangle disjointness, cap knot count, degree/bit complexity and zero-volume conventions. No public edits.
