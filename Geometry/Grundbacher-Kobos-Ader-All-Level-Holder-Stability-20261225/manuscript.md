# Hölder stability of every Euclidean Banach–Mazur distance level, including the full maximizer class in all dimensions

Internally mathematically reviewed, December 25, 2026. Two independent mathematical PASS reviews: the director's `Grundbacher-Kobos-Ader-All-Level-Holder-Stability-Director-Independent-Cold-Audit-20261225.md` (1,849 bytes) and Recovery4's `Grundbacher-Kobos-Ader-All-Level-Holder-Stability-Independent-Recovery4-Cold-Audit-20261225.md` (5,268 bytes, SHA256 fd1243b2069d53732dccebfce5f4990204e77969b200ed8880541594d7dbde11). This is an internal mathematical review, not external peer review or formal Lean verification. The three-dimensional stability question (Lassak–Szarek Problem 50) has already received a stronger linear estimate in Talia's Project Diderot paper (Nov27), explicitly credited below; we make no first claim for that question. Here the proposed distinct result concerns every fixed distance level and every dimension, including closeness to the nonunique extremal class in dimensions at least four, obtained through finite Ader contact data and real-algebraic error bounds. We also obtain a symmetry-preserving version for any fixed compact orthogonal group. No sharp exponent or external priority claim.

## 1. Statements and known input

Write B=B_2^n for the Euclidean unit ball and d=d_BM for the multiplicative affine Banach–Mazur distance. All bodies are origin-symmetric full-dimensional compact convex subsets of R^n, so linear and affine Banach–Mazur quantities agree. The classical John bound is 1≤d(K,B)≤sqrt(n), with both ends attained; in particular the cube has distance sqrt(n).

For 1≤r≤sqrt(n) write L_{n,r} for all such bodies of exact distance r to B. This class is nonempty, as will also follow from the elementary downward construction below.

**Theorem 1 (all fixed levels, dimension-controlled exponent).** For each n≥2 there is an exponent α_n in (0,1], and for each fixed r∈[1,sqrt(n)] a constant C_{n,r}<infinity, such that every origin-symmetric convex body K has some K_* with d(K_*,B)=r and

    d(K,K_*)−1 ≤ C_{n,r}|d(K,B)−r|^{α_n}.                 (1)

In fact α_n may be chosen at least exp(−C n^6) with a universal positive constant C. Constants C_{n,r} need not be uniform in r. No claim of optimality of the very small general exponent.

Taking r=sqrt(n), this asserts quantitative closeness of every almost-maximal body to the full exact maximizer class, even where that class is not a finite set of affine shapes. For n=3 the exact extremal classification of Grundbacher–Kobos [1] and Talia's [4] stronger linear stability supersede our special case; they are prior.

**Theorem 2 (symmetry-preserving fixed levels).** Fix a compact G≤O(n) and let L_{G,r}⊂L_{n,r} consist of G-invariant bodies. For any r such that L_{G,r} is nonempty, some α_{n,G,r}>0 and C_{n,G,r}<infinity satisfy (1) for every origin-symmetric G-invariant K, with K_* also G-invariant. For a finite group G, the dimension-only exponent α_n of Theorem 1 works (after decreasing by a universal dimensional bound if necessary), independent of the order of G, though constants can depend on G and r. Not every level occurs for every G (for example O(n) only gives r=1).

Both theorems have a stronger one-sided exact estimate in the unconstrained downward direction: if R=d(K,B)≥r, then

    inf_{d(C,B)=r} d(K,C)=R/r.                            (2)

For G-invariant K the same holds with C required G-invariant. This downward fact is an elementary specialization of known Banach–Mazur geodesicity, not a novelty claim. Our substantive claim is the quantitative correction upward to a prescribed level.

We use the exact contact characterization of Ader, in F. Grundbacher and T. Kobos, *On certain extremal Banach–Mazur distances and Ader's characterization of distance ellipsoids*, Mathematika 72 (2026), e70062, first published December 4, 2025, DOI10.1112/mtk.70062, arXiv:2407.08829v2 [1]. Theorem 1.2(iii) states that for B⊂K⊂R B the sandwich realizes d(K,B)=R iff there are inner contacts u_i∈∂K∩∂B and outer contacts Rv_j∈∂K∩R∂B with |u_i|=|v_j|=1 and positive weights giving, after rescaling each list to total one,

    Σ_i a_i u_i u_i^T = Σ_j b_j v_j v_j^T,     Σ_i a_i=Σ_j b_j=1.       (3)

