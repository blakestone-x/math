# The sharp projection factor after the unconditional projection conjecture: exact reduction to an n-dimensional restricted difference body

Internally reviewed candidate companion, December 25, 2026. Two independent mathematical cold audits passed: `Fradelizi-Unconditional-Projection-Restricted-Difference-Body-Director-Independent-Cold-Audit-20261225.md` and `Fradelizi-Manui-Meyer-Ndiaye-Restricted-Difference-Body-Variational-Factor-Independent-Recovery4-Cold-Audit-20261225.md`. No human review or Lean verification is asserted. Our separate dual-reviewed counterexample [1] already disproves Fradelizi–Manui–Meyer–Ndiaye Conjecture 3 in the minimal dimensions (4,2) with ratio 56/13, and characterizes the dimension pairs where the proposed factor 2^n is universally valid. The present companion does not repeat the original disproof claim. It identifies the correct variational problem for the sharp replacement factor when the ambient dimension is unrestricted, proves existence of a maximizing n-dimensional body for that problem, a strict Rogers–Shephard upper bound, and an explicit stronger lower value via a centered triangle. No numerical optimum for C_n, n≥2, is asserted.

## 1. Exact statement

For n≥1 let

    C_n = sup_{m≥n,K,E} vol_n(P_E K) / vol_n(P_E K^+),

where K ranges over full-dimensional unconditional convex bodies in R^m, K^+=K∩R^m_+, E ranges over n-dimensional linear subspaces, and P_E denotes orthogonal projection. This is the smallest factor uniform in all ambient dimensions for the inequality in [2, Conjecture 3, Eq(6)]. All volumes on E are n-dimensional. For any compact convex full-dimensional P⊂R^n with 0∈P define the restricted difference body

    D(P) = {a−b : a∈P, b∈P, a+b∈P}.                     (1)

**Theorem.**
(i) The exact sharp factor satisfies

    C_n = max_{P⊂R^n convex body, 0∈P} |D(P)|/|P|.         (2)

In particular the original unrestricted ambient-dimensional supremum reduces to a variational problem in precisely the projection dimension. Every polytope P containing0 admits a finite-dimensional exact representation by an unconditional polytope K and a rank-n linear map T, with T(K^+)=P and T(K)=D(P); all general P can be approximated in both images simultaneously by such finite realizations. The maximum in (2) is over P; it does not assert that some finite ambient-dimensional K attains C_n.

(ii) C_1=2, and for every n≥2,

    (16/3)^floor(n/2) 2^(n mod 2) ≤ C_n < binom(2n,n).    (3)

In particular 16/3≤ C_2 <6. The lower bound 16/3 is attained by a finite-dimensional unconditional polytope projection. There is no claim that 16/3 is the numerical optimum. 

(iii) Among simplices P with prescribed shape and arbitrary origin in P, the ratio |D(P)|/|P| is maximized when 0 is the barycenter. Its value for a triangle is 16/3. More generally for an n-simplex with barycentric coordinates c_i of 0, D(P) is affinely represented by the explicit polytope

    {δ∈R^(n+1): Σ_i δ_i=0, Σ_i max(c_i,|δ_i|)≤2}.         (4)

This is a precise computable description for simplices in every n, not an assertion that simplices maximize the ratio over all convex bodies.

## 2. Exact reduction and finite realization

The body D(P) is a compact convex set, as the image under (a,b)→a−b of the compact convex set of pairs satisfying a,b,a+b∈P. It is centrally symmetric about0 by swapping a,b. Since 0∈P, choosing b=0 or a=0 shows that P∪(−P)⊂D(P); in particular D(P) is full-dimensional. Directly D(P)⊂P−P.

Any rank-n map T:R^m→R^n gives the same volume ratio as orthogonal projection onto E=(ker T)^⊥, since T=(T|_E)P_E with a single invertible linear map multiplying both n-volumes by the same factor. Thus one may replace orthogonal projections by arbitrary full-rank linear maps throughout.

