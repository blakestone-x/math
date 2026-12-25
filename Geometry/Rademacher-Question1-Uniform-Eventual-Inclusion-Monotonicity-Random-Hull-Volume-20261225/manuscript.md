# Eventual inclusion monotonicity of random convex-hull volumes, uniformly over all convex bodies

**Reviewed internal mathematical manuscript, 25 December 2026.** A complete affirmative answer to Luis Rademacher's 2012 §4 Question (1), explicitly re-asked by Beermann and Reitzner in 2017, with a quantitative strict monotonicity estimate. Two independent internal mathematical reviews passed; see `Rademacher-Eventual-Inclusion-Monotonicity-Director-Independent-Cold-Audit-20261225.md` and `Rademacher-2012-Uniform-Eventual-Inclusion-Monotonicity-Independent-Recovery4-Cold-Audit-20261225.md`. This review and source-attribution update preserves the mathematical candidate with SHA256 c91c9af8809e5cc8131f7fce87d81b6d564d54eed3760aecb8c63f382f4c549f. External mathematical acceptance and final priority assessment remain pending.

## 1. Exact scope and statement

Write |A| for d-dimensional Lebesgue measure. Let K be any compact convex body in R^d, d≥1, with nonempty interior. For N≥1 let X_1,…,X_N be independent uniform K-points, let P_N(K)=conv(X_1,…,X_N), and let F_N(K)=E|P_N(K)|.

In L. Rademacher, *On the monotonicity of the expected volume of a random simplex*, Mathematika 58 (2012), 77–91, §4 Discussion, Question (1), arXiv:1008.3944, printed page 88 (preprint p15), https://arxiv.org/pdf/1008.3944, the author asks whether eventual inclusion monotonicity of the expected volume of the convex hull of n+1 uniform points can have a sample-size threshold depending only on dimension, not on the two nested bodies. The question is expressly distinct from the original strong monotonicity question for simplices (n=d). That original statement is false in d≥4 by Rademacher and in d=3 by subsequent work. The exact dimension-only threshold question is also explicitly re-asked by Beermann and Reitzner [4], §2, printed p24, in 2017. The present result answers the later eventual-monotonicity question in full, not the false original strong conjecture.

**Theorem.** For each integer d≥1 there are explicitly computable constants c_d>0 and N_d<∞, independent of K,L and their shapes, such that for every N≥N_d and every pair of compact convex bodies with nonempty interior K⊂L⊂R^d,

    F_N(L)−F_N(K) ≥ c_d (|L|−|K|).                         (1)

In particular the requested n_0(d)=N_d−1 exists, and for K≠L the inequality is strict. The constants obtained below are very crude, not claimed optimal.

The proof rests on a local comparison: fixing a sample point on *any* boundary location creates an expected volume gain at least a constant times |K|/N, whereas the average gain of an ordinary iid point is o(|K|/N), uniformly over all convex bodies in the same dimension. A first-variation integration turns this comparison into (1).

## 2. Uniform boundary-point gain

For n≥1 and x∈K define

    B_n(K,x) = E( |conv(x,X_1,…,X_n)| − |P_n(K)| ).

The following holds for every boundary point, without any boundary regularity.

**Lemma 1.** There is a_d>0 depending only on d such that whenever n≥2(d+1) and x∈∂K,

    B_n(K,x) ≥ a_d |K|/n.                                (2)

**Proof.** Fix a supporting linear functional at x, and use its inward depth coordinate l, affine on R^d, with l(x)=0, min_K l=0 and max_K l=H>0. Let C_t=K∩{l≤t}. Continuity of its volume follows from dominated convergence because every affine hyperplane has d-volume zero. It has volume zero at t=0 and equals K at t=H, and is strictly increasing on (0,H) since every intermediate slab meets int K. Choose 0<t<H with |C_t|=|K|/n.