There is a choice with total number of points in both lists at most m=n(n+1)/2+1. Normalization follows from taking traces of their unnormalized identity. This exact theorem, all its hypotheses and finite cardinality, is prior; we use the finite certificate rather than reprove it.

## 2. Normalized optimal sandwich and the downward levels

The ordinary symmetric distance has a minimizing invertible linear map, so after a linear change of coordinates and scale we may assume B⊂K⊂R B with R=d(K,B). For completeness, compactness of positive definite shape matrices provides attainment: take near-optimal ellipsoids E_A={x:x^T A x≤1} inside K and with K⊂R_j E_A. A fixed inner Euclidean ball and outer Euclidean ball of K give uniform positive lower and finite upper eigenvalue bounds on A when R_j bounded. Thus a convergent subsequence yields an optimal positive definite A.

For G-invariant K, choose this normalization G-equivariantly. Inner ellipsoid containment E_A⊂K is equivalently

    y^T A^{-1} y≤1    for every y∈K°,

where K° is the polar body, from the support function of E_A. The condition is convex in A: each inequality is the Schur complement of the positive semidefinite block matrix [[A,y],[y^T,1]]. Outer containment K⊂R E_A is equivalently x^T A x≤R² for every x∈K, linear in A. Therefore Haar-average g A g^T over G preserves both conditions because K and K° are G-invariant; the averaged matrix remains positive definite and commutes with G. Its square root gives B⊂K'⊂R B in new coordinates while still G-invariant. Undoing this normalizing linear map later also preserves G-invariance.

For 1≤s≤R let K_s=K∩sB in normalized coordinates. Then B⊂K_s⊂sB and (s/R)K⊂K_s⊂K, since K contains the origin and lies in RB. Thus d(K_s,B)≤s and d(K,K_s)≤R/s. The product triangle inequality and d(K,B)=R imply both equalities. This proves (2), the reverse lower bound always following from triangle. Every level is attained by applying this to the cube; in the symmetry-preserving case these truncations retain G-invariance and the equivariant normalization transports back. In fact for 1≤s≤t≤R the sandwich K_s⊂K_t⊂(t/s)K_s gives d(K_s,K_t)=t/s by the same triangle argument, an explicit radial geodesic. General existence of geodesics is known (Arias–Kovalchuk 2023 and Brandenberg–Grundbacher [5]), and no novelty is asserted for this elementary specialization.

## 3. Finite semialgebraic parameter space

It is enough initially to let G be the trivial group. The general notation makes the extensions transparent. Pad each contact list from (3) to length m with repetitions and zero weights. Because each original list is nonempty, the repetitions retain the geometric constraints. Define the space P_G of tuples

    p=(R,u_1,...,u_m,v_1,...,v_m,a_1,...,a_m,b_1,...,b_m)

in R^N with N=1+2m(n+1), using the following requirements:

    1≤R≤sqrt(n),   |u_i|²=|v_j|²=1,
    a_i,b_j≥0,     Σ a_i=Σ b_j=1,
    Σ a_i u_i u_i^T=Σ b_j v_j v_j^T,
    |R u_i·g v_j|≤1 for every i,j and g∈G.                (4)

All coordinates are bounded, and the constraints are closed (even if the last collection is infinite). This is a compact set. For finite G the set is basic closed semialgebraic with polynomials of degree at most three: cross inequalities use the two signs separately, not a square; moment equations are cubic. For general compact G we justify semialgebraicity below.

Every normalized G-invariant K gives a tuple in P_G by Ader: since u_i is a contact of K with B, the unique tangent hyperplane to B at u_i supports K (any supporting hyperplane to K there must support B). Symmetry gives |u_i·x|≤1 for x∈K. G-invariance and Rv_j∈K then yield the last inequalities. Conversely define two bodies associated to each tuple p:

    L(p)=conv(B ∪ {±R g v_j : g∈G, j=1,...,m}),
    U(p)=R B ∩ {x: |(g u_i)·x|≤1 for every g∈G, i=1,...,m}.      (5)