Let K be unconditional, and set P=T(K^+). This is a convex body with 0∈P: the origin is in the interior of a full-dimensional unconditional body (e.g., if a ball lies in K its opposite ball is in K, so their midpoint ball around0 is in K), hence K^+ contains a full-dimensional orthant portion and its surjective image is full-dimensional. Given x∈K, let x_+,x_- be its nonnegative positive/negative coordinate parts, so x=x_+−x_-, |x|=x_++x_-. All three x_+,x_-,|x| belong to K^+. For |x| this follows from unconditionality. For its coordinatewise contractions x_+,x_- use convexity and sign symmetry: setting any coordinate to 0 by averaging with the corresponding sign-flipped vector keeps the point in K. Therefore a=T x_+, b=T x_- belong to P and a+b=T|x| belongs to P. Consequently

    T K ⊂ D(T K^+).                                      (5)

This proves the upper direction in (2).

Now let P be a polytope with nonempty interior and 0∈P. D(P) is also a polytope because it is a linear image of a bounded polytope described by the linear constraints a,b,a+b∈P. For each vertex v of D(P) choose one witness (a_v,b_v) with v=a_v−b_v and a_v,b_v,a_v+b_v∈P. We use disjoint coordinate pairs, one pair (i_v,j_v) per such witness. In R^m define a box B_v=[−1,1]e_{i_v}+[−1,1]e_{j_v}. The two corresponding columns of T are a_v,b_v, so the image of its positive orthant portion is exactly conv(0,a_v,b_v,a_v+b_v)⊂P, and the full box image contains v. Additionally for each vertex p of P use one independent coordinate k_p and singleton box B_p=[−1,1]e_{k_p}, with T e_{k_p}=p. Its positive portion image is [0,p]⊂P. All coordinates used are distinct apart from intentional use within each two-coordinate box. 

Let K be the convex hull of all boxes. It is an unconditional full-dimensional polytope, since it contains all ±e_i (each coordinate appears in its corresponding box). The map T is surjective because its columns include every vertex of the full-dimensional body P. As shown in [1] and recalled directly here, K^+ is precisely the convex hull of the positive boxes: for any x=Σ λ_l y_l≥0 in K write y=Σ λ_l |y_l|≥x, then contract all coordinates by x_i/y_i∈[0,1] (0 if y_i=0) to produce x as a convex combination of points in the positive boxes. Thus TK^+⊂P, and contains all vertices p of P, so equals P. Also TK contains every vertex v of D(P), hence contains D(P); inclusion (5) yields equality.

For general compact convex full-dimensional P with 0∈P, fix ε>0 and take finite ε-nets in P and D(P), with all net points belonging to their corresponding bodies. For each net point q∈D(P) use any witness (a_q,b_q) exactly as before; for each net point p∈P include a singleton box; additionally include a fixed finite set of n linearly independent points of P (exists because P is full-dimensional and contains0) among singleton columns. The same construction gives rank n, full-dimensional unconditional K, and TK^+⊂P contains the ε-net of P, while TK⊂D(P) by (5) and monotonicity of D under inclusion, and contains the ε-net of D(P). Thus both images converge in Hausdorff distance to their respective bodies as ε↓0. Volume continuity for convex bodies and nonzero denominator gives ratio convergence. This establishes the equality of the supremum defining C_n and the supremum on the right of (2), without assuming any continuity of D at boundary-origin bodies. 

## 3. Attainment and strict uniform upper bound

The function |D(P)|/|P| is invariant under nonsingular **linear** maps, because D(LP)=L D(P). We do not translate P in normalization, since the position of 0 matters. By the classical John ellipsoid theorem [3], for each P there exists an ellipsoid c+A B_n contained in P with P⊂c+n A B_n, where A is positive definite. Apply only A^{-1} to P. This gives a normalized body Q and center c'=A^{-1}c with

    c'+B_n ⊂ Q ⊂ c'+n B_n,     0∈Q.

Thus |c'|≤n, Q⊂2n B_n, |Q|≥|B_n|. Take a maximizing sequence in this normalized class, whose supremum is finite by the Rogers–Shephard difference-body inequality [4]. By Blaschke selection there is a Hausdorff convergent subsequence Q_j→Q with Q compact convex; after subselection c'_j→c', so Q contains c'+B_n, is full-dimensional, and contains0. The denominator is continuous under this convergence.

We only need upper semicontinuity of the numerator. If z_j∈D(Q_j), take witnesses a_j,b_j∈Q_j with a_j+b_j∈Q_j. All lie in fixed compact ball, so every subsequential limit z has witnesses a,b∈Q with a+b∈Q and z=a−b, hence belongs to D(Q). This sequential property implies that for any ε>0, eventually D(Q_j)⊂D(Q)+ε B_n; otherwise choose z_j outside that neighborhood and pass to a convergent subsequence. Monotonicity of volume and continuity of parallel-body volumes as ε↓0 now give limsup_j |D(Q_j)|≤|D(Q)|. No restriction that 0 lies in the interior is used. Thus Q attains the maximum in (2).