Convexity and the contraction z↦x+(z−x)/2 imply |C_{t/2}|≥2^{-d}|C_t|. Choose y∈K with l(y)=H. Set λ=t/(2H)∈(0,1/2); the affine copy

    D = (1−λ) C_{t/2}+λ y

lies in K∩{t/2≤l≤t}, as l((1−λ)z+λy)=(1−λ)l(z)+t/2. Its volume satisfies

    |D| = (1−λ)^d |C_{t/2}| ≥ 4^{-d}|K|/n.              (3)

D has interior. By John's ellipsoid theorem a maximal-volume inscribed ellipsoid E⊂D has |E|≥d^{-d}|D|. In the affine coordinates mapping E onto the unit Euclidean ball B^d, take d+1 small balls of radius r=1/(8d), centered at 0 and e_i/2 for i=1,…,d. They are pairwise disjoint and contained in B^d. Denote their inverse images in E by A_0,…,A_d. Each has volume r^d|E|, hence

    |A_i|/|K| ≥ b_d/n,   b_d=(32d²)^{-d}.               (4)

For any z_i∈A_i, their simplex T=conv(z_0,…,z_d) has volume at least

    |T| ≥ (4^{-d}/(d! κ_d)) |E|
        ≥ t_d |K|/n,   t_d=(16d)^{-d}/(d!κ_d),          (5)

where κ_d=|B^d|. Indeed after normalizing the ellipsoid, the d×d matrix of differences z_i−z_0 is (1/2)I plus an error matrix with column Euclidean norms ≤2r and operator norm at most 2r√d≤1/4. Its smallest singular value is≥1/4; its absolute determinant is≥4^{-d}. Multiplying the simplex volume in the unit ball coordinates by the affine determinant gives (5).

Consider the event that exactly one among X_1,…,X_n lies in each A_i, and all remaining samples lie outside C_t. Boundary hyperplanes have zero sampling probability. The multinomial probability is

    (n)_{d+1} product_i (|A_i|/|K|) (1−1/n)^{n-d-1}
        ≥ 2^{-(d+1)} b_d^{d+1}/4 =: p_d >0.             (6)

Here (n)_{d+1}=n(n−1)⋯(n−d)≥(n/2)^{d+1} for n≥2(d+1), and (1−1/n)^n≥1/4 for n≥2 (the latter elementary monotonicity, or a fixed smaller constant, suffices).

On this event all sample points have l≥t/2, so P_n(K) has no d-volume in {l<t/2}. The d+1 selected points yield T⊂P_n(K), lying at depths between t/2 and t. Thus

    T' = (x+T)/2

is contained in conv(x,P_n(K)), has depth ≤t/2, and can intersect P_n(K) only along the zero-volume hyperplane l=t/2. Its volume is 2^{-d}|T|. The increase in hull volume is therefore at least 2^{-d}t_d |K|/n on an event of probability at least p_d. This proves (2) with

    a_d=p_d 2^{-d}t_d.                                  (7)

No smoothness, strict convexity, exposedness of x, or uniform cap curvature is needed. All estimates are affine covariant; in particular there is no hidden dependence on aspect ratio. ∎

## 3. Uniform decay of the ordinary iid marginal gain

Define normalized mean missing fraction

    M_n(K)=1−F_n(K)/|K|.

We use the following simple two-block estimate, which does not require monotonicity of increments of expected hull volume.

**Lemma 2.** For every n≥1 (with the natural empty-block hull convention if needed) and m=floor((n+1)/2),

    F_{n+1}(K)−F_n(K)
        ≤ 2(d+1)|K| M_m(K)/(n+1).                      (8)

**Proof.** Fix any realization z_1,…,z_{n+1}∈K, write H for their full hull and H_{−i} for the hull with point i deleted. At a given query q∈K, let I(q) be the indices i for which q∈H but q∉H_{−i}. If q∉H then I(q)=∅. Otherwise Carathéodory's theorem gives a set of at most d+1 sample indices whose hull contains q. Every essential index i∈I(q) belongs to this set, so |I(q)|≤d+1 (coincident points cause no issue).

