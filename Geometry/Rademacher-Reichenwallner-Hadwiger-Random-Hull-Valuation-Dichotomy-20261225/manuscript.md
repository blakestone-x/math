# Top volume is the only nonconstant rigid-motion invariant valuation with a uniform eventual random-hull inclusion law

Reviewed internal mathematical manuscript, 25 December 2026. Two independent internal mathematical reviews passed: `Rademacher-Hadwiger-Random-Hull-Valuation-Dichotomy-Director-Independent-Cold-Audit-20261225.md` and `Rademacher-Reichenwallner-All-Proper-Intrinsic-Volumes-Hadwiger-Dichotomy-Independent-Recovery4-Cold-Audit-20261225.md`. Status and prior-attribution updates preserve the exact mathematical candidate SHA256 db4fda5188c69e5ce227fcf117efe86b2bf614f7ea57945ae596786313c71203. Final priority assessment and external expert acceptance remain pending. Complements the affirmative Rademacher (2012) Discussion Question (1) theorem [2], with the opposite result for all proper intrinsic volumes and a complete classification under Hadwiger's theorem.

## 1. Statements and precise source context

Let d≥1. Write V_j for the usual intrinsic volumes of nonempty compact convex subsets of R^d, with V_d the d-dimensional Lebesgue volume, V_0=1, and V_j(C)=j-dimensional volume when C lies in a j-plane. For a full-dimensional compact convex container K, let P_N(K) denote the hull of N independent uniform points in K.

Reichenwallner [1, doi:10.1007/s00605-017-1077-3, Theorems 1–2, Corollary 1 and adjacent §1 observation on sums of m-face volumes for N≥m+2 and d≥N−1], following Rademacher, Reichenwallner–Reitzner and Kunis–Reichenwallner–Reitzner, establishes nonmonotonicity under container inclusion for lower-dimensional random simplex moments and for expected surface area in the initial sample-size range 2≤N≤d+1. The companion [2] gives an affirmative answer to Rademacher's eventual question for the top-dimensional expected volume: N≥N_d suffices *uniformly over all full-dimensional convex containers*. We now show that the latter conclusion is specific to the top-dimensional volume and cannot extend to any proper intrinsic volume, even if the bodies are highly regular.

**Theorem 1.** For every d≥2, 1≤j<d, and integer N≥j+1, there exist origin-symmetric full-dimensional convex bodies K⊂int L in R^d, with C^∞ boundary and everywhere positive Gauss curvature, such that

    E V_j(P_N(K)) > E V_j(P_N(L)).                         (1)

The same holds with V_j replaced by ψ(V_j), where ψ:[0,∞)→R is any continuous convex strictly increasing function. In particular all positive power moments of order p≥1 have such counterexamples, for every fixed admissible N. When N≤j, V_j of either hull is identically zero, so this is the complete sample-size obstruction for j<d.

The counterexample pair can depend on d,j,N,ψ. No claim is made that a single fixed pair reverses the inequality indefinitely as N→∞; the question is the uniform quantifier over all containers. No assertion for nonconvex transforms ψ is needed.

**Theorem 2 (complete continuous invariant-valuation classification).** Let d≥1 and Φ be a continuous real-valued valuation on compact convex sets in R^d invariant under Euclidean rigid motions (translations and orthogonal transformations), with its value on nonempty sets relevant here. The following are equivalent:

(i) There is an integer N_0 such that for every N≥N_0 and every pair of full-dimensional compact convex K⊂L,

    E Φ(P_N(K)) ≤ E Φ(P_N(L)).                            (2)

(ii) The same condition holds when restricted to full-dimensional origin-symmetric smooth convex bodies with everywhere positive Gauss curvature, even with strict containment K⊂int L.

(iii) There are real b and a≥0 such that

    Φ(C)=b+a V_d(C)                                      (3)

for every nonempty compact convex C.

