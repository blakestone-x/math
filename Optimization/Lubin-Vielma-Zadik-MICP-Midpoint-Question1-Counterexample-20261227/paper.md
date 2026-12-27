# The midpoint lemma is not sufficient for mixed-integer convex representability: a compact star-shaped regular-closed counterexample

27 December 2026. Two independent internal mathematical/source audits passed; priority provisional. This is an explicit answer to one of the original open questions, using the very recent compact-set characterization as an essential credited input; no novelty claim for that characterization or external acceptance.

## 1. Exact open question and prior

M. Lubin, J. P. Vielma, I. Zadik, *Mixed-integer convex representability*, Mathematics of Operations Research (2022), arXiv:1706.05135, https://arxiv.org/pdf/1706.05135 . Definition1.1 defines MICP representation as the projection onto x of a closed convex set M in x, continuous auxiliary y and integer auxiliary z, intersected with z∈Z^d. Lemma4.1 (physical p12) proves that if S has w points with all distinct-pair midpoints outside S, then its integer-variable rank is at least ceil(log2 w), by parity of the integer witnesses. In particular arbitrary-size finite pairwise midpoint-incompatible subsets exclude MICP representability. Section7 Conclusion, physical p33, lists Question1: whether that necessary midpoint condition is also sufficient. We answer this question negatively even among compact, star-shaped, regular-closed planar sets with nonempty interior, with the stronger property that their entire midpoint-incompatibility graph is bipartite.

The nonrepresentability proof uses T. Xu, L. Wei, K. Yu, *A characterization of compact mixed-integer convex representable sets*, arXiv:2612.03152v2, 3 December 2026, https://arxiv.org/pdf/2612.03152v2 . Their Theorem2.1 proves that an arbitrary compact S is MICP representable **if and only if** it is a finite union of compact convex sets (equivalently admits a compact pure binary formulation). Their result solves Lubin–Vielma–Zadik Conclusion Question2, and is prior, not a result of this note. Direct full paper checked: their flatness argument is summarized below; their example {0}∪{1/k:k≥1} is not a counterexample to midpoint sufficiency, since its subset {2^−k:k≥1} is infinitely midpoint-incompatible (average two distinct powers gives an odd numerator >1 over a power of two, not a reciprocal integer). Their separately stated unbounded epigraph ceiling Example3.4 is MICP-representable but not a finite convex union, so also not the present Q1 counterexample. Their compact theorem is the new tool that makes the negative Q1 answer straightforward; the paper does not state or construct the present bounded midpoint-compatibility example.

## 2. A simple compact disconnected example, and the stronger connected one

The simplest example already works: take the closed unit disk B⊂R² and points just outside its boundary on rays at angles θ_n=2^−n, with radial excess δ_n=θ_n²/1000. Their pairwise midpoints are all inside B: for n<m, angular gap ≥θ_n/2, and the norm of the midpoint of the corresponding unit vectors is cos(gap/2)≤1−gap²/12, while radial perturbation changes the norm by at most δ_n<gap²/12. The union of B and these points is compact because the exterior points converge to (1,0)∈B. Its midpoint-incompatibility graph is bipartite, with classes B and the exterior points, but it cannot be covered by finitely many convex subsets because every exterior point is isolated in the set. The recent compact characterization excludes MICP representation.

A stronger result avoids disconnectedness and isolated points entirely. Let v(θ)=(cos θ,sin θ), and set explicit constants
\[
 c=\frac1{1000},\quad t_*=\frac1{4000},\quad \eta=\frac1{400000}.
\]
For each n≥1 let θ_n=2^−n, δ_n=c θ_n², w_n=η θ_n, tip x_n=(1+δ_n)v(θ_n), and the full-dimensional convex quadrilateral
\[
 C_n=\operatorname{conv}\{0,x_n,v(\theta_n-w_n),v(\theta_n+w_n)\}.
\]
Define
\[
 S=B\cup\bigcup_{n\ge1} C_n . \tag{1}
\]

**Theorem.** S is compact, star-shaped about 0, path connected, regular closed (the closure of its nonempty interior), and its midpoint-incompatibility graph has chromatic number exactly two, in particular clique number two. But no finite collection of convex subsets of S covers S. Consequently S is not MICP representable, even with unrestricted continuous and integer auxiliary variables and no rationality restriction. Hence the midpoint lemma necessary condition, even the stronger finite-compatible-color condition suggested by its parity proof, is not sufficient.