Partition the n+1 indices into disjoint blocks of sizes m and n+1−m. Write H_1,H_2 for their hulls. If q∈H_1∩H_2, deletion of any point leaves at least one complete block containing q; hence I(q)=∅. Consequently pointwise

    sum_i 1_{H \ H_{−i}}(q)
        ≤ (d+1)(1_{K \ H_1}(q)+1_{K \ H_2}(q)).          (9)

Integrate over q and take iid expectations. The left side is exactly (n+1)(F_{n+1}(K)−F_n(K)). The right side is at most 2(d+1)|K|M_m(K) since expected hull volume is nondecreasing in *sample size* by the elementary nested-hull coupling. Divide by n+1. ∎

**Lemma 3.** For fixed d,

    lim_{m→∞} sup_K M_m(K)=0.                            (10)

An explicit upper bound for any 0<ε<1 is

    sup_K M_m(K) ≤ dε+(1+8d/ε)^d exp[−m(ε/(8d))^d].    (11)

**Proof.** Relative missing volume is invariant under every invertible affine map. Apply John's theorem to normalize each K so that B^d⊂K⊂dB^d, with the same origin. Let U be an ε/(4d)-net of the unit sphere in Euclidean distance; the elementary packing construction gives |U|≤(1+8d/ε)^d (use disjoint half-radius balls around a maximal separated set in R^d).

For u∈U fix a support point z∈K with <u,z>=h_K(u). The copy z+(ε/(8d))(K−z) is contained in K and in the cap <u,x>≥h_K(u)−ε/4, since K has diameter≤2d. Thus that cap has relative volume≥(ε/(8d))^d. The probability that any one of the net caps receives no samples is at most |U| exp[−m(ε/(8d))^d].

On the complementary event all net support values of the sampled hull H=P_m(K) satisfy h_H(u)≥h_K(u)−ε/4. Both support functions are d-Lipschitz on the sphere because H⊂K⊂dB^d. For every v on the sphere choose u∈U with ||u−v||≤ε/(4d). It follows that h_H(v)≥h_K(v)−3ε/4≥h_K(v)−ε≥(1−ε)h_K(v), since h_K(v)≥1. In particular (1−ε)K⊂H by the support-function inclusion criterion. On this event the missing fraction is at most 1−(1−ε)^d≤dε. It is always ≤1. This proves (11) uniformly and then (10) by first taking m→∞ at fixed ε and next ε→0. ∎

Combine (7), (8) and (10). Choose N_d≥2(d+1)+1 so large that

    2(d+1) sup_K M_floor(N/2)(K) ≤ a_d/2 for all N≥N_d.  (12)

For explicit computability choose ε=min(1/2,a_d/[8d(d+1)]), and take N_d large enough that the exponential term in (11) with m=floor(N_d/2) is≤a_d/[8(d+1)]. This suffices for (12), by monotonicity in m. Then for n=N−1, N≥N_d,

    E|conv(x,X_1,…,X_{N-1})| − F_N(K)
        = B_{N-1}(K,x) − (F_N(K)−F_{N-1}(K))
        ≥ a_d |K|/(N−1) − a_d |K|/(2N)
        ≥ a_d |K|/(2N),       every x∈∂K.               (13)

This is a comparison uniformly over all boundary points and all convex bodies, not just a comparison at a typical boundary point.

## 4. Exact shape first variation and proof of (1)

For completeness the moving-halfspace first variation is proved directly in the present generality. Its mechanism is classical and appears in Rademacher's Proposition 16 (general Crofton derivative for arbitrary symmetric continuous integrands) and Lemma 12 (boundary-point criterion for random simplex moments); the proof below uses the same normalized product-integral differentiation with a general hull volume integrand.