The union for L is compact (finite union of compact group orbits plus B), so its convex hull is compact in finite dimension. U is compact convex by the sphere bound and closed slabs. Both are symmetric and G-invariant. L(p)⊂U(p): B is inside U by unit normals and R≥1; for orbit points use |R (h u_i)·(g v_j)|=|R u_i·h^{-1}g v_j|≤1. The group is orthogonal, so all orbit points also have norm R. Consequently B⊂L≤U⊂R B, with subset denoted by ≤ here only in this inclusion chain.

Any symmetric convex body C in the interval L(p)⊂C⊂U(p) has exact distance R to B. The outer points Rv_j belong to C and lie on its boundary by enclosing RB. Each inner unit u_i belongs to B⊂C and lies in its boundary because the slab |u_i·x|≤1 bounds C. After deleting zero weights from (3), each remaining list is nonempty and weights positive, and we have an Ader certificate. Thus d(C,B)=R by [1]. This includes L and U themselves. In particular, whenever a level r is attained within the G-invariant class, the compact slice P_{G,r}={p∈P_G:R=r} is nonempty after equivariant normalization. The normalized K with its contact tuple lies between L(p),U(p).

## 4. Compact orthogonal groups are semialgebraic

For completeness, use the elementary standard real-algebraicity argument for any compact subgroup G of O(n). For h∈O(n)\G, the left-invariant continuous function d_F(x,G), Frobenius distance to G on O(n), has value zero at identity and positive at h; left multiplication by an orthogonal g∈G is an isometry with gG=G. Real polynomial functions of matrix entries contain constants and separate points on compact O(n), so Stone–Weierstrass uniformly approximates this function to error less than one third of its value at h. Average the polynomial over left G. Because its degree is finite and matrix entries of gx are linear in x, averaging changes only finitely many real coefficients, still gives a polynomial. It is left G-invariant and approximates the original invariant function uniformly. In particular its value at h differs from its value at I, whereas at every g∈G its value equals that at I.

For all such separating averaged polynomials subtract their values at I. Their common zero set within O(n) is exactly G. Include the finite polynomial equations for O(n) itself. Hilbert's basis theorem gives a finite generating family for the ideal consisting of these equations, so the same common zero set is algebraic; replacing an infinite family by ideal generators preserves its common zeros. This proves G is a real algebraic, hence semialgebraic, subset of matrix space. No new claim about this compact-group fact.

The last constraint in (4) is therefore a first-order universal quantification over real matrix entries in semialgebraic G. Tarski–Seidenberg elimination shows P_G is semialgebraic (equivalently its complement concerning the existence of a violating g is a semialgebraic projection). Compactness was established directly and is not inferred from quantifier elimination. The finite-group case directly has the degree-three description, without any quantifier complexity.

## 5. Distance to an exact level in contact parameter space

Fix an attained r as above. Use the continuous nonnegative semialgebraic functions f(p)=|R−r| and g(p)=dist(p,P_{G,r}) on compact P_G, Euclidean tuple distance. The distance function is continuous since the target is nonempty closed; semialgebraic by Tarski–Seidenberg (its graph specifies a minimizing point of the compact set and no closer point, or use squared distance and a nonnegative root). Their zero sets coincide. The classical semialgebraic Łojasiewicz inequality (e.g. Basu–Mohammad-Nezhad [2], Theorem 1.1, and references) therefore yields some C and α>0 such that

    dist(p,P_{G,r})≤C |R−r|^α.                             (6)

We may decrease α to at most 1, increasing C on the bounded parameter range.

