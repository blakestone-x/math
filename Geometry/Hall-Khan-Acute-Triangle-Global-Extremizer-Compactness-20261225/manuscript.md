# Global compactness for Hall’s acute-triangle problem: extremizers exist in every dimension, and the optimal probabilities are strictly increasing

Reviewed mathematical manuscript, December 25, 2026. Two separate internal mathematical audits passed the exact prior-gated v2 source (18,548 UTF-8 bytes, SHA256 60c14c12140b8b6a03bdc5dca32cd068604ca2a79763104e75a3cb40361509d9), by the research director and independent Predual2 review lane. This status-only reviewed version preserves the mathematical argument unchanged. This companion is logically independent of the new local ball theorem; it does not identify the optimizing body in dimensions where Hall's conjecture remains open.

## 1. Statement and source

For a Borel probability measure μ on Euclidean space let p(μ) denote the probability that three independent μ-points form an acute triangle (all three vertex dot products strictly positive). For a full-dimensional compact convex body K let p(K)=p(Unif(K)).

Glen Richard Hall, *Acute triangles in the n-ball*, J. Appl. Probab. 19(3) (1982), 712–715, DOI 10.2307/3213533, determined the ball probability, motivating the global conjecture that balls maximize it over convex bodies. Gabriel Khan, *Hall's Conjecture on Extremal Sets for Random Triangles*, J. Geom. Anal. 30 (2020), 3413–3457, DOI 10.1007/s12220-019-00202-6, arXiv:1704.05913v4, proved planar extremal compactness in §5 (large isoperimetric ratio forces a small probability). At its end (physical PDF pp24–25) he explains the obstacle in dimension three: a degenerating body becomes close to a planar domain but controlling its acute-triangle probability by that of the three-dimensional ball would naturally require solving the planar conjecture. Here we remove all dimension-collapse obstructions without assuming any Hall comparison with the ball.

Define

    M_d = sup {p(K): K a full-dimensional compact convex body in R^d}.

Set M_1=0. For d≥2 the following hold.

**Theorem.**

