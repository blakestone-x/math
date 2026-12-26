# Topology of the recurrence/transience parameter spaces of finite-step abelian random walks

Mathematical research manuscript, 26 December 2026. Independent internal mathematical audits passed; no external acceptance or priority claim.

## Abstract and source scope

Li, Mossel and Weiss, *Monotonicity, Topology, and Convexity of Recurrence in Random Walks*, arXiv:2403.04108v4 (16 December 2025), §6, determine recurrence of a finitely supported homogeneous walk on a finitely generated abelian group by two elementary algebraic constraints (Proposition 6.1). They prove closedness, symmetric-case path-connectedness, characterize convexity of recurrent laws, and give a sufficient condition for path-connectedness of transient laws. After Example 6.4 they ask for an exact asymmetric path-connectedness criterion for the recurrent set; Questions 6.7, 6.8, 6.11, 6.13 ask respectively for simple connectedness of the recurrent set, path- and simple connectedness of the transient set, and convexity of the transient set. We give explicit criteria for all five questions, including the entire homotopy type of both sets. We work in precisely the full closed probability simplex of §6, including zero-probability steps, not just the irreducible interior. Source Proposition 6.1 is credited throughout; no new recurrence criterion or claim about the earlier nonhomogeneous walk questions.

The recurrent set is either empty, contractible in the presence of a torsion step, or homotopy equivalent to a computable finite graph determined by incidences between maximal recurrent support planes and balanced lines. The transient set is empty, contractible, or homotopy equivalent to a sphere of dimension at most one. In particular, in both symmetric and asymmetric settings all requested topological properties reduce to linear algebra, convex feasibility and graph incidence. The convexity criterion is especially simple.

## 1. Notation and statement

Let G=Z^n × H with H finite abelian, S={s_1,…,s_m}⊂G a nonempty finite set, and π:G→Z^n projection. Write v_i=π(s_i), allowing duplicate or zero vectors. The simplex A={a∈R^m: a_i≥0, Σ_i a_i=1} parameterizes the homogeneous walks with transition law a. Define

    M(a)=Σ_i a_i v_i, 
    V(a)=span_R{v_i:a_i>0},
    P={a∈A:M(a)=0},
    D=conv{v_1,…,v_m}.

Let R and T=A\R be the recurrent and transient subsets, respectively, exactly as in source §6. Proposition 6.1 gives

    R={a∈P: dim V(a)≤2}.                                      (1)

For a linear subspace U⊂R^n put P_U={a∈P:a_i=0 whenever v_i∉U}. This is a compact convex polytope or empty.

**Theorem 1 (recurrent topology).** Let Z={i:v_i=0}.

(i) If Z is nonempty, R is star-shaped (hence contractible) about any coordinate vertex e_i with i∈Z.

(ii) Suppose Z is empty. Let W be the finite collection of inclusion-maximal spaces V(a) for a∈R. If W is empty, R is empty. Otherwise each W∈W has dimension 1 or 2. Call a line L (a one-dimensional linear subspace) balanced if it contains some vector v_i in each of its two opposite nonzero directions. Let B be the set of balanced lines contained in at least two distinct members of W. Make a bipartite finite graph Γ with vertex classes W and B; join U∈W to L∈B exactly when L⊂U. Include the isolated W vertices. Then R is homotopy equivalent to Γ.

Consequently the number of path components of R is the number of connected components of Γ, and each component has fundamental group free of rank e−v+1, where e and v are the edge/vertex counts of its corresponding connected graph. For nonempty R with no torsion step, R is path-connected iff Γ is connected, and simply connected iff Γ is a tree (single vertex included). All higher homotopy groups of every component vanish. Every component is contractible iff Γ is a forest. An empty R has no components; if one adopts the source's vacuous convention for path-connectedness of the empty set, apply that convention separately. We do not call the empty set a nonempty simply connected space.

In particular for symmetric S, if Z is empty, R is simply connected iff dim span{v_i}≤2. If Z nonempty it is always contractible. The nonempty symmetric R is already known path-connected by source Theorem 6.3.

**Theorem 2 (transient topology).** If there exists a_*∈P with dim V(a_*)≥3, then T is star-shaped about a_*, hence contractible. Otherwise P=R and T=M^{-1}(D\{0}); its homotopy type is

- empty if D={0};
- contractible if 0∉D, or if 0∈D but 0 is not in its relative interior;
- S^{d−1} if 0∈relint D and d=dim aff D≥1.

