# Cross-size obstruction from two missing rooted endpoint types along a target path

Dec22. Extends Tree worker's positive-target descendant inclusion theorem to many arbitrary (possibly nonpositive) targets and gives full star outgoing classification. Uses generic rooted type independence and a two-parameter clone/rank-one perturbation to prevent cancellation of leading selected-edge terms. Primary signed order BCNS arXiv:2305.16542v2 §8. Novelty provisional.

## Theorem

Let H,J be finite connected trees of positive edge counts E,m, fix any rooted orientation of H, and let I be its set of proper descendant rooted types (input types at all nonroot vertices). For a path P of positive length a in J, define its endpoint types F,G as the connected components rooted at the corresponding endpoint vertices obtained by deleting the path edges. Equivalently at an endpoint delete its incident path edge and take the entire rooted side away from the path. Suppose J has a path whose BOTH endpoint types F,G are absent from I (they may be equal to one another).

Then there exists a family of finite PSD operator step kernels A_R with t(H,A_R) fixed positive but |t(J,A_R)|→∞ as R→∞. Consequently H cannot dominate J in unrestricted signed order if nonisomorphic (even source fails directly; odd source already strict-minimal), nor in PSD-only signed order when E is even. The PSD-only conclusion also holds for any E if J is nonnegative on all PSD operator hosts. We do not assert exclusion of odd E PSD-only sources against arbitrary sign-changing J, because target sign may matter.

In particular for an even-edge source star S_E, the exact outgoing comparison class under either unrestricted signed or PSD-only hosts consists precisely of stars S_m with m≤E. Odd-edge source stars are strict-minimal in unrestricted signed order by the earlier parity theorem.

## 1. Selective missing-type perturbation

Take the finite set of all distinct rooted source input types in I and all directed edge-side rooted types of J (both sides of each edge, rooted at the adjacent endpoint). Choose a fixed finite uniform probability space and strictly entrywise positive SPD operator D giving linearly independent rooted functions h_K for these distinct types, by the audited generic independence lemma. The trivial leaf rooted type is in source I (every nonempty rooted tree has a nonroot leaf). All these rooted functions are positive pointwise because D entrywise positive.

Choose g0 in this finite L2 space satisfying <g0,h_K>=0 for all K∈I, and <g0,h_K>=1 for every target directed edge-side type K absent from I. This is an independent finite linear system, so solvable. The same type appearing at several edges receives just one identical prescription. Nonzero g0 because at least one absent type.

Clone each old atom into two equally weighted subatoms. Lift D to act as the original D on block-constant functions and as zero on the orthogonal complement; this is PSD, and its corresponding kernel remains strictly positive on every pair of clone atoms (original kernel value repeated on clones). It preserves every original rooted function, now block-constant. Let h be the function +1 and −1 on the respective clones of each old atom, so zero conditional mean and conditional second moment1. For parameter t real set g_t=g0+t h, using block-constant lift of g0. Its inner products with all rooted functions are unchanged. Define
A_R=D_lift+R g_t⊗g_t, R≥0.
This is PSD for every R. For fixed t, source messages remain exactly original reference functions because g_t orthogonal every source input type in I. Prove inductively at leaves (input e) and parent products, exactly as in earlier rank-one connector perturbations. Hence t(H,A_R)=t(H,D)>0 for all R,t.

## 2. Expansion and prevention of target cancellations

For fixed t, expand target density over subsets S⊆E(J) of selected rank-one edges:
t(J,A_R)=Σ_S R^(|S|) I_S(t),
where I_S(t) integrates D_lift on unselected edges and g_t(x)g_t(y) on selected edges. At each vertex v with selected degree d_S(v), rank-one factors combine into g_t(x_v)^(d_S(v)). Since D_lift constant on old atom labels, integrating within clone signs first gives conditional moments of g_t. If d=0 factor1; if d=1 factor g0 (independent of t); if d≥2 it is a polynomial in t of degree at most d, with d=2 exactly g0²+t². Thus
deg_t I_S ≤ sum over vertices d_S(v)≥2 of d_S(v)
=2|S|−L(S),
where L(S) is number of vertices of selected-edge forest with degree exactly1. (Zero polynomial harmless.) For nonempty S, L(S)≥2, with equality iff selected forest consists of one path: each nonempty tree component has at least two leaves, equality iff it is a path.