For every P, D(P)⊂P−P, so |D(P)|/|P|≤binom(2n,n) by the classical Rogers–Shephard inequality, with equality in the latter only for simplices [4]. Suppose the attained maximum in (2) were binom(2n,n). Then the maximizing P would be a simplex, and volume equality for the nested compact full-dimensional convex sets D(P)⊂P−P would force equality of the bodies (a proper compact convex subset of a full-dimensional convex body has strictly smaller volume). Let its vertices be v_0,...,v_n, and let c_i≥0, Σ_i c_i=1 be the barycentric coordinates of 0 in P. For i≠j, the vector v_i−v_j belongs to P−P; if it belongs to D(P), any witnesses a,b∈P for this difference must be a=v_i,b=v_j, because their respective barycentric vectors α,β satisfy α−β=e_i−e_j (affine independence), forcing α_i=β_j=1. Hence v_i+v_j must belong to P. Its affine barycentric coordinates are e_i+e_j−c. For n≥2 and any k, choose distinct i,j with k∉{i,j}. Membership demands −c_k≥0, so c_k=0. This holds for every k and contradicts Σ c_k=1. Therefore equality is impossible for n≥2; attainment proves the strict uniform bound C_n<binom(2n,n).

For n=1 the Rogers–Shephard bound is 2 and is attained by any centrally symmetric interval P about0: D(P)=2P using a=x,b=−x for x∈P, with a+b=0∈P. The same observation gives ratio 2^n on any origin-symmetric P, but larger ratios are possible as follows.

## 4. Simplex description, best origin, and exact triangle lower bound

Fix a simplex P with origin barycentric coordinates c=(c_i). In barycentric difference coordinates δ_i=α_i−β_i for witnesses a,b, necessarily Σδ_i=0. Set s_i=α_i+β_i. Then s_i≥|δ_i|, and membership a+b∈P is exactly s_i−c_i≥0 for all i (these coordinates sum1). Also Σ s_i=2. Such nonnegative s with Σ s_i=2 exists if and only if Σ max(c_i,|δ_i|)≤2. Conversely any such s gives α=(s+δ)/2 and β=(s−δ)/2 both nonnegative, sum1, and the vector with barycentric difference δ is in D(P). Differences represented by δ determine unique Euclidean vector via affine independence, proving (4).

For an arbitrary fixed convex body S and origin choice p∈S, write D_p={a−b:a,b∈S, a+b−p∈S}; this equals D(S−p) by subtracting p from both witnesses. For p0,p1 and t∈[0,1], convex combination of any respective witnesses gives

   (1−t) D_{p0} + t D_{p1} ⊂ D_{(1−t)p0+tp1}.

Brunn–Minkowski implies p↦|D_p|^{1/n} is concave. If S is a simplex, each permutation of its vertices extends to an affine automorphism of S with absolute determinant1 (by volume invariance), and D_p is transported by its linear part, so its volume is invariant under this permutation of p. Averaging all permutations gives the barycenter; concavity proves that the maximum over origins occurs there. This is not a uniqueness assertion.

For a centered triangle use standard simplex vertices (0,0),(1,0),(0,1) translated by (−1/3,−1/3); area 1/2. Coordinates δ_1,δ_2 on Σδ_i=0 (w.l.o.g. the indices of the two coordinate vertices) give the Euclidean difference vector directly, with δ_0=−δ_1−δ_2. In (4) take all c_i=1/3. The plane splits into six sign sectors, mapped to each other by coordinate permutations and sign reversal; the induced linear maps on δ_1,δ_2 have absolute determinant1 (integer unimodular in this coordinate system). Consider sector x=δ_1≥0, y=δ_2≥0, δ_0=−x−y. The condition is

    max(1/3,x)+max(1/3,y)+max(1/3,x+y) ≤ 2.

On the nonnegative quadrant this is equivalent to the three inequalities

    x+y≤1,   x+2y≤5/3,   2x+y≤5/3.

Indeed if both x,y≥1/3 the maximum sum is 2(x+y), and other two inequalities follow; if x<1/3≤y the sum is 1/3+x+2y, with the other two inequalities automatic from this and x≤1/3; the case y<1/3≤x is symmetric. If x,y≤1/3 every inequality holds, as does the original max condition. These cases include boundaries. The sector polygon has vertices (0,0),(5/6,0),(2/3,1/3),(1/3,2/3),(0,5/6). Its area is 1/2−2(1/36)=4/9: start with unit right triangle and remove two disjoint corner triangles, each of base1/3 and height1/6. The whole D area is six times this, namely 8/3. The ratio to area(P)=1/2 is 16/3.

Since P is a triangle, the exact finite realization of Section2 applies. In fact D(P) has eighteen vertices: six permutations of (5/6,−5/6,0), and the twelve permutations and sign reversals of (2/3,1/3,−1), in barycentric difference coordinates. For each of nine antipodal pairs choose one δ, let s_i=max(1/3,|δ_i|) (sum 2 on every listed vertex), use witnesses with barycentric vectors (s+δ)/2,(s−δ)/2. One private coordinate pair per antipodal pair of vertices suffices since its full box also projects to −δ. Include three singleton coordinates for vertices of P, so an explicit rational exact realization exists with m=21. This is a finite-dimensional existence certificate; it is not a minimal ambient-dimension claim.

Finally D respects orthogonal Cartesian products: D(P×Q)=D(P)×D(Q) immediately from independent witnessing pairs. Taking products of centered triangles and, in odd dimension, one centered interval, gives the lower bound in (3). This works in some finite ambient dimension for every n, by the polytope realization. The earlier m=4 counterexample [1] remains the minimal possible dimension pair; the stronger factor 16/3 here uses greater ambient dimension.

## 5. Sources, credit, and scope

[1] Separate internally dual-reviewed December25 counterexample, *A counterexample to the unconditional projection conjecture of Fradelizi–Manui–Meyer–Ndiaye*, exact reviewed source `Fradelizi-Manui-Meyer-Ndiaye-Conjecture3-Unconditional-Projection-Exact-Four-Dimensional-Counterexample-All-Dimension-Pairs-Reviewed-v2-20261225.md`. It already establishes the negative answer in every m≥n+2,n≥2, ratio56/13 in m4,n2, and dimension-pair classification against source Propositions3,4. No duplicate claim to original conjecture disproof. The new result is variational factor reduction, finite realization and strict uniform upper, simplex description and stronger lower.

[2] M. Fradelizi, A. Manui, M. Meyer, C.S. Ndiaye, *L_p-Rogers--Shephard type inequalities for L_p-zonoids and symmetric bodies*, arXiv:2607.03582v1, July3 2026, https://arxiv.org/pdf/2607.03582v1, Conjecture3, Eq(6), p3 and definition of unconditional immediately above. Direct source exact. The separate Conjectures1,2 (L_p-zonoids/ℓ_q-balls) and Conjecture4 (centrally symmetric shifted-body L_p sum) not addressed.

[3] F. John, *Extremum problems with inequalities as subsidiary conditions*, Studies and Essays Presented to R. Courant on his 60th Birthday (1948),187–204. Standard nonsymmetric ellipsoid inclusion; Blaschke selection, convex-body volume continuity, and Brunn–Minkowski are classical and credited, not new.

[4] C. A. Rogers and G. C. Shephard, *The difference body of a convex body*, Archiv der Mathematik 8 (1957),220–233. Classical difference-body inequality and equality iff simplex. We use it as prior, not derive a competing estimate.

Direct WRS gate across 12,447 works/12,637 versions source ID 2607.03582 and author/unconditional projection terms zero as previously verified. Supplementary direct WRS searches for unconditional projection restricted difference body, projection positive orthant sharp universal factor, and Fradelizi Manui Meyer Ndiaye difference body all returned zero. Direct LTS exact source returned only two known planar Corollary29 formal results, unrelated to Conjecture3. Indexed EP/Hexagon/Diderot exact source and projection queries found no exact matching result; conventional indexed queries on restricted midpoint difference bodies and a+b,a−b constraints returned classical Rogers–Shephard difference bodies and related symmetry bodies, but no exact reduction/triangle result identified. Internal repo exact source was empty before [1]. Priority provisional, not a certificate of historical firstness; no human acceptance or formalization. 

**End candidate.**
