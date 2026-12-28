# Linear-dimension quantitative refinement of first-level finite convexification

Companion to exact 15,170-byte /agent_notes/Meyer-FiniteConvexification-Theorem12-OpenQuestion-Exact-AllCompactSets-FirstLevelSuffices-ExposedFaceFlag-ProximalSelection-DifferenceBody-Quantitative-Review-20261229.md, same source and priority program. The main all-flags proximal lemma there resolves Meyer's explicit Theorem1.2 question, and is not changed. This companion sharpens its coarse factorial estimate to a **linear dimension factor** and supplies a direct self-contained proof of the sufficiency, without invoking Meyer's Theorem1.2 or recursive Lemma3.3 as a black box. It deliberately uses and credits the radial-sweep idea of his Lemmas3.1 and 3.3. Two separate cold mathematical audits passed; no new numbered source solve.

Source Meyer arXiv:2610.26744v1 (19 October 2026), https://arxiv.org/html/2610.26744v1 lines228–347, especially Lemma3.3 previously bounding c by max{centered covering, (m+1) supremum of actual face convexification constants}, not by first-level covering radii. Our stronger source-open-question mechanism is the flagwise difference-body recovery and a single terminal error distributed across a chain of nested relative centroids. The primary/registry gate is in the parent manuscript (exact live repo, WRS, Diderot, Luminary zero).

## Theorem

Let A be nonempty compact in R^n, C=conv A, K nonempty compact convex with m=dim K≥1. Write K*=K−g(K), where g is relative centroid. Set
 R0=ρ^{K*}(A),
 R=sup_{u∈S^{n−1}} ρ^{K_u−K_u}(A_u).
Here ρ^G(B)=inf{r>0:conv B⊆B+rG}, extended values, and c^K(A)=inf{λ>0:A+λK convex}. Then whenever R finite, R0 finite and
             max{R0,R} ≤ c^K(A) ≤ max{R0,(m+1)R}.        (A)
Thus full finite convexification follows from a single first-level difference-body covering condition, with an explicit coefficient linear in the actual dimension of the convexifier, independent of the dimension of A or the flag length. No claim that m+1 is the optimal coefficient. The assumption m≥1 cannot be removed (A the boundary of a strictly convex body and K a point has R=0 but cannot convexify the interior).

One can replace m+1 in the upper bound by 1+s_*(K), where s_*(K) is the supremum over K and all its finite exposed-face flags F of the centroid asymmetry s(F)=inf{s≥0:−(F−g(F))⊆s(F−g(F))}; this is between 1 and m for positive-dimensional K (point face convention s=0). In particular, for centrally symmetric K with m≥2, every proper face has dimension at most m−1 and s(K)=1, so 1+s_*(K)≤m. Repeated/nonproper flags do not create new shapes. These refinements are bounds, not sharpness claims.

## Proof

Translate K so g(K)=0. For any λ making A+λK convex, it equals C+λK; since 0∈K, C⊆A+λK, hence R0≤λ. On any face u, A_u+λK_u=C_u+λK_u, so for any p∈K_u, C_u⊆A_u+λ(K_u−p)⊆A_u+λ(K_u−K_u). Thus R≤λ. Taking infimum gives the lower bound.

Assume R<∞. As in the main proof, R0<∞: for each boundary point c of C the first-level cover gives a∈A such that c−a lies in span(K−K). For interior c, move along a nonzero vector of this span to a boundary point of C. For lower affine dimension C every point is an ordinary boundary point and choose a normal to its affine hull. Uniform diam(C) bound on c−a and positive relative inradius of K centered at its centroid give finite R0.

Fix λ>max{R0,(m+1)R}, then choose r>R with λ>(m+1)r. By the all-flags lemma of the main manuscript, for every finite nonempty flag U,
 C_U⊆A_U+r(K_U−K_U).                                    (B)
We prove C+λK⊆A+λK. Points in C are already covered by λ>R0. Fix y∈(C+λK)\C.

We recursively decompose y through a nested flag of exposed faces. At stage i let C_i=C_{u_1,...,u_i}, K_i=K_{u_1,...,u_i}, p_i=g(K_i), with C_0=C,K_0=K,p_0=0. Initially y_0=y and allowed coefficient s_{−1}=λ; maintain y_i∈C_i+s_{i−1}(K_i−p_i). Define
  s_i=min{s∈[0,s_{i−1}]: y_i∈C_i+s(K_i−p_i)}.