Thus, among the complete Hadwiger class of continuous rigid-motion invariant valuations, the only possible nonconstant uniform eventual inclusion law is a nonnegative multiple of top-dimensional volume, plus an irrelevant constant. Surface area and mean width both fail at arbitrarily large fixed sample sizes in every applicable dimension. The positive implication uses the independent top-volume companion [2]; the negative implication and all fixed-N examples below do not depend on that companion.

## 2. A radial convex-order comparison for random hull volume

We first work in R^j, j≥1, and write |·|_j for j-volume.

**Lemma 1 (convexity in one point).** For any nonempty polytope S⊂R^j, the function

    G_S(x)=|conv(S∪{x})|_j

is convex and continuous on R^j.

**Proof.** If S is full-dimensional, denote its facets F by outward unit normals u_F, supporting offsets h_F and (j−1)-volumes A_F. Its hull with x is the union of S and the pyramids conv(F∪{x}) over facets visible from x (those with <u_F,x>>h_F). Their interiors outside S are disjoint. Indeed, follow the segment from x to a point of S until its first intersection with S; except for the pyramids over lower-dimensional faces (null sets), that first intersection is in the relative interior of one visible facet. Every point of the larger hull outside S is on one of these segments. The pyramid volume formula gives

    G_S(x)=|S|_j + (1/j) sum_F A_F (<u_F,x>−h_F)_+.     (4)

Every summand is convex. If dim S=j−1, it is the volume of a pyramid over S,

    G_S(x)= |S|_{j−1} dist(x,aff S)/j,                   (5)

where the distance to this affine hyperplane is the absolute value of an affine linear form (including zero if x∈aff S). If dim S≤j−2, the added hull has dimension at most j−1 and G_S=0. These formulas are compatible with j=1: a full-dimensional interval has two point facets of H^0 measure one, and a single point uses (5) with |S|_0=1. Alternatively continuity follows from Hausdorff-continuity of the finite convex hull and continuity of volume. ∎

In particular, if ψ is continuous convex strictly increasing on [0,∞), then ψ∘G_S is convex. For each unit vector u, the function

    g_{S,u}(r) = [ψ(G_S(ru))+ψ(G_S(−ru))]/2, r∈R,

is even and convex. It is nondecreasing on r≥0, because for 0≤a≤b, a is a convex combination of b,−b. The mean over uniformly distributed directions can therefore only decrease when the radius is stochastically reduced (the direction is independent and symmetric). No sample hull need contain the origin, and no pointwise hull inclusion under independent radial shrinkage is assumed.

We will need strictness as well. Let μ_0 be uniform probability on B^j={x:||x||≤1}, and for a fixed integer k≥1 let μ_1 have density proportional to (2−||x||)^k on B^j. Their radii R_0,R_1 have continuous everywhere positive densities on (0,1), with densities proportional to r^{j−1} and r^{j−1}(2−r)^k respectively. Their radial cumulative probabilities satisfy

    F_1(r)>F_0(r) for every 0<r<1.                      (6)

Indeed, the average of the strictly decreasing weight (2−t)^k on [0,r] under the R_0 law is strictly larger than its average on (r,1], both sets of positive mass; normalization then gives (6). Thus the common-uniform quantile coupling

    R_0=F_0^{-1}(T), R_1=F_1^{-1}(T),  T uniform (0,1)

satisfies 0<R_1<R_0<1 for every 0<T<1, with both quantile functions continuous there. For either law, its direction is independently uniform on the sphere S^{j−1} (two equally likely signs when j=1).

**Lemma 2.** For every N≥j+1 and every continuous convex strictly increasing ψ as in Theorem 1,

    E ψ(|conv(X_1,…,X_N)|_j) >
    E ψ(|conv(Y_1,…,Y_N)|_j),                            (7)

where X_i iid μ_0, Y_i iid μ_1.

**Proof.** Replace one sample coordinate at a time, keeping the other N−1 coordinates independent under either of these two laws. Conditional on their hull S, the sign symmetry of the independent uniform direction means that conditional averages of ψ(G_S(Ru)) equal those of g_{S,u}(R). By Lemma 1 and the radial coupling (6) each replacement cannot increase the expectation.

To show a strict decrease already at the first replacement, fix T_*=1/2, put a=F_1^{-1}(T_*), b=F_0^{-1}(T_*), so 0<a<b<1. Choose deterministic N−1 points all in a small ball centered at zero inside the hyperplane e_1^⊥, with j of them affinely independent in that (j−1)-plane. This is possible because N−1≥j; any extras can equal zero. For j=1 choose them all equal to 0. Let S_* denote their hull, with base volume A=|S_*|_{j−1}>0 using the same zero-dimensional convention. By (5),

    g_{S_*,e_1}(r)=ψ(Ar/j) for r≥0.

Strict increase of ψ gives g_{S_*,e_1}(b)>g_{S_*,e_1}(a). Finite hull volumes are jointly continuous in all sample coordinates and in the last point ru; ψ and the quantiles are continuous. Hence the strict gap persists on a sufficiently small open product neighborhood of the chosen N−1 coordinates, of T_*, and of e_1 on the unit sphere (for j=1 the singleton e_1 is an open point of S^0). Each of these events has positive probability: all other sample laws have positive density in the ball, T is uniform, and every nonempty relatively open sphere set has positive Haar probability. Independence yields a positive-probability event of strict conditional radial gap, while the gap is everywhere nonnegative. Expectations are finite because every hull lies in the unit ball and ψ is bounded on compact intervals. This proves strictness of the first replacement, and nonincrease of all the subsequent ones gives (7). ∎

## 3. Full-dimensional bodies with identical base projections

Let k=d−j≥1 and split R^d=R^j×R^k orthogonally. For ε>0 define the bodies

    K_ε = {(x,z): ||x||≤1, ||z||≤ε},
    L_ε = {(x,z): ||x||≤1, ||z||≤ε(2−||x||)}.            (8)

They are compact, full-dimensional, origin-symmetric, and K_ε⊂L_ε. For convexity of L_ε, the equivalent constraints are ||x||≤1 and ||x||+||z||/ε≤2, both convex sublevel constraints. Their projections onto R^j are identically B^j. But their projected uniform probabilities are μ_0 and μ_1 of §2: by Fubini the fiber volumes are κ_k ε^k and κ_k ε^k(2−||x||)^k. The common ε factor cancels from normalization.

For each container couple all ε>0 on a fixed probability space by first sampling iid (X_i,Z_i) in K_1 or iid (Y_i,W_i) in L_1, and then replacing last coordinates by εZ_i or εW_i. The linear map is invertible for ε>0 and takes uniform law to uniform law. As ε↓0, their almost sure hulls converge in Hausdorff distance to conv(X_i,0) or conv(Y_i,0). Intrinsic volumes are continuous on all nonempty compact convex sets (including degenerate ones), and in a j-plane V_j coincides with j-dimensional Lebesgue measure. All hulls for 0<ε≤1 are contained in the fixed ball of radius √5, so monotonicity of intrinsic volumes and continuity of ψ give a uniform deterministic bound. Dominated convergence implies

    lim_{ε↓0} E ψ(V_j(P_N(K_ε)))
        = E ψ(|conv(X_1,…,X_N)|_j),

    lim_{ε↓0} E ψ(V_j(P_N(L_ε)))
        = E ψ(|conv(Y_1,…,Y_N)|_j).                     (9)

By (7) the first limit is strictly larger. Consequently for all sufficiently small positive ε the *full-dimensional* pair (8) already has the strict reversed expectation. No approximation to the sampling distribution in the base is being used: it is exact for every ε.

## 4. Smooth strictly convex and strict-containment examples

Fix one sufficiently small ε from §3, and call the corresponding bodies K,L. The strict expected comparison persists under sufficiently small Hausdorff perturbations of both bodies through full-dimensional convex bodies.