Fix a compact convex body C with interior and a unit vector u. For a real parameter t in an interval [a,b] with a>min_C<u,x> and b≤max_C<u,x>, write C_t=C∩{<u,x>≤t}. These are bodies with interior and all have volumes at least |C_a|>0. Put S_t=C∩{<u,x>=t}. Let g(z_1,…,z_N)=|conv(z_1,…,z_N)|. This is a continuous, bounded, symmetric function on C^N (convex hull of finitely many points is Hausdorff-continuous, and volume continuous on compact convex sets including lower-dimensional limits). Define

    I(t)=integral_{C_t^N} g(z_1,…,z_N) dz_1⋯dz_N,
    V(t)=|C_t|.

Both are absolutely continuous on [a,b]. By Fubini/coarea, almost everywhere,

    V'(t)=H^{d−1}(S_t),
    I'(t)=N integral_{S_t} integral_{C_t^{N−1}}
                 g(x,z_2,…,z_N) dz_2⋯dz_N dH^{d−1}(x). (14)

To justify the second formula without slice regularity, discard ties between two height coordinates, a Lebesgue-null set in C^N. On the region where a given argument has uniquely maximal height, the condition all heights≤t is exactly that this maximal height is≤t, and the other variables range over C_s^{N−1} when that argument has height s (the strict inequality vs nonstrict makes no difference). Fubini over s and symmetry give I(t) as the integral of the right side of (14) over s≤t, with integrable density. The same argument applies in d=1 with H^0 on a point interpreted as counting measure.

We have F_N(C_t)=I(t)/V(t)^N. Differentiating this quotient almost everywhere on [a,b], using V(t) bounded away from zero, gives

    (d/dt) F_N(C_t)
      = (N/V(t)) integral_{S_t}
           [ E|conv(x,X_2,…,X_N)| − F_N(C_t) ]
                         dH^{d−1}(x),                   (15)

where X_2,…,X_N are independent uniform C_t-points inside the integral. Every point of S_t lies on ∂C_t. Apply (13) at A=C_t, which has interior, to obtain

    (d/dt) F_N(C_t) ≥ (a_d/2) H^{d−1}(S_t)
                    = (a_d/2) V'(t)                   (16)

almost everywhere. Since the quotient is absolutely continuous, integration gives

    F_N(C_b)−F_N(C_a) ≥ (a_d/2)(|C_b|−|C_a|).            (17)

This proves the desired estimate for a body and its truncation by one halfspace whenever the truncation has nonempty interior. The full-body endpoint b=max_C<u,x> is allowed by the continuity/absolute-continuity statements; all slice formulae are used only almost everywhere.

Now fix arbitrary K⊂L with interior. Pick nested finite subsets of a countable dense subset of the unit sphere exhausting it, and set

    L_j = L ∩ intersection_{u in first j directions}
                       {x:<u,x>≤h_K(u)}.

Each L_j contains K, has interior, and is obtained from L_{j−1} by one halfspace truncation (possibly no change). We have L_j↓K by continuity of h_K and density of the directions. Summing (17) gives

    F_N(L)−F_N(L_j) ≥ (a_d/2)(|L|−|L_j|).

Moreover |L_j|↓|K| by continuity of finite Lebesgue measure from above. The expectation F_N(L_j)→F_N(K): in its product-integral expression the indicator functions 1_{L_j^N} decrease to 1_{K^N}, the hull volume function has a uniform finite bound on L^N, and normalizing denominators |L_j|^N converge to |K|^N>0. Dominated convergence therefore applies. Passing to the limit proves (1) with c_d=a_d/2.

If K≠L, a point y∈L\K is at positive distance from the closed K. Since L has interior, by moving a little toward an interior point one obtains an interior L-point outside K, so |L\K|>0. Equation (1) is then strict. This completes the theorem.

## 5. Interpretation and limitations