1. M_d is attained by at least one full-dimensional convex body. Up to translations and positive dilations, every sequence with p(K_j)→M_d has a subsequence converging to a full-dimensional maximizer in Hausdorff distance.
2. There exist r_d,η_d>0 such that every convex body K of diameter one with p(K)>M_d−η_d has inradius at least r_d. Thus the maximization can be restricted to a compact family away from all lower-dimensional degeneracies.
3. The optimal probabilities satisfy

       0=M_1 < M_2 < M_3 < ··· < 1,

   and M_d→1 (the convergence follows from Hall's known ball probabilities). The strict ordering of the optimal values themselves, not only the ball values, is proved here.

In dimension two compact attainment is already a consequence of Khan's theorem; the argument here recovers this fact and resolves the general collapse obstruction for all higher dimensions. No uniqueness, global ball maximality or numerical value of M_d is claimed.

The main mechanism is a strictly improving thin orthogonal lift of every possible lower-dimensional limit of uniform convex-body measures.

## 2. Continuity and the class of degenerate limits

A triangle with distinct noncollinear vertices has at most one angle≥π/2. If the vertices are three distinct collinear points, it also has exactly one nonpositive angle dot product, at the intermediate point (the two endpoint dot products are positive). For any absolutely continuous probability on an m-dimensional affine space, m≥1, the probability of any zero vertex dot product is zero: it is a zero set of a nonzero polynomial in the triple coordinates. In particular coincident vertices have probability zero. For such a μ,

    p(μ) = 1 − 3 P((Y−X)·(Z−X)≤0).                   (1)

This remains valid at m=1, with p=0. For independent copies, weak convergence of laws implies weak convergence of their product triples; whenever the limiting law is absolutely continuous on an affine space of positive dimension, the acute indicator is continuous almost surely as a function on ambient triples, since its boundary is included in the zero-dot-product event. Therefore p(μ_j)→p(μ).

Now let K_j be full-dimensional convex bodies in R^d with diameter one and containing the origin. By the Blaschke selection theorem every sequence has a Hausdorff-convergent subsequence with compact convex limit K⊂B_d, still diameter one. Along a further subsequence, μ_j=Unif(K_j) converges weakly to some probability μ on K. In fact the support of μ equals K. To see this, fix x∈K, choose x_j∈K_j with x_j→x, and for any 0<δ<1 apply the homothety y↦x_j+δ(y−x_j) to K_j. Its image is contained in K_j by convexity and in the closed ball of radius δ about x_j by diameter one. Its volume fraction under μ_j is δ^d. For every prescribed neighborhood of x choose δ small, then eventually this closed image lies in a smaller closed ball within the neighborhood. The Portmanteau theorem gives mass at least δ^d to that closed ball under μ. Thus x belongs to supp μ. The reverse inclusion follows directly from Hausdorff convergence.

If K has affine dimension m=d, standard indicator convergence shows μ=Unif(K): for a full-dimensional convex Hausdorff limit the indicators of K_j converge to that of K at all points away from ∂K, which is null. For completeness, if x lies in int K then x+rB⊂K for some r>0; support-function convergence implies x∈K_j for all large j. If x lies outside K it eventually lies outside K_j. Bounded support gives convergence of volumes and L¹ convergence of normalized densities.

If m<d, then m≥1 by diameter one. The normalized uniform laws μ_j are 1/d-concave measures in the sense of Borell: for compact A,B of positive μ_j-measure and λ∈(0,1),

    μ_j((1−λ)A+λB)^(1/d)
       ≥ (1−λ)μ_j(A)^(1/d)+λ μ_j(B)^(1/d).

Indeed restrict A,B to K_j and apply Brunn–Minkowski, since K_j convex. This concavity property survives weak convergence (one can enlarge A,B to open η-neighborhoods, use the lower Portmanteau bound for their masses and upper Portmanteau bound for the compact closed η-neighborhood of their Minkowski combination, then send η↓0). More explicitly, if μ(A),μ(B)>0, the open neighborhoods have positive μ_j-mass for large j, so the inequalities for measurable sets follow via inner regular approximation by compact subsets. Their Minkowski combinations are contained in the compact closed η-neighborhood of (1−λ)A+λB, and the limiting bounds apply. Continuity from above then gives the stated inequality for μ.

We use the classical Borell characterization of s-concave measures on their affine hull: if a probability measure with affine support dimension m is s-concave and 0<s<1/m, it has a density f with respect to m-dimensional volume such that f^[s/(1−ms)] is concave on its positive-density convex domain. See C. Borell, *Convex set functions in d-space*, Period. Math. Hungar. 6 (1975), 111–136, DOI 10.1007/BF02018814; the exact affine-hull formula, also including endpoint exponents, is reproduced in Fradelizi–Guédon's work *The extreme points of subsets of s-concave probabilities and a geometric localization theorem*. With s=1/d and m<d this gives

    f(x)=g(x)^q,        q=d−m,

where g is nonnegative concave, continuous and positive on the relative interior of K, and ∫_K g^q=1. We identify the affine hull isometrically with R^m. We may take g continuous on int K and upper-semicontinuous on K by closing its hypograph; boundary values do not affect the probability. The function g is bounded: choose an interior point x0; for every x∈int K the midpoint (x+x0)/2 lies in a fixed compact subset of int K (it has an interior ball whose radius is half that at x0); concavity and nonnegativity give g(x)≤2g((x+x0)/2). Upper-semicontinuous closure preserves the bound and concavity by the closed convex hypograph. Positivity and continuity in int K follow from concavity on the full-dimensional interior, and the positive set has closure K; any interior zero would contradict nonnegative concavity and positivity on a dense convex domain. Thus f is bounded, interior-continuous and strictly positive in int K. These properties, rather than any strong density convergence, suffice below.

## 3. A first derivative for orthogonal perturbations

Here is the key lemma in generality useful for the application.

**Lemma.** Let m≥2, C⊂R^m be a convex body, f a probability density supported on C, bounded and continuous and strictly positive on int C. Let g:C→[0,∞) be bounded, continuous and strictly positive on int C. Let V be a bounded centered random vector in R^q, q≥1, with E|V|²>0. From independent X~f and V define a lifted law μ_ε as the law of

    (X, ε g(X)V) ∈ R^(m+q).

Then, as ε↓0,

    p(μ_ε)=p(f)+c(f,g,V) ε²+o(ε²),                      (2)

with explicit finite positive coefficient

    c(f,g,V)
     = 3 E|V|² ∫_(C²) f(x) f(y) g(x)² / |y−x|
           [∫_(C∩H_(x,y)) f(z) dH^(m−1)(z)] dx dy,    (3)

where H_(x,y) is the affine hyperplane through x perpendicular to y−x, and the diagonal x=y is ignored. In particular a sufficiently thin orthogonal centered perturbation strictly improves the acute probability.

No ambient absolute-continuity guard is needed for V: the angle identity (1) holds for every triple of distinct points, because if an angle is right it is the only nonpositive angle, and if the points are collinear the intermediate angle is the only nonpositive one. Independently sampled base points X,Y,Z are distinct almost surely, and thus so are the lifted points. In the application V is uniform on a Euclidean ball, so the lifted laws are also absolutely continuous for ε>0.

Proof. Use independent X,Y,Z with law f and independent centered V_X,V_Y,V_Z with law V, independent of X,Y,Z. The angle dot product at the first lifted vertex is

    A+ε² B,
    A=(Y−X)·(Z−X),
    B=(g(Y)V_Y−g(X)V_X)·(g(Z)V_Z−g(X)V_X).

The boundedness of g,V makes |B|≤M for a fixed finite positive M. Write t=ε². We prove

    lim_(t↓0) [P(A+tB≤0)−P(A≤0)]/t
      = −E|V|² ∫_(C²) f(x)f(y) g(x)² / |y−x|
                ∫_(C∩H_(x,y)) f(z) dH^(m−1)(z) dxdy.   (4)

Fix x and y distinct in int C, also fix all three V choices. Let e=(y−x)/|y−x|, write z=w+s e for w∈H_(x,y), s∈R; thus A=|y−x| s and dz=dH^(m−1)(w) ds. For this conditional calculation B=B(z) as a function of z is continuous inside C and bounded on all of C; outside C extend f as zero and B arbitrarily with |B|≤M. The conditional difference integral divided by t has support |s|≤ tM/|y−x|. Substituting s=t r gives

    ∫_(H_(x,y)) ∫_(−M/|y−x|)^(M/|y−x|)
        [1_{|y−x|r+B(w+t r e)≤0}−1_{r≤0}]
           f(w+t r e) dr dH^(m−1)(w).                 (5)

The projection of C on H has uniformly bounded (m−1)-volume by the diameter of C. For almost every w in the hyperplane, either w∈int C or w is outside C: indeed x∈int C makes the hyperplane cut the interior, so C∩H is a full-dimensional convex body in H whose relative boundary has H-volume zero; its relative interior is exactly H∩int C. This last identity follows, for example, by taking a relative-interior point w, choosing another intersection point w' a little farther on the ray from x through w, and expressing w as a strict convex combination of the ambient interior point x and w'. Then w belongs to int C. For w inside, f and B continuous; for w outside, f(w+t r e)=0 eventually for every fixed r. For a fixed interior w the indicator in (5) converges for all r except the single threshold r=−B(w)/|y−x|. Dominated convergence over bounded r and bounded projection therefore gives

    lim (5) = −|y−x|^(−1) ∫_(C∩H_(x,y)) f(w) B(w) dH^(m−1)(w),

because the integral of the difference of two step functions over the interval containing their two cutoffs is exactly −B(w)/|y−x|. The bound is uniform in V choices and at all t:

    |(5)| ≤ C/|y−x|,

from bounded f, bounded projection and r interval length 2M/|y−x|. Since f is bounded with bounded support and m≥2, its independent pair law integrates |y−x|^(−1) (the singularity in polar coordinates has integral ∫_0^D r^(m−2)dr finite). Dominated convergence hence also applies to the remaining expectation over X,Y and all V variables.

Independence and centeredness give, for every fixed x,y,w,

    E[B(w)|X=x,Y=y,Z=w] = g(x)² E|V|².

Only the common term involving V_X dotted with itself survives; cross terms vanish even when w equals x or y, since the three V choices are independent. Inserting this expectation proves (4).

The integral is finite by the same |y−x|^(−1) bound and positive because f(x),f(y),g(x)>0 at almost every x,y, and the slice through each interior x contains a relative open disk inside int C with strictly positive f. Since each triple is distinct almost surely, at most one nonpositive angle dot product occurs and exactly one occurs for degenerate distinct collinear triples. Thus (1) at the original and lifted laws, combined with (4), proves (2)–(3).

## 4. Excluding every lower-dimensional extremal limit

Consider a maximizing sequence of full-dimensional bodies K_j in R^d. Normalize similarities so diameter one and origin included; p(K_j) unchanged. Use §2 compactness and obtain Hausdorff limit K of dimension m≥1 and weak measure limit μ supported on K.

If m=1, the measure is absolutely continuous on its affine line by Borell, so p(μ)=0. On the other hand M_d>0 for d≥2: every unit d-ball contains three small disjoint open neighborhoods of vertices of an acute equilateral triangle, all triples from those neighborhoods acute, giving positive probability. Continuity of p along the weak subsequence then contradicts p(K_j)→M_d.

Suppose 2≤m<d. By §2, μ has density f=g^q on its affine hull, where q=d−m, g bounded nonnegative concave on K, interior-continuous and positive, and ∫g^q=1. For ε>0 form the compact full-dimensional convex lift

    L_ε = {(x,w) ∈ R^m × R^q : x∈K, |w|≤ ε g(x)}.

Convexity follows because triangle inequality gives the norm of any convex combination of fiber vectors at most the same convex combination of their radii, which is at most ε times the concave radius at the combined base point. Closedness follows from upper semicontinuity of g, boundedness from bounded K,g, and positive interior from continuity/positivity of g inside K. Its uniform projected base law is exactly f by Fubini: fiber volume κ_q ε^q g(x)^q, total volume κ_q ε^q since ∫g^q=1. Conditionally on x the orthogonal coordinate is ε g(x)V with V uniform on the unit q-ball and independent of the base. This V is bounded, centered and has E|V|²=q/(q+2)>0.

Thus Unif(L_ε) is precisely the law in §3, and p(L_ε)>p(μ) for all sufficiently small positive ε. But weak convergence in §2 gives p(μ)=M_d, whereas L_ε is an admissible full-dimensional convex body in exactly R^d. This contradiction excludes every intermediate collapsed dimension, without assuming Hall's conjecture in any dimension and without replacing the limiting density by a uniform lower-dimensional law.

Therefore m=d. The limiting law is uniform on K as shown in §2, and continuity yields p(K)=M_d. This establishes existence and subsequential Hausdorff compactness of maximizing sequences modulo similarity.

For the stronger uniform inradius statement, suppose it were false. Then for every j choose K_j of diameter one with p(K_j)>M_d−1/j and inradius less than 1/j. Translate to contain origin and take the same compact subsequences. A full-dimensional Hausdorff limit K contains some ball of positive radius; support-function convergence implies that all large K_j contain the concentric ball of half that radius, contradiction. A lower-dimensional limit is already excluded by the preceding proof. Thus r_d,η_d exist. In particular the supremum can be restricted to normalized bodies with inradius at least r_d, a compact family (or use a slightly smaller r_d); normalized full-dimensional maximizers form a compact nonempty set.

## 5. Strict dimension ordering and nontrivial upper bound

M_2>0=M_1 as above. For d≥2 take a full-dimensional maximizing K in R^d supplied by §4. Let f be its constant probability density on K and g≡1. Form product cylinders K×[−ε,ε] in R^(d+1), which are convex bodies and whose uniform laws are precisely the lemma's lifts with q=1, V uniform on [−1,1]. By (2),

    p(K×[−ε,ε]) = M_d + c(f,1,V) ε² + o(ε²),

with positive coefficient. Hence M_(d+1)>M_d. The earlier increase in Hall's ball probability alone would not by itself imply this strict ordering of unknown global extrema.

Each M_d<1 since it is attained by a full-dimensional K containing a nonempty open ball, and within that ball one can choose three open neighborhoods of an obtuse triple with strict obtuse dot product; independence gives positive probability to that event. Finally M_d≥p(B_d)→1 by the known Hall ball limit. These facts complete the theorem.

## 6. Scope and prior limitations

The collapse analysis uses classical Blaschke compactness, Brunn–Minkowski and Borell's affine-hull classification, and elementary dominated slice differentiation; the new step is the strictly improving centered-fiber lift respecting the actual degenerate limiting density. It is important that a collapsing uniform body may yield a nonuniform lower-dimensional density, so a comparison only with uniform lower-dimensional convex bodies would not justify the compactness claim.

Khan's planar noncollapse and existence mechanism is explicitly prior. His §5 end identifies precisely the difficulty in higher dimensions. The companion strong local ball theorem is not used at any point. Neither the global optimal shape nor a uniform numerical lower bound on the inradius across dimensions is asserted. The ProofAtlas Hall research page (https://www.proofatlas.ai/collaboration/halls-random-triangle-conjecture/) concerns planar global special classes and partial proof routes; its public inventory identifies Khan's planar compact reduction and local d2/d3 results, not the higher-dimensional noncollapse argument or strict ordering of global suprema. Conventional indexed author/title and targeted extremal-compactness searches returned these primary results and adjacent geometry only. A supplemental independent direct WRS screen across 12,447 works for 'Hall conjecture acute triangle existence maximizer degeneration', 'acute triangle probability dimension monotonic maximum', and 'Hall convex body thin lift extremal compactness' gave zero matches, complementing the exact original-source screen. Provisional priority; no external/Lean verification claim. Internal audit receipts: Hall-Khan-Global-Acute-Triangle-Extremizer-Noncollapse-Dimension-Ordering-Independent-Cold-Audit-Predual2-20261225.md (7,954 bytes SHA256 66b834811580aa7f64f54c1463c449bb78d964528cebe9d85ae1faff12eeced2) and Hall-Khan-Global-Extremizer-Existence-Director-Independent-Cold-Audit-20261225.md (3,621 bytes). Both mathematically passed the exact v2 source.