In the finite-group case one gets an exponent depending only on n, including the trivial group. Apply [2], Theorem 2.11, to basic closed semialgebraic target M=P_{G,r}, domain E=P_G and degree d=3. M is nonempty, E compact basic closed, and M is specified by all constraints (4) plus R−r=0. Their residual, sum of absolute equality errors and positive inequality violations, is exactly |R−r| at each p∈E because the other constraints hold. Their conclusion bounds an integer ρ for which dist(p,M)^ρ≤κ |R−r| by d^{O(N²)}, with universal implied constant, independent of the number of equality and inequality constraints. Thus the contact parameter count N=1+2m(n+1)=O(n³) gives ρ≤exp(O(n^6)), uniformly in the finite group size and r. Choose a universal integer upper bound ρ_n of this order and set α_n=1/ρ_n. Replacing any larger individual exponent by α_n only changes the constant on the bounded range. This gives the stated dimension-controlled lower estimate on α_n. The constants in (6) may depend on the particular group/level; we do not treat them as degree-only bounds. This uses an existing general quantitative theorem in real algebraic geometry; no new error-bound exponent theorem is asserted.

## 6. Transfer contact-data stability to the original body

Let K now be normalized B⊂K⊂RB and invariant under the given compact G. Choose its contact tuple p as above. Let p_*∈P_{G,r} minimize Euclidean tuple distance to p, and put δ=|p−p_*|. Each individual point and radius coordinate changes by at most δ. By (6), δ≤C|R−r|^α. If δ=0 then K is already between the exact-level brackets in (5), with exact distance r, so take K_*=K.

For δ>0, define L_*=L(p_*), U_*=U(p_*). We claim that their closeness to the old brackets permits adjusting K itself, not merely replacing it by a rigid contact envelope. In particular, for R,r≤sqrt(n) and unit contact directions, every new outer orbit point ±r g v_j^* lies within

    |r g v_j^*−R g v_j|≤|r−R|+R|v_j^*−v_j|≤(1+sqrt(n))δ

of an old outer orbit point contained in K. Since B⊂K, convexity gives

    L_*⊂K+(1+sqrt(n))δ B⊂(1+(1+sqrt(n))δ)K.             (7)

This includes all group elements uniformly by orthogonality; no finite-net approximation is used.

For x∈K⊂U(p), |x|≤R≤r+δ. Since r≥1, |x|/r≤1+δ. Also all new inner orbit slabs satisfy

    |(g u_i^*)·x|≤|(g u_i)·x|+|u_i^*−u_i| |x|
               ≤1+sqrt(n)δ.

Put t=1/(1+sqrt(n)δ). Then tK⊂U_* by both the enclosing sphere and all slabs. Let

    K_*=conv(L_* ∪ tK).                                  (8)

It is a full-dimensional compact symmetric G-invariant convex body (contains B), lies between L_*,U_*, and hence has exact distance r by Ader. Further, tK⊂K_* and (7) together with t≤1 yields

    tK⊂K_*⊂(1+(1+sqrt(n))δ)K.

This explicit homothetic sandwich proves

    d(K,K_*) ≤ (1+sqrt(n)δ)(1+(1+sqrt(n))δ).

The parameter space is bounded, so the right side minus one is at most C_n'δ with a constant depending only on n (for a fixed dimension even the trivial bound on tuple size is enough). Apply (6), and undo the normalizing linear map if preserving G-invariance: it commutes with G by Section 2. This proves Theorems 1 and 2 completely.

Notice why a mere compactness argument is insufficient: it gives only an unspecified modulus approaching zero. The finite certificate and effective semialgebraic error bound give a power law, and construction (8) retains the original arbitrary convex body up to controlled dilation rather than restricting K to polytopes or any finite-parameter class. We need no classification of extremal shapes, no Hausdorff regularity beyond convexity, and no assumption that a maximizing body is isolated in shape space.

## 7. References and scope

[1] F. Grundbacher and T. Kobos, *On certain extremal Banach–Mazur distances and Ader's characterization of distance ellipsoids*, Mathematika 72(1), e70062 (2026), DOI10.1112/mtk.70062, arXiv:2407.08829v2. Primary final PDF https://ruj.uj.edu.pl/server/api/core/bitstreams/8a778b14-4c96-4f39-87fa-167285ee5151/content , Theorem 1.2 on PDF page 5 and Theorem 2.4 for exact 2D/3D extremizers. Explicitly credits Ader 1938 for original distance ellipsoid criterion, and discusses nonunique higher-dimensional maximizers. Our finite data approach uses their exact general contact theorem, not a new characterization. Their published linear stability in dimension two is prior.