It exists by compactness and continuity; since 0∈K_i−p_i the nested family also grows with s. If s_i=0 then y_i∈C_i, stop, writing c=y_i. Otherwise set E_i=span(C_i−C_i)+span(K_i−K_i) and work in a translate of this vector space containing y_i and every C_i+s(K_i−p_i). E_i is nonzero: otherwise all sets coincide independent of s and minimum is zero. For s_k↑s_i, s_k<s_i, the point y_i lies outside the corresponding compact convex set, so strictly separate it by a unit normal in E_i. Pass to a convergent subsequence of these unit normals to obtain u_{i+1}∈E_i, ||u_{i+1}||=1, with
 y_i∈(C_i+s_i(K_i−p_i))_{u_{i+1}}
     =(C_i)_{u_{i+1}}+s_i((K_i)_{u_{i+1}}−p_i)
     =C_{i+1}+s_i(K_{i+1}−p_i).                          (C)
The supporting equality follows continuity of support in s and normal, and y_i belongs to the set at s_i. Define p_{i+1}=g(K_{i+1}) and y_{i+1}=y_i−s_i(p_{i+1}−p_i). Equation (C) gives y_{i+1}∈C_{i+1}+s_i(K_{i+1}−p_{i+1}), completing recursion.

Every difference span of a face exposed by u_{i+1} lies in u_{i+1}^⊥ and the previous difference span. Consequently E_{i+1}⊆E_i∩u_{i+1}^⊥. Because u_{i+1} is a unit vector in E_i, its dimension strictly decreases. In at most n steps the process terminates at some depth j with s_j=0. Since y initially outside C, j≥1. Normals are pairwise orthogonal, but (B) in fact applies to arbitrary flags. This argument handles lower aff dimensions and directions with K_i full face in an orthogonal direction; no unjustified assumption that each K_i dimension individually decreases is required.

Telescoping the differences y_i−y_{i+1}=s_i(p_{i+1}−p_i) gives
 y=c+Σ_{i=1}^j (s_{i−1}−s_i)p_i .
Include t_0=λ−s_0≥0 and for i≥1 set t_i=s_{i−1}−s_i≥0. Then Σ_{i=0}^j t_i=λ, and since p_0=0,
                       y=c+Σ_{i=0}^j t_i p_i.            (D)
The point c belongs to C_j. By (B), select a∈A_j⊆A and d∈r(K_j−K_j) with c=a+d.

Now comes the gain: **the terminal difference d is paid once at all higher levels simultaneously, not independently at every stage**. All K_i contain K_j, so
 K_j−K_j⊆K_i−K_i⊆(dim K_i+1)(K_i−p_i)
                      ⊆(m+1)(K_i−p_i)
for every i=0,...,j, by the centroid asymmetry proved in the main paper. Since λ>(m+1)r and 0∈K_i−p_i, we have d/λ∈K_i−p_i for every i. Therefore p_i+d/λ∈K_i⊆K. Inserting c=a+d into (D) and using Σt_i=λ gives
             y−a=Σ_{i=0}^j t_i(p_i+d/λ) ∈ λ K
by convexity. Thus y∈A+λK. All points in C+λK covered, other inclusion immediate; hence A+λK=C+λK convex. Let λ decrease to the threshold in (A).

For asymmetry refinement, every K_i−K_i⊆(1+s_*(K))(K_i−p_i), so replace m+1 throughout by this uniform factor. All proper exposed faces of an m-dimensional compact convex set have dimension ≤m−1. If K centrally symmetric, s(K)=1 and any repeated full face does not change K; proper flag faces have asymmetry ≤m−1 by centroid inequality. For m≥2 this yields 1+s_*≤m. No claim that this coefficient is always attained.

## Scope and significance

The entire proof is finite-dimensional and works for compact nonconvex A with arbitrary geometry, arbitrary bounded convex positive-dimensional K, and boundary/relative-interior distinctions. No regularity or polytope hypothesis. The open question is fully settled by the first-level criterion; this companion replaces the coarse factorial bound by the linear one and does not depend on invoking Meyer's deeper iteration theorem. The radial decomposition follows the source's earlier radial sweep for one level, now used recursively with a single terminal difference-body lift; retain that attribution. No computation/Lean claim or optimal coefficient. No external peer review.