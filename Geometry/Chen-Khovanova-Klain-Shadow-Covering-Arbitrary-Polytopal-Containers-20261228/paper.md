# Arbitrary-container shadow covering: exact finite circuit optimization for every polytopal container, unique optimizer, and certified approximation of unrestricted constants

Two independent internal mathematical and source audits passed; priority remains provisional. No external acceptance, submission, or formal verification claimed.

## Source, prior and scope

C. Chen, T. Khovanova and D. A. Klain, *Volume bounds for shadow covering*, Trans. AMS 366 (2014), 1161–1177, https://arxiv.org/pdf/1109.1619, DOI 10.1090/S0002-9947-2013-05855-2. Their §6 treats intermediate projection codimensions; §7 Open Questions 1 and 2 ask the sharp volume ratios for given dimensions and codimensions, and universal constants. Their conjectured n/(n−1) bound for codimension one in arbitrary containers remains unproved here.

Essential prior D. A. Klain, *Containment and inscribed simplices*, https://arxiv.org/pdf/0905.3514, Theorem 1.3 (preprint p5, proof p6), which gives equivalence between all p-dimensional shadows fitting by translation and containing a translate of every inscribed polytope on at most p+1 points. The finite positive-circuit partition characterization below is a direct specialization of this theorem with Farkas' lemma, not a new general containment theorem. The previous fixed-simplex exact codimension-one repository result, at https://github.com/blakestone-x/math/blob/3dd172b833ca417334824b03beb478a8de49ae34/Geometry/Chen-Khovanova-Klain-All-Dimensional-Simplex-Shadow-Optimum-20261226/manuscript.md, and frozen all-codimension simplex finite program and Bessel limit companions are credited.

Conventional searches for source, polytopal circuit/partition containment and numerical volume optimization did not find the exact structural/algorithmic result below; no exhaustive priority assertion. We explicitly use standard Farkas, Brunn–Minkowski, John, Blaschke selection, computational polytope triangulation and real-algebraic quantifier elimination, and do not claim these general tools. New output is the explicit finite optimization for every fixed polytope L, classification of its unique optimizer as an explicitly normal-constrained polytope, stable unique optimizer for arbitrary fixed convex L, and an explicit certified finite approximation algorithm for the unrestricted fixed-dimension sharp constant. The algorithm does not supply a closed form or decide the source's conjectured bound at equality; no efficiency claim.

## 1. The conclusions

For n≥1, 1≤p≤n, define K≼_p L if for every p-dimensional linear subspace E⊂R^n there is t_E∈E such that projection_E(K)+t_E⊂projection_E(L). All bodies are nonempty compact convex, and containers L are full-dimensional. Let

   V_p(L)=max{|K|: K≼_p L},      R_p(L)=V_p(L)/|L|.

Here |·| denotes n-dimensional Euclidean volume; p is projection dimension, not codimension.

**A. General fixed L.** V_p(L) exists and is positive, and the maximizing K is unique up to translation. The canonical centroid-zero maximizer and both V_p(L), R_p(L) are continuous under Hausdorff convergence of full-dimensional containers to a full-dimensional L. If rB⊂L (after translation), L' is within Hausdorff ε<r of L, then

   ((1−ε/r)/(1+ε/r))^n R_p(L)
      ≤ R_p(L') ≤ ((1+ε/r)/(1−ε/r))^n R_p(L).                         (1)

**B. Fixed polytopal L.** Suppose L={x:u_i·x≤b_i, 1≤i≤f}, with nonzero outward normals and origin in its interior. Enumerate all extreme points λ of

   C={λ∈R^f: λ_i≥0, Σ_i λ_i=1, Σ_i λ_i u_i=0}.

Each has support of size at most n+1. For every such λ and every partition Π of supp λ into at most p+1 nonempty blocks D, form the vector

   v_{λ,D}=Σ_{i∈D} λ_i u_i,       B_λ=Σ_i λ_i b_i.

Then K≼_p L if and only if

   Σ_{D∈Π} h_K(v_{λ,D}) ≤ B_λ                                        (2)

for this finite family. The full-support single block gives zero and is harmless.

Let W be the finite set of distinct nonzero v_{λ,D} occurring in these tests (vectors, not projective directions). Define the explicit bounded parameter polytope

   A={a∈R^W: a_v≥0; Σ_{D∈Π: v_{λ,D}≠0} a_{v_{λ,D}}≤ B_λ
                     for all tests (λ,Π)}.

Repeated equal vectors in a partition contribute repeatedly. Then

   P(a)={x:v·x≤a_v for all v∈W},           V_p(L)=max_{a∈A}|P(a)|.      (3)

The maximum is attained, and every maximizing body is a translate of the one unique optimal polytope with facet normals from W. The objective |P(a)|^{1/n} is concave. There is an exact finite real-algebraic algorithm when the input H-description is rational: R_p(L), optimizer volume and centroid-normalized vertex coordinates are real algebraic numbers computable exactly. The same is true for rational vertex input after exact facet enumeration. No polynomial runtime claimed.

**C. Unrestricted fixed-dimension constant.** Define C_{n,p}=sup_{L full-dimensional} R_p(L). This is a maximum. There is a certified finite algorithm for approximating this number to any specified rational positive tolerance, with explicit multiplicative error. For integer M≥n, enumerate all full-dimensional convex hulls P of subsets of the rational grid

   G_M=(M^{-1} Z^n) ∩ [−n−1,n+1]^n.

Let U_M be the maximum exact algebraic R_p(P) over this finite list. Then

   U_M≤C_{n,p}≤(1+n/M)^n U_M,       C_{n,p}≤(2n)^n.                    (4)

In particular the interval width is bounded by [(1+n/M)^n−1](2n)^n, uniformly computable. This algorithm is finite but astronomically expensive; it is not a formula or a resolution of the conjectured unrestricted analytic bound.

## 2. General compactness, affine and Minkowski properties

The shadow relation is affine invariant: in terms of the kernel subspace F=E⊥ (dimension n−p), it says K+t⊂L+F for some vector t. Invertible affine maps preserve this condition for every such F, and scaling changes numerator and denominator volumes identically. Translating either set alone also preserves feasibility. Monotonicity in L is immediate, as is homogeneity V_p(sL)=s^nV_p(L) for s>0. For fixed L, Minkowski convex combinations of feasible K remain feasible by combining their direction-specific translations: projections and Minkowski combinations commute.

As p≥1, every unit vector u lies in some p-subspace E; feasible projection containment implies h_K(u)+h_K(−u)≤h_L(u)+h_L(−u). Thus diam K≤diam L. Translate K to contain 0; then K⊂(diam L)B. The class of such feasible compact convex K is nonempty (a translate of L itself works), uniformly bounded and Hausdorff closed. To prove closedness more generally for K_j→K, L_j→L: fix E; if t_j translates the E-shadow of K_j into L_j, then t_j are bounded since choose x_j∈K_j in a common bounded set and x_j projected plus t_j belongs to bounded projection of L_j. A convergent subsequence of t_j gives valid t_E by closedness of Hausdorff inclusion and projection continuity. This argument is separately valid for every E, requiring no common choice of subsequence. If K_j all contain origin the limit does too.

Blaschke selection and volume continuity now prove V_p(L) exists; it is ≥|L|>0. For any two maximizers, Minkowski midpoint is feasible, and Brunn–Minkowski forces its volume at least the maximum. Equality in BM for full-dimensional bodies means positive homothety; equal volume makes the bodies translates. Hence a unique centroid-zero maximizer.

Hausdorff distance ε between L,L' implies |h_L(u)−h_L'(u)|≤ε for all unit u. If rB⊂L, ε<r, we have (1−ε/r)h_L≤h_L'≤(1+ε/r)h_L since h_L≥r. Hence

   (1−ε/r)L ⊂ L' ⊂ (1+ε/r)L.

Monotonicity and homogeneity give the corresponding inequalities for V_p and |L|; dividing proves (1). Translating L first does not change its optimal shape, volume ratio or value. As L_j→L full-dimensional, these inclusions show V_p and R_p continuity. The centroid-normalized optimal K_j are bounded by diam L_j (centroid lies inside), hence have Hausdorff-convergent subsequences. Each limit is feasible and has the optimum volume by continuity; its centroid is zero by volume-positive centroid continuity (integrals of coordinates over compact convex sets converge under Hausdorff convergence to a full-dimensional set). By uniqueness every subsequence converges to the same optimal body; this proves canonical shape continuity.

## 3. Exact finite positive-circuit reduction

For a polytopal L translate its interior to contain 0, so b_i>0. We do not require normalized unit normals; in rational case normals and b can all be rational. By Klain Theorem 1.3 with projection dimension p<n (for p=n use Helly's theorem on the convex translation sets L−x and compactness), K≼_p L iff for every p+1-tuple x^(1),...,x^(p+1)∈K (repetitions allowed) there exists one vector t∈R^n such that x^(j)+t∈L for every j. In inequalities this requires

   u_i·t ≤ b_i − max_j u_i·x^(j),   i=1,...,f.

Farkas' lemma says the system is feasible exactly when for every λ_i≥0 such that Σ_i λ_i u_i=0,

   Σ_i λ_i max_j u_i·x^(j) ≤ Σ_i λ_i b_i.

The zero λ imposes no constraint. Nonzero λ can be normalized to Σ λ_i=1, and for fixed tuple this is linear in λ. Therefore it suffices and is necessary to test all extreme points of the compact polytope C. The equality matrix has at most n+1 rows, so any extreme point has at most n+1 positive entries: otherwise the corresponding columns are linearly dependent, giving a sufficiently small signed null perturbation preserving nonnegativity and equalities, contradicting extremality. These are the normalized positive circuits, possibly with fewer elements in degenerate configurations; no generic facet position required. C is nonempty because boundedness of L implies its normals positively span R^n; prove this via separating hyperplane if their finitely generated cone were proper, yielding nonzero recession direction.

For each fixed λ, expand the sum of pointwise maxima as the maximum over assignments of its support elements to one of p+1 point labels. Each assignment gives partition blocks D with possible empty blocks. Maximizing the resulting objective over independently chosen points of K gives exactly Σ_D h_K(v_{λ,D}), attained by compactness. Conversely each such partition is an assignment and therefore must satisfy the inequality. This proves (2), even when K is nonsymmetric or lower-dimensional. A block vector may be zero; h_K(0)=0 exactly. The sum of all block vectors is zero, making each test translation invariant.

For an explicit facet-count bound on the number of tests, C's extreme support size≤n+1 implies at most Σ_{r=1}^{n+1} binom(f,r) possible supports, and at most one extreme point per support (if two solutions with identical positive support, each is perturbable). A support r has at most (p+1)^r assignments, hence at most that many partitions. Thus there are at most (p+1)^{n+1} Σ_{r=1}^{n+1} binom(f,r) equations before removing redundancies, and all block-vector occurrences at most (p+1) times this bound. This enumeration bound does not imply efficient volume optimization in growing n.

## 4. Polytope normal closure and exact algorithm

Every normal u_i has a positive multiple belonging to W. To see this, because the normals positively span R^n, express −u_i as a nonnegative linear combination of the normals. Adding u_i gives nonzero positive dependence with coefficient i positive; normalize into C. Some extreme point in its convex decomposition has λ_i>0. Since normals nonzero, any positive dependence has at least two elements, and p+1≥2. The partition {i} and the remaining support is among tests; its singleton gives nonzero λ_i u_i in W. Hence W positively spans R^n.

Translate feasible K to contain 0. Then a_v=h_K(v)≥0; tests (2) put a∈A, and K⊂P(a). Conversely for each a∈A, P(a) contains zero, is compact by positive spanning, and h_{P(a)}(v)≤a_v. Thus it satisfies (2) and is feasible. Every v∈W occurs in at least one test with finite B_λ>0, and terms in that test nonnegative, so a_v≤B_λ. All parameter coordinates bounded, A compact, and all P(a) uniformly bounded (e.g. by the original facet normal bounds). The map a→|P(a)| is continuous even if volume vanishes on boundary: indicators converge pointwise except on finitely many hyperplanes v·x=a_v, all Lebesgue null because v≠0, and all bodies lie in a common bounded region. Dominated convergence gives continuity.

This proves (3), either directly or from general existence. Since max volume positive, every maximizing K is full-dimensional; if K⊂P(a(K)) strictly, volume strictly increases (convex hull of an outside point and a small interior ball yields positive additional measure). Thus K equals P(a(K)) after translation. General uniqueness from §2 gives unique polytope optimizer up to translation. Its actual facets have normals among W; many input inequalities may be redundant, and no claim every vector in W is active. Inclusion (1−t)P(a)+tP(a')⊂P((1−t)a+ta') and BM prove concavity of objective to the 1/n power.

If L rational, all extreme λ and block vectors rational, by finite enumeration of active rational systems. Thus A rational. The volume objective in (3) is piecewise a rational polynomial over a finite effective semialgebraic decomposition of parameter space. Details: enumerate every n-wise linearly independent set of normals of P, solve to obtain a candidate vertex as affine rational function of a. Validity is given by finitely many affine inequalities. On each refined sign cell for all candidate coincidences and determinants of n+1 vertices (including lower-dimensional degeneracies), face incidence and a lexicographic pulling triangulation of the convex hull are combinatorially fixed. Every vertex of a full-dimensional P appears in the list. Summing absolute signed determinants divided by n! gives a rational polynomial in a on that cell; lower-dimensional cases get zero volume. This is a finite effective real-algebraic description. Quantifier elimination over the real closed field of algebraic numbers computes the global maximum exactly and an algebraic maximizing parameter vector. Explicitly the graph of attainable values is semialgebraic over Q, maximum exists, and its endpoint can be represented by a polynomial and isolating interval. Feasible parameter fibers at the optimum also have algebraic points, by real-algebraic sampling. Vertices are then algebraic. Compute centroid by simplex triangulation and volume-weighted simplex centroid, giving algebraic coordinates and canonical translation. Exact |L| is rational by polytope triangulation; divide for R_p(L). Rational vertex input yields rational facets by enumerating hyperplanes through independent vertices and testing all vertices, so same algorithm. No efficient arithmetic or bit bound is asserted.

## 5. Unrestricted sharp constant: attainment and rigorous finite approximation

By John's ellipsoid theorem, after an invertible affine map every full-dimensional L can be normalized to

   B⊂L⊂nB

with B the unit Euclidean ball (the nonsymmetric bound n is used). R_p invariant under these maps. This class is Hausdorff sequentially compact by Blaschke and closed inclusions. For every feasible K, diam K≤diam L≤2n, so after translation K⊂2nB. Consequently R_p(L)≤|2nB|/|B|=(2n)^n. Because R_p continuous for full-dimensional L and every normalized container contains B, the sharp C_{n,p} is attained in this normalized class. This is a statement of existence, not explicit shape of optimizing container. For p=n ordinary containment gives sharp ratio 1; our algorithm covers it too.

Fix integer M≥n and let ε=n/M≤1. For every normalized L, choose all closed grid cubes of side 1/M intersecting L and let P be convex hull of all their vertices. The cubes' vertices lie within Euclidean √n/M≤ε of L, and L lies in the union of these cubes. Because L+ε B is convex,

   L⊂P⊂L+ε B⊂(1+ε)L,

the last inclusion follows from B⊂L and 0∈L. As L⊂nB, P⊂(n+1)B and the chosen grid vertices lie in [−n−1,n+1]^n, so P occurs among the finite list in statement C and is full-dimensional. Its volume is ≤(1+ε)^n |L|. Every K feasible for L is feasible for P by containment of projections, whence

   R_p(P)≥V_p(L)/|P|≥(1+ε)^−n R_p(L).

This approximation proof does not need to construct P from an unknown optimal L: we enumerate *all* subsets of G_M, so a suitable P necessarily occurs. Each listed full-dimensional P has exact algebraic R_p(P) by §4. Their finite maximum U_M is therefore exact algebraic and ≤C_{n,p}. Applying displayed ratio inequality to a normalized maximum container proves upper bound C_{n,p}≤(1+ε)^n U_M. Width bound (4) is uniform. For specified rational positive tolerance τ, take any integer M≥n with [(1+n/M)^n−1](2n)^n<τ, an explicit finding by finite loop or elementary estimate; evaluate the listed exact finite optimizations and return their lower and upper interval (algebraic endpoints may be enclosed in rational intervals to arbitrary further precision). This establishes computability with certified finite error in every fixed dimension and projection dimension and gives lower witnesses with exact algebraic shapes. It does not decide the exact symbolic constant, and no practical complexity guarantee is intended.

## Scope summary

The classical general projection equivalence of Klain, Farkas finite duality, and BM uniqueness mechanism are credited explicitly. Fixed-simplex codimension-one and prior companion results are retained, not duplicated. The new structural extension works for every finite-facet full-dimensional container and every projection dimension, classifies its optimum's finite normal set and computes its exact ratio for rational inputs, and yields an explicit certified approximation interval for the unrestricted constants in any fixed dimension. The unrestricted sharp formula and source codim-one conjecture remain open here. No external peer review, formalization or public submission.