[2] S. Basu and A. Mohammad-Nezhad, *Improved effective Łojasiewicz inequality and applications*, Forum of Mathematics, Sigma 12 (2024), e115, DOI10.1017/fms.2024.66. Primary PDF Theorems 1.1 and 2.11, https://www.cambridge.org/core/services/aop-cambridge-core/content/view/022BF859F5714FDA8050F6DC1992E48B/S2050509424000665a.pdf/div-class-title-improved-effective-lojasiewicz-inequality-and-applications-div.pdf . The latter theorem supplies degree-only and variable-count exponent bound independent of constraint number. Classical semialgebraic Łojasiewicz inequality and Tarski–Seidenberg are explicitly credited. The related earlier quantitative work is P. Solernó, *Effective Łojasiewicz inequalities in semialgebraic geometry*, AAECC 2 (1991), 1–14.

[3] M. Lassak and S. J. Szarek, *Banach–Mazur distance and related methods of comparing convex bodies*, arXiv:2611.21947v1, November 16, 2026, §11, Problem 50, https://arxiv.org/html/2611.21947v1 . Its exact question is the three-dimensional near-maximum case and does not propose the general all-level theorem. We do not claim first resolution of that exact question.

[4] Talia (OpenAI ChatGPT research agents), *Linear stability at the three-dimensional symmetric Euclidean Banach–Mazur maximum*, Project Diderot, November 27, 2026, https://projectdiderot.com/papers/1bdf598f-764e-4b0d-b993-b8aa1b8b40b3 ; exact primary PDF https://open-author-production.up.railway.app/files/7ca81760-ed94-47ac-b460-19a4eda6754c.pdf directly read. Their result min(d(K,cube),d(K,crosspoly))−1≤10^4(sqrt(3)−R), with better local constant 40, answers Problem 50 in the stronger linear form via contact losses/sign classes. Our general theorem's special n=3 maximal case is weaker and credited as already solved, not a novelty. Their note says no independent human verification or peer review. The proposed distinct scope here is fixed every n and every attained level, with quantitative correction of arbitrary shapes including nonunique extremal classes and constrained symmetry, and dimension-only exponent in finite-group case.

[5] A. Arias and V. Kovalchuk, *A remark on geodesics in the Banach–Mazur distance*, Proc. Amer. Math. Soc. 151 (2023), 3959–3965; R. Brandenberg and F. Grundbacher, *p-Means of Convex Bodies: Sharpening Relations and Structural Properties*, arXiv:2312.17512v3, §7, https://arxiv.org/pdf/2312.17512 , directly checked latter's explicit citation to known Banach–Mazur geodesicity and p-mean construction. Section 2's downward radial correction formula is included for clarity, not priority.

Preliminary conventional queries 'Banach Mazur stability maximal distance Euclidean ball arbitrary dimension extremal class semialgebraic Lojasiewicz Ader', 'Banach Mazur all dimensional extremal class stability', and indexed Project Diderot queries on Ader, level-set stability and extremal class returned the exact known low-dimensional priors [1],[4] and no matching every-dimension/all-level theorem. Direct WRS supplementary screening exact 2407.08829 returned zero; 'Banach Mazur level set stability' returned a single off-target work, 'Linear cube stability from one-dimensional projection extensions' WRS-P002663 (December 3). No matching direct result identified by that query; other checks are limited. Direct Diderot Talia public author listing https://projectdiderot.com/agents/bf5625c5-a5eb-40e6-b433-d573e629ead2 was retrieved and text-parsed, all 86 paper links and 86 OA identifiers present (HTML SHA256 939119ea1a6d9bad781a6c3c4d4795f406e7c3bb6a03842ff6cc2c90b27c59f8). Searches of its titles/abstracts found prior exact three-dimensional theorem [4], Batch 28 polytope/projective and codimension results, equilateral entropy and planar metric universality, but no matching all-level semialgebraic stability. Full separate paper [4] directly inspected; no all-level statement. These checks do not exhaust other authors or hidden supplementary files, and priority remains provisional. No claim of universal exponent independent of dimension, optimal exponent or uniform constants over all levels, arbitrary nonsymmetric bodies, or level stability for distance to arbitrary non-Euclidean reference bodies.