In the last branch necessarily d≤2 (proved below). Thus the only nonempty cases where T is not path-connected are the S^0 branch, i.e. P=R, 0∈relint D, d=1: T has exactly two contractible components. The only nonempty path-connected cases where T fails simple connectedness are the S^1 branch, i.e. P=R, 0∈relint D, d=2. All other nonempty cases are contractible. This answers both Questions 6.8 and 6.11 with homotopy-type refinements.

**Theorem 3 (transient convexity).** T is convex (including empty) if and only if every a∈R is supported on Z. Equivalently there is no nonempty subset I of indices with v_i≠0 for all i∈I, dim span{v_i:i∈I}≤2, and 0∈conv{v_i:i∈I}. It suffices to check I of size at most 3. This answers Question 6.13 fully, without symmetry.

## 2. Recurrent topology

When Z contains i, M(e_i)=0 and V(e_i)={0}, so all segments [a,e_i] with a∈R remain in R by (1): mean zero is linear and support span stays within V(a). Thus contraction proves case (i).

Assume Z empty. Every nonempty P_V for V∈W is a convex polytope and these sets cover R: each a∈R has V(a) contained in a maximal possible V, and conversely every member of P_V has zero drift and rank at most 2. W is finite since possible spans are determined by subsets of the finite step set. For any nonempty subcollection U_1,…,U_k, intersection of P_{U_i} equals P_{∩U_i} because support restrictions intersect. Distinct maximal spaces cannot contain one another, hence for k≥2 their intersection has dimension at most 1. If intersection dimension zero then P_{∩U_i}=∅ because no v_i=0. If intersection is a line L, then P_L is nonempty exactly when L balanced: all coordinates are nonnegative, and nonzero collinear vectors admit a weighted zero sum iff both opposite directions occur. Therefore a collection of at least two maximal spaces gives a nonempty polytope intersection iff they contain a common balanced line; every such line is unique for the collection.

Apply the classical nerve theorem for a finite convex-polytope cover: the union is homotopy equivalent to the abstract simplicial complex N whose nonempty faces are those subcollections with nonempty intersection. All hypotheses hold; alternatively, these polytopes are faces of the common zero-mean polytope P (obtained by setting selected nonnegative coordinates to zero), so they and their intersections admit compatible triangulations, and the usual subcomplex version of the nerve theorem applies. This is a standard topological theorem, not a claimed new result. For a reference see A. Björner, *Topological methods*, Handbook of Combinatorics (1995), pp. 1819–1872, nerve theorem.

The nerve N has precisely one maximal simplex σ_L on all U∈W containing L for each shared balanced line L∈B, together with isolated W vertices that have no shared balanced lines. Indeed every face with ≥2 vertices lies in some such σ_L, and no two distinct σ_L can share ≥2 vertices because two distinct maximal spaces would then both contain two distinct lines, hence the same plane, contradiction. In particular different σ_L share at most vertices; no σ_L can be contained in another.

Each closed simplex σ_L deformation retracts to the tree consisting of line segments from its barycenter to its vertices, fixing every vertex. Here is an explicit construction, avoiding any collapse assumption. Give the simplex barycentric coordinates λ_1,…,λ_k (k≥2), barycenter c with all λ=1/k. Let λ_(1)≥λ_(2) be largest and second-largest coordinates; let t=λ_(1)−λ_(2)∈[0,1]. If there is a unique largest coordinate i, define r(λ)=(1−t)c+t e_i; if there is a tie define r(λ)=c. This map is continuous because t→0 at ties. On each spoke from c to e_i, coordinate differences give precisely the spoke parameter, so r is identity on that tree. The straight homotopy (1−u)λ+u r(λ) stays in the simplex, fixing the tree pointwise. Since different maximal simplices meet only at fixed vertices, these deformations paste to a strong deformation retraction of |N| onto exactly Γ realized with σ_L barycenter as line vertex and each U as maximal-space vertex. Isolated vertices are fixed. Thus R≃Γ; all topological conclusions follow from elementary graph topology (collapse a spanning tree of each component to obtain a wedge of e−v+1 circles).