Consider coefficient C_a(t)=Σ_|S|=a I_S(t) of R^a, for a length of path from theorem. Its degree ≤2a−2, and only selected subsets forming a single path can contribute to coefficient of t^(2a−2). For such path, deleting its a edges separates J into a+1 components, exactly one per path vertex (unique paths in a tree). For each internal path vertex, selected degree2, so leading coefficient from conditional moment is1; integration over its D component then equals that component's strictly positive total rooted density integral. For endpoint vertices, selected degree1 and conditional moment g0; their component factors are precisely <g0,h_K> for the two endpoint rooted types. By construction these are either0 (type protected) or1 (absent), hence nonnegative. Thus each path subset gives nonnegative top t-coefficient, and the specific path whose both endpoints absent gives strictly positive coefficient. When a=1 there are no internal vertices and top coefficient degree0 is simply product of endpoint overlaps, same reasoning. Every nonpath forest S with a edges has strictly smaller t-degree. Hence C_a(t) is not identically zero; indeed positive at sufficiently large fixed t.

Fix such t. Then t(J,A_R) is a nonconstant real polynomial in R with at least one nonzero coefficient at positive degree a, so its absolute magnitude tends to infinity as R→∞. The source density fixed positive. For even source E the target cross-power t(J,A_R)^E tends to positive infinity, contradicting universal comparison; if J PSD-positive this conclusion holds for any positive E. Every finite R corresponds to bounded symmetric step kernel on strictly positive atom weights. Homogeneous positive scaling makes |U|≤1 if desired without affecting failure. This proves theorem.

## 3. Complete characterization for even-star sources

If H=S_E (E-edge star), root it at center. The source input set I consists only of trivial leaf type. A nonstar J has diameter≥3, so there is a path of at least one edge between two internal vertices (for example any edge on a longest path except its first/last edges). Choose an edge whose endpoints both internal; deleting it gives two endpoint-side rooted components both containing at least two vertices because each endpoint has another neighbor. Thus both endpoint types absent from I, and by theorem no nonstar J dominated even with PSD-only hosts when E even.

For star target S_m, write f=Ae. Source t(S_E)=E_prob f^E=E_prob |f|^E≥0. By L^p monotonicity when m≤E, (E|f|^E)^(1/E)≥(E|f|^m)^(1/m)≥|E f^m|^(1/m), giving signed comparison. If m>E, the one-block indicator host yields strict opposite normalized inequality (general size obstruction). This proves exact outgoing comparison class for all even stars and both host domains. The two-missing-endpoints theorem also recovers the positive-target missing-type obstruction whenever an absent descendant type has two mirror copies under the target's center involution: endpoints in those copies can be connected by a path away from their respective rooted sides. No classification of odd-star PSD-only outgoing comparisons asserted.

The theorem is a necessary structural obstruction for general H,J, not all cross-size comparisons decided by it. Independent internal audit passed; the tensor-square strengthening below removes the original parity restriction.


## 4. Removing the odd-source PSD sign guard (Tree worker refinement)

The stated divergence-family obstruction in fact disproves domination for ANY source parity and ANY target in the PSD-only relation. Apply tensor square to every host in the constructed family: on product probability space define V_R((x,x'),(y,y'))=U_R(x,y)U_R(x',y'). Integral operator tensor product of PSD finite matrices is PSD; kernel bounded and symmetric. For every graph F, vertex integrations factor by coordinates, so t(F,V_R)=t(F,U_R)^2. Thus t(H,V_R) fixed positive and t(J,V_R)=|t(J,U_R)|²→+∞. All target cross-powers now diverge positively independent of E parity. This removes sign guard in theorem and extends its exclusion to odd-source PSD comparison, and yields exact outgoing class of even stars as before. No claim that odd stars dominate every smaller star under PSD, since source density itself can change sign. Independent audit PASS by Tree worker, tensor-square refinement also directly checked.