### Proof of geometry and midpoint compatibility

The angle of every nonzero point of C_n is in the closed interval
I_n=[θ_n−w_n, θ_n+w_n]. Indeed this convex hull is contained in the convex cone between its two extreme rays (angular width <π). Its norm is at most 1+δ_n by convexity of the norm. The intervals I_n are disjoint, ordered toward 0, since θ_{n+1}=θ_n/2 and η<1/3. The sets C_n are compact, contain 0, and each is full-dimensional because its two distinct unit vertices are not collinear with 0. All points of S have uniformly bounded norm. To see closedness, any sequence in S either has a subsequence in B or finitely many fixed C_n, which are closed, or occurs in C_{n_k} with n_k→∞, whose norms are bounded by 1+δ_{n_k}→1; any limiting point then belongs to B. Thus S is compact. Each defining convex set contains 0, proving star-shapedness and path connectedness. Each is the closure of its interior (nonempty, full-dimensional convex), so every point of their union is in the closure of int S. Since the union is closed, S is regular closed.

Color B with color 0; color S\B with color 1. Any two color-0 points have midpoint in B. Two color-1 points in the same C_n have midpoint in C_n. For two color-1 points a,b in different C_n,C_m with n<m, write a=r_a v(α), b=r_b v(β) with 1<r_a≤1+δ_n, 1<r_b≤1+δ_m. Their angular separation Δ=α−β satisfies
\[
\Delta\ge\theta_n-\theta_m-w_n-w_m
 \ge(1/2-3\eta/2)\theta_n
 \ge3\theta_n/8,
\]
and is less than 1. By the triangle inequality,
\[
\left\|\frac{a+b}{2}\right\|
\le\cos(\Delta/2)+\frac{(r_a-1)+(r_b-1)}2
\le1-\Delta^2/12+\delta_n<1 .
\]
Here cos u≤1−u²/3 for 0≤u≤1 follows, e.g., from its alternating Taylor expansion through fourth order, and δ_n=θ_n²/1000 <(3θ_n/8)²/12. Thus all same-color midpoints belong to S; midpoint incompatibility has a proper 2-coloring and no clique of size 3.

For completeness there is at least one edge. Set b=v(θ_1+θ_1/100)∈B and a=x_1. Their midpoint has positive component along v(θ_1) equal to [(1+δ_1)+cos(θ_1/100)]/2>1, using cos u≥1−u²/2; it is outside B. Its upward angle relative to θ_1 is atan[sin(θ_1/100)/(1+δ_1+cos(θ_1/100))]; by sin u≥u/2, denominator≤3 and atan u≥u/2 for 0≤u≤1, this exceeds θ_1/1200>w_1. Its angle is therefore larger than the upper endpoint of I_1 and larger than all other intervals, so not in any C_n. The midpoint is outside S. The graph has an edge; chromatic and clique numbers are exactly two. This proves in particular that the strongest obstruction reported by the source's midpoint-rank lemma is only the trivial rank≥1, despite actual nonrepresentability.

### No finite convex cover

We show a stronger full-segment obstruction: any convex subset of S contains at most one of the tips {x_n}. Fix n<m, write Δ=θ_n−θ_m∈[θ_n/2,θ_n] and consider the point
\[
 z=(1-t_*)x_n+t_*x_m
\]
on their segment. In the orthonormal directions v(θ_n),v'(θ_n), its coordinates are (A,−B') with
\[
A=(1-t_*)(1+\delta_n)+t_*(1+\delta_m)\cos\Delta,\quad
B'=t_*(1+\delta_m)\sin\Delta.
\]
Use cos Δ≥1−Δ²/2 and δ_m≥0. Then
\[
A\ge1+[(1-t_*)c-t_*/2]\theta_n^2>1+(c/2)\theta_n^2>1 .
\]
Hence z is strictly outside B. Also A≤2, B'≤2t_*θ_n, and B'≥t_*Δ/2≥t_*θ_n/4 by sin Δ≥Δ/2 (0≤Δ≤1). Therefore the downward angular displacement φ=atan(B'/A) satisfies
\[
 t_*\theta_n/16\le\phi\le2t_*\theta_n
\]
using A≥1, atan y between y/2 and y on [0,1]. Since η=t_*/100, this implies φ>w_n. Moreover θ_n−φ≥(1−2t_*)θ_n > (1+\eta)θ_n/2=θ_{n+1}+w_{n+1}. Thus angle(z)=θ_n−φ is strictly in the angular gap between the lower endpoint of I_n and upper endpoint of I_{n+1}. All I_k are disjoint and ordered, so z lies in no C_k. Together with A>1 this gives z∉S. The segment between any two distinct tips is not entirely contained in S, although its midpoint is contained in S by the same-color proof.

Consequently a convex subset of S cannot contain two tips, and infinitely many distinct tips require infinitely many convex subsets. By Xu–Wei–Yu Theorem2.1 the compact S is not MICP representable. This proves the theorem.

Notice that every C_n has actual two-dimensional protruding interior outside B: its tip has norm >1 and the hull of the two distinct unit vertices with that tip is a nondegenerate triangle; arbitrarily near the tip there are interior points with norm >1. Thus the example is not relying on point anomalies or thin one-dimensional disconnected appendages. It is not asserted semialgebraic or smooth, and no such hypothesis is imposed by the source question. The example extends to every ambient n≥2 by Cartesian product with a compact ball in R^{n−2}; midpoint classes lift, nonrepresentability follows by intersecting with the plane (or applying compact convex cover and projection), and star-shapedness and regular closedness remain.

## 3. Why the credited compact theorem applies even to unbounded index sets

For clarity, the underlying prior theorem is not just the bounded-binary or rational case from the original 2017/2022 paper. Xu–Wei–Yu v2 §2 directly proves full compact representability equivalence, including irrational formulations with unbounded integer indices. Their argument (credited, not claimed as a discovery here) can be summarized with precise logical dependencies. Project out continuous auxiliary variables to get a convex, possibly nonclosed set C⊂R^{n+d}. Restrict its x-projection to a sufficiently large closed ball containing all outputs T at integer indices, without changing T. The index projection I⊂R^d is convex. If I is lower-dimensional, its integer points lie on an integer-normal affine hyperplane (span differences of integer points and take an integer kernel vector). If I has finite width along a nonzero integer vector, integer indices lie on finitely many such parallel hyperplanes. A primitive-normal unimodular change of coordinates and restriction to each hyperplane reduces the dimension of the integer auxiliary space by one. In the remaining case I is full-dimensional with infinite width in every integer direction. For any pair (x,z)∈C and 0<ε<1, the homothetic convex subset (1−ε)(x,z)+εC has index projection of infinite width in every integer direction; by the classical flatness theorem it contains an integer point. Its x-output lies within ε times the diameter of the bounded x-projection from x. Hence the closure of T equals the closure of the convex x-projection, compact convex. Induction over integer dimension in the finite-hyperplane case, taking closures of finitely many pieces, gives finite union of compact convex sets for cl T. If original output S compact, it equals cl T. This is exactly the prior Theorem2.1 (their Proposition2.5 proves the bounded-closure version). Conversely a finite compact convex cover can be lifted with distinct binary labels and convex hull, also prior. Thus it applies to (1) with no extra assumptions on any hypothetical representation.

## 4. Scope and priority

Primary Lubin–Vielma–Zadik arXiv1706.05135 Lemma4.1 physical p12 and §7 Question1 physical p33 directly inspected. Definition of w-strong nonconvexity requires every distinct-pair midpoint outside S; the theorem above lacks even a triple with this property. Primary Xu–Wei–Yu arXiv2612.03152v2 Theorem2.1 physical pp3–6 directly inspected, including flatness proof and examples. Their recent Q2 resolution is essential input and fully credited. Contemporary conventional exact searches for midpoint lemma sufficiency/counterexample and recent compact MICP examples brought original and Xu–Wei–Yu but no exact disk-with-protrusions Q1 result. Indexed archive queries WRS/Hexagon/aiXiv did not surface matching Q1 result, not an exhaustive direct archive certification. Live repository exact source IDs 1706.05135 and 2612.03152, broad "mixed integer convex representability" and "MICP representability" returned no matching file; "midpoint lemma strongly nonconvex" yielded unrelated archive indexes. Research priority provisional. No claim to resolve original Q2 (prior) or Q3, no claim for semialgebraic feasible sets or smooth boundary. The significance is the explicit full negative Q1 answer, even for a compact connected regular-closed set with a two-color midpoint witness, as a short new consequence of independently developed very recent prior geometry; not a new MICP compact classification.