* This is an affirmative answer for a dimension-only threshold, exactly the uniform quantifier in Rademacher's Discussion Question (1). The theorem applies to all full-dimensional compact convex bodies, including nonsmooth and nonsimplicial ones, and both inclusion and sample size are literal.
* It does not reverse the known small-sample counterexamples. It does not assert that N_d is optimal, nor claim monotonicity for every N≥d+1, for every moment, or stochastic dominance of the entire hull-volume distribution.
* The uniform lower bound (2) and the two-block upper bound (8) explain why large samples change the situation. For small samples forcing a boundary point can have a negative effect through the distributional normalization. For large samples converting one random point into any prescribed boundary point supplies at least a constant/n hull-volume gain, and the lost random point costs uniformly o(1/n). The shape derivative then has positive sign.
* John's ellipsoid theorem, Carathéodory's theorem, support-function separation and normalized product-integral differentiation are standard classical tools. The shape-variation method itself is directly credited to the original source. No new priority claim is made for these ingredients. The candidate distinct conclusion is their uniform large-sample comparison and its quantitative resolution of the named eventually-monotone problem.

## Sources and prior audit

[1] L. Rademacher, On the monotonicity of the expected volume of a random simplex, Mathematika 58 (2012), 77–91, arXiv:1008.3944, https://arxiv.org/abs/1008.3944 and https://www.math.ucdavis.edu/~lrademac/private_papers/mathematika.pdf. DOI 10.1112/S0025579311002063. Exact Question (1) printed p88. The source discusses Meckes and Reitzner's original question and develops the moving-halfspace first-variation/boundary-point comparison for simplices, a credited precursor.

[2] B. Reichenwallner and M. Reitzner, On the monotonicity of the moments of volumes of random simplices, Mathematika 62 (2016), 949–958. Also S. Kunis, B. Reichenwallner and M. Reitzner, Monotonicity of the sample range of 3-D data: moments of volumes of random tetrahedra, arXiv:1612.01893, https://arxiv.org/abs/1612.01893. These concern fixed small sample sizes, not the original dimension-uniform eventual threshold.

[3] F. John, Extremum problems with inequalities as subsidiary conditions, Studies and Essays Presented to R. Courant on his 60th Birthday, Interscience (1948), pp.187–204. Classical ellipsoid theorem. The same standard theorem is used twice, for the boundary-cap band and the uniform missing-mass approximation.

[4] M. Beermann and M. Reitzner, Monotonicity of functionals of random polytopes, in G. Ambrus, K.J. Böröczky and Z. Füredi (eds.), Discrete Geometry and Convexity in Honour of Imre Bárány, Alfréd Rényi Institute of Mathematics, Budapest 2017, pp23–28, ISBN 9789632799636. Exact §2 printed p24 re-asks whether the threshold may depend only on dimension. Source https://real.mtak.hu/86263/1/barany70kotet_VEGLEGES.pdf (zero-based PDF page23); title page and preface establish the year 2017. This is a directly checked contemporaneous later formulation, not a claimed different problem.

Conventional primary-source searches for exact source title, Rademacher/Meckes/Reitzner eventual inclusion monotonicity, dimension-only threshold, and recent work returned the original question, small-sample counterexamples, and unrelated sample-size monotonicity of expected face counts. Indexed alternative-repository searches showed no exact matching theorem. Direct WRS screen of 12,447 works: exact arXiv1008.3944, Rademacher expected volume random simplex, random polytope inclusion monotonicity uniform threshold, and Rademacher expected volume random polytope boundary all returned zero; exact internal source search also zero. Direct LTS exact ID not catalogued and author query no matching entry. Indexed EvidencePress, Hexagon, Diderot and certXiv queries no matching solution; not a complete exhaustive census. The 2017 Bárány birthday proceedings [4] re-ask precisely this dimensional threshold, and the recent EulerSolve result concerns the specific three-dimensional tetrahedron counterexample rather than eventual threshold. Priority provisional. No external peer review or machine-verified proof claimed.

**End reviewed manuscript.**