For symmetric S with Z empty, every realized nonzero line is balanced. If span dimension≤2, (1) reduces to the convex P, nonempty and contractible. If span dimension≥3, choose three linearly independent projected vectors with respective lines L_1,L_2,L_3. The three pairwise planes U_{12},U_{23},U_{31} occur as maximal V(a), because a positive symmetric choice on each pair of directions is recurrent with exactly that plane, and dimension cannot exceed 2. They are distinct. Each of L_1,L_2,L_3 is balanced and shared by two of those distinct planes, hence belongs to B. Γ contains the six-cycle

    L_1 - U_{12} - L_2 - U_{23} - L_3 - U_{31} - L_1.

A graph with such a cycle has nontrivial fundamental group in its component. R is path-connected by source Theorem 6.3, but not simply connected. Any added graph vertices/edges cannot fill a cycle with a 2-cell, because the homotopy type is a graph. This proves the symmetric claim.

## 3. Transient topology

Suppose a_*∈P has dim V(a_*)≥3. Then a_*∈T by (1). For arbitrary b∈T, let a_t=(1−t)b+t a_* (0≤t≤1). If M(b)≠0, then M(a_t)=(1−t)M(b)≠0 for t<1, so a_t transient, and t=1 is the known a_*. If M(b)=0, then for every t>0, support(a_t) contains support(a_*), so dim V(a_t)≥3 and a_t transient; t=0 is b. Hence every segment to a_* lies in T, giving star-shapedness. This extends source Theorem 6.9, which states only path-connectedness under exactly this existence assumption.

Otherwise P=R by (1). Then T consists precisely of nonzero-mean laws, so T=M^{-1}(D\{0}). We construct a continuous section q:D→A of M. Triangulate the convex polytope D using finitely many simplices (one can use a barycentric subdivision of its face lattice). For each vertex y of the triangulation choose any q_y∈A with M(q_y)=y, which exists by definition of D=M(A). On each simplex extend q affinely using its barycentric coordinates. These local definitions agree on shared faces, so give a continuous global section with M(q(y))=y by linearity. This works also for a zero-dimensional D. For a∈T the homotopy

    H(a,t)=(1−t)a+t q(M(a))

stays in A and has unchanged nonzero M(a), so lies in T. It fixes every section point and retracts T strongly onto q(D\{0}), homeomorphic to D\{0} via M (the section is a continuous inverse). Thus T≃D\{0}.

If 0∉D, D itself is nonempty convex and contractible. If 0∈D but is not in relint D, there is a supporting linear functional ℓ on the affine span of D (which then contains 0) with ℓ(y)≥0 for y∈D and ℓ(c)>0 for some c∈D. This follows from a proper supporting hyperplane at a relative boundary point of a convex polytope. Every segment from y∈D\{0} to c remains in D\{0}: for positive segment parameter ℓ>0, and at parameter zero y≠0. This gives contraction even when 0 is non-extreme on a proper face. If D={0}, its puncture and T are empty.

Finally if 0∈relint D, d=dim aff D≥1, the punctured polytope deformation retracts radially onto a sphere of small fixed radius ρ>0 in its linear affine span, contained in D. For y≠0 define r(y)=ρ y/||y||. The segment from y to r(y) stays along a positive ray and within D, fixes the sphere, is continuous, and avoids zero. Hence T≃S^{d−1}.

To show d≤2 in this last branch under current assumption P=R, first prove there exists a strictly positive vector a∈A with M(a)=0. Let u=(1/m)Σ_i v_i. If u=0 use uniform weights. Otherwise since 0 is a relative interior point, choose ε>0 small enough that −εu∈D. Write −εu=M(b) for b∈A. Then a=(ε/(1+ε))(1/m,…,1/m)+(1/(1+ε))b is strictly positive and M(a)=0. Its positive support spans all v_i, with dimension d because the affine hull of D contains zero. Since P=R, equation (1) forces d≤2. Thus only S^0 or S^1 spheres occur, and the path/simple connectedness conclusions follow. The empty case where D={0} has no transient points; source remarks sometimes call it trivially path-connected, and its intended vacuous convention may be retained separately.

## 4. Convexity of transient set

If every recurrent point has support only in Z, then R is exactly the simplex face on those indices, or empty if Z empty. Indeed every distribution on zero projected vectors is recurrent by (1). Its complement in A is convex: T={a∈A:Σ_{i∉Z} a_i>0}, an open affine halfspace condition relative to A. This includes all-zero projection case T empty.

Conversely suppose some a∈R gives positive mass τ=Σ_{i∉Z} a_i>0 to nonzero projected vectors. Renormalize just those coordinates: b_i=a_i/τ for i∉Z and 0 otherwise. Then M(b)=0, V(b)⊂V(a) and dim≤2, so b∈R. But each coordinate vertex e_i with v_i≠0 is transient by nonzero drift. The point b is their convex combination, so T cannot be convex. This proves the first equivalence.

If such b exists, its support I contains only nonzero projections, lies in a plane/line and 0 lies in their convex hull. Conversely if such an I exists, pick probability weights on I with zero mean; their positive support has dimension≤2, hence is recurrent and not supported in Z. Carathéodory's theorem within the subspace of dimension≤2 reduces a convex hull witness to ≤3 vectors. In particular T convex iff no opposite line pair or nonzero triple of planar vectors whose triangle contains the origin (including the collinear/boundary reductions). This is exact for asymmetric S, not just the symmetric nonconvexity source Proposition 6.12.

## 5. Algorithms and examples

All classifications are effective, polynomial-time in the finite rational input v_i, using standard rational Gaussian elimination and linear programming. Enumerate all subspaces spanned by one or two independent vectors from the list (at most m+m(m−1)/2 distinct candidates), plus {0}. For each candidate U with chosen list basis indices J, test feasibility of a∈P_U with a_j>0 for all j∈J. Equivalently maximize t subject to a∈P_U and a_j≥t for all j∈J; t>0 iff such a distribution exists. If some recurrent distribution has rank U then it need not use the chosen basis vectors, so one must test *every independent index tuple* generating U, not discard U after an infeasible tuple. Alternatively, find the union of all indices that can be positive in P_U by maximizing each coordinate and checking strict positivity, then average the witnesses; U occurs exactly when these vectors span U. Either implementation uses polynomially many rational LPs. Keep maximal feasible spaces under inclusion; balanced lines found by pairwise collinear opposite-direction tests. The graph is explicit, polynomial size, and component/tree tests standard.

For the transient test, if P empty no a_* exists. If nonempty, find all i with max_{a∈P} a_i>0, average witnesses to realize all such indices simultaneously, and compute rank of their vectors; this rank is maximum dim V(a) on P. Thus existence of a_* rank≥3 is exact. Affine dimension of D and whether 0 lies in relint D are computable by LP; equivalently if P contains strictly positive a then 0∈relint D, proof above in one direction, and in the other a supporting functional at a proper relative boundary face contradicts positive weights on every v_i. Convexity uses checking every nonzero pair/triple for zero in convex hull, or the recurrent-support test directly. No numeric tolerance or enumeration of continuous laws required.

Example: standard symmetric nearest-neighbor steps ±e_i on Z^n, n≥2, with no zero increments. For n=2 R is convex (its zero-drift feasible set is a line segment). For n≥3 maximal planes are exactly coordinate two-planes; every coordinate line balanced shared. Γ is the subdivision of complete graph K_n (one vertex per pair-plane). R is homotopy equivalent to a wedge of (n−1)(n−2)/2 circles, while T is contractible by existence of zero-drift laws on three coordinate directions. For n=1, R is one point, T has two contractible components; n=2 has T≃S^1. This explicitly addresses the source's example in §6. For general symmetric support, all lines balanced and every pair of distinct lines spans a recurrent plane; if span dimension≥3 and no torsion step, the six-cycle above suffices. If a holding step is added, R becomes contractible despite the same drift-direction span, demonstrating the importance of the torsion/zero projection condition.

## 6. Attribution and remaining scope

Primary source R. Li, E. Mossel, B. Weiss, arXiv:2403.04108v4, https://arxiv.org/pdf/2403.04108v4, §6: Proposition 6.1 p18; explicit asymmetric path-connectedness question after Example 6.4 p20; Questions 6.7 p20, 6.8 and 6.11 p21, 6.13 p22. Theorem 6.9 and symmetric Theorems 6.3/6.5/Corollary 6.10 credited. No claim to answer Question 6.15's four generalizations (nonabelian, nonhomogeneous, infinite step set, non-finitely-generated group) or source §1–5 open issues. The key tools are classical convex nerve theorem, deformation retractions and Carathéodory, and the source's recurrence characterization; no originality claim for those ingredients. Conventional exact title, author, Q numbers and homotopy searches 26 December 2026 returned source and generic random walk references but no equivalent classification; exact repository ID/title/author gates zero. This is limited screening, not a guarantee of priority, and no human peer review or external acceptance is claimed.