To see this, if compact convex K_m→K in Hausdorff distance with K full-dimensional, then their indicator functions converge almost everywhere: if x∉K and outside its boundary, eventually x∉K_m; if x∈int K, the distance from x to a suitable inscribed ball's boundary is positive, equivalently h_K(u)−<u,x> is uniformly positive, and uniform support-function convergence implies x∈K_m eventually. The boundary of K has Lebesgue measure zero. All bodies lie in one fixed bounded ball and volumes converge to |K|>0. For independent N uniform points, express the expectation as the integral of the bounded continuous function (x_1,…,x_N)↦ψ(V_j(conv(x_i))) divided by |K_m|^N over K_m^N. Dominated convergence proves the assertion. The same proof for L is identical.

Choose smooth nonnegative probability approximate identities ρ_δ on SO(d), concentrated near the identity. Define support functions by rotational convolution and addition of a ball term,

    h_{K,δ}(u)= integral_{SO(d)} h_K(R^{-1}u) ρ_δ(R)dR + δ,
    h_{L,δ}(u)= integral_{SO(d)} h_L(R^{-1}u) ρ_δ(R)dR + 2δ.

Rotated support functions are support functions; their weighted positive average is again a support function (equivalently average the sublinear homogeneous extensions), and sphere constants are support functions of Euclidean balls. Consequently these define convex bodies K_δ,L_δ, both origin-symmetric since initial support functions are even and rotations preserve this. Uniform convergence to the original supports follows from uniform continuity and the approximate identity. The convolutions are smooth on S^{d−1} by smoothing under the compact transitive rotation action. For a smooth support function h, the tangent quadratic form ∇_S²h+hI is positive semidefinite by convexity of its homogeneous extension; the added strictly positive ball constants make the forms positive definite. The standard support-function parametrization of the boundary x(u)=h(u)u+∇_S h(u) therefore yields C^∞ boundary with everywhere positive principal radii and positive Gauss curvature. All these bodies have interior.

As h_K≤h_L, h_{L,δ}−h_{K,δ}≥δ, so K_δ+δ B^d⊂L_δ and in particular K_δ⊂int L_δ. For sufficiently small δ>0 the strict reversed expectations persist by the preceding continuity argument. This proves Theorem 1 in its full regularity and strict-containment scope.

## 5. Classification by Hadwiger's theorem

By the classical Hadwiger characterization [4], every continuous rigid-motion invariant real valuation on convex compact sets in R^d has a unique expansion

    Φ = sum_{j=0}^d a_j V_j.

Only nonempty sets arise as random hulls; their V_0 is one. If a_1=⋯=a_d=0, all expectations are a_0. If only a_d may be nonzero and a_d≥0, (i) follows from [2, main theorem] (for d=1 also elementary interval scaling).

Conversely suppose (ii) holds. If Φ is not constant, let j=min{r≥1:a_r≠0}. Fix an integer N≥max(N_0,d+1). For any fixed full-dimensional smooth positively curved symmetric pair K⊂int L, write

    Δ_r = E V_r(P_N(L))−E V_r(P_N(K)).

By homogeneity of intrinsic volumes and the uniform-sampling scaling identity, for the pair sK⊂int sL, s>0,

    E Φ(P_N(sL))−E Φ(P_N(sK))
      = s^j [a_j Δ_j + sum_{r>j} a_r s^{r-j} Δ_r].       (10)

If a_j<0, choose K a Euclidean ball and L=2K. Then Δ_j=(2^j−1) E V_j(P_N(K))>0 because N≥d+1 yields a full-dimensional hull almost surely (the samples have a density). The leading term in (10) is strictly negative and all the other terms tend to zero as s↓0. For sufficiently small s, (10) contradicts (ii). Hence a_j>0.

If j<d, choose the smooth strict-containment counterexample of Theorem 1 with ψ=identity. Then Δ_j<0 and exactly the same small-scale argument contradicts (ii). The only possibility remaining is j=d with a_d>0. This proves (ii)⇒(iii). The implication (i)⇒(ii) is immediate and (iii)⇒(i) proved above. No positivity or monotonicity hypothesis on Φ was needed in advance; the classification forces it to be affine in volume on nonempty bodies.

## 6. Scope and priority

This classification concerns uniform eventual inclusion monotonicity of the expected functional with a sample-size threshold for the whole container class. It is not a claim about eventual monotonicity in the number of sampled points. The latter is immediate for each intrinsic volume by nested hulls. It is also not a claim about a fixed pair of containers, where convergence to the corresponding container intrinsic volumes changes the issue.

The constant-thickness thin-cylinder lifting and continuity of intrinsic volumes already occur explicitly in Reichenwallner [1, Lemma 2 and §2]; this is a credited precursor. Our distinct step is to use a different, radially varying thickness in the larger container so that its exact projected probability is a strict inward radial tilt, not the same uniform projected probability. This permits all N and drives the full classification. The prior lower-dimensional simplex and low-N surface-area obstructions, including the expected sum of m-dimensional face volumes for N≥m+2 and d≥N−1, are due to [1] as stated above; those face sums need not equal intrinsic volumes outside the stated low dimensional setting. A convexity-in-one-point argument is standard in random convex geometry and appears widely in shadow-system methods; no claim of originality for that principle or for the Hadwiger characterization, intrinsic-volume continuity, or support-function smoothing is made. The candidate new scope is the every-fixed-sample-size proper-intrinsic-volume obstruction, its regular symmetric realization by simple fiber-thickness changes, and the resulting exact dichotomy and Hadwiger class characterization in conjunction with the separately reviewed positive top-volume theorem.

References:

[1] B. Reichenwallner, Moments of volumes of lower-dimensional random simplices are not monotone, Monatshefte für Mathematik 186 (2018), 481–501 (online 2017), DOI 10.1007/s00605-017-1077-3, https://link.springer.com/article/10.1007/s00605-017-1077-3. See Theorems 1–2 and Corollary 1.

[2] Rademacher 2012 Discussion Question (1), full uniform eventual inclusion monotonicity theorem: companion manuscript exact candidate SHA256 c91c9af8809e5cc8131f7fce87d81b6d564d54eed3760aecb8c63f382f4c549f, two independent internal mathematical reviews passed (Director and Recovery4); reviewed status/attribution version SHA256 317884a2d4c0b88b201fbbaa1fb35a69449a90baa12621b251f8ad62830084cc. Source L. Rademacher, Mathematika 58 (2012), 77–91, arXiv1008.3944, DOI10.1112/S0025579311002063, exact §4 Question (1). Companion establishes E top hull volume difference ≥constant(d) times volume difference of nested containers for all N≥N_d(d). No source priority claim for classical shape derivatives.

[3] R. Schneider, Convex Bodies: The Brunn–Minkowski Theory, 2nd expanded edition, Cambridge University Press, 2014. Standard intrinsic volumes, support functions and smoothing.

[4] H. Hadwiger, Vorlesungen über Inhalt, Oberfläche und Isoperimetrie, Springer, Berlin, 1957. The classical characterization of continuous rigid-motion invariant valuations, also [3].

Direct conventional searches found the exact [1] prior and no matching all-N higher-sample obstruction or valuation classification. Direct supplemental WRS screen (12,447 works) found zero for exact arXiv1702.05943, random polytopes intrinsic volumes inclusion monotonicity, Reichenwallner lower dimensional random simplices intrinsic volume, and random hull surface area inclusion monotonicity large sample. Hadwiger valuation random hull inclusion monotonicity and invariant valuation eventual random polytopes inclusion monotonicity also zero in the same direct screen. Priority provisional. No external peer review or machine verification claimed.

**End reviewed manuscript.**
