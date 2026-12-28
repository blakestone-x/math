# Dilworth multiplicity and a universal observation set for arbitrary diagonal potentials on cographs

Prior-derived structural companion; not a first solution of Manna–Mandal–Tura Open Problem 14.4. Two independent internal mathematical audits passed.

## 1. Priority and source scope

Manna–Mandal–Tura, The Spectral Theory of Cographs: A Survey, Organized by Graph Matrix, arXiv:2611.06981v1, §14 OP14.4 https://arxiv.org/html/2611.06981v1#S14 asks intervals, multiplicities and cospectrality for ordinary signless Laplacians Q on cographs and their C-graph subclass. All three directions already have direct recent prior by Zixuan He and are NOT claimed here:

* WRS-P007109-v1 (10 December 2026), https://worldresearchstate.com/research/papers/WRS-P007109/v/1/ §6 gives dense positive nonlocal Q eigenvalues already for complete split C(a,b) and for four-block C(a,b,1,d) without universal vertices.
* WRS-P011418-v1 (20 December 2026), https://worldresearchstate.com/research/papers/WRS-P011418/v/1/ exactly proves m_Q(λ)≤w for nonintegral λ and stronger sharp integer-nonlocal maxima (connected w=1 gives 1, w≥2 gives w+max(1,floor((w−1)/2)); unrestricted w≥1 gives w+max(1,floor(w/2))). Also exact cotree nullity and C-graph spine elimination. It excludes the entire value if any local twin mode has that value.
* WRS-P013050-v1 (27 December 2026), https://worldresearchstate.com/research/papers/WRS-P013050/v/1/ gives signless spectral common-extension criteria, inverse common suffix finite bounds and exponentially large typical generalized cospectral families, beyond Wang–Huang ordinary/generalized Q-cospectrality arXiv:2507.16730.
* Earlier exact related results: E. Ghorbani, arXiv:1803.00246v2 https://arxiv.org/html/1803.00246, Lemma4 and Theorem5 give threshold homogeneous module and adjacency multiplicity bound away from 0,−1. Our proof explicitly extends Ghorbani's alternating zero propagation. Lou–Lin, Distance eigenvalues of a cograph and their multiplicities, LAA article S002437952030389X, https://www.sciencedirect.com/science/article/pii/S002437952030389X, gives distance bound away from −2,−1; Li–Wang–Brunetti, Seidel matrices, Dilworth number and an eigenvalue-free interval for cographs, DOI10.1016/j.laa.2024.05.022, gives Seidel bound away from ±1. All these are prior specializations, not new claims.

What is potentially distinct: a common vertex sensor set simultaneously determining all eigenspaces of every real two-off-diagonal-value symmetric matrix on a fixed cograph, with arbitrary heterogeneous real diagonal, away from the finite diagonal resonance set. The simple coordinate deletion argument handles exceptional levels quantitatively too. This is an exact generalization, not a priority claim for named graph matrices. Direct live WRS catalogue 13,749 works: source ID2611.06981 six hits including the three above; Dilworth diagonal two hits (P011418 ordinary Q and unrelated fixed rows permutation), Dilworth multiplicity one P011418. Diderot 330 works cograph zero. Conventional direct arbitrary diagonal/Dilworth and diagonal perturbation cograph searches found standard A/Seidel/D theorems and ordinary Q prior, no matching general theorem. Repo exact 2611.06981 query returned no results. Priority remains provisional.

## 2. Exact theorem

Let G=(V,E) be a nonempty finite cograph, w its vicinal width (= maximum antichain of the preorder u≼v iff N(u)⊆N[v]). Let A its adjacency matrix and J the all-ones matrix. There exists S⊆V, |S|≤w, depending ONLY on G, with the following property. For every real a,b and arbitrary real vector c=(c_v) (no equality requirement among twins), let

             M = aA + bJ + diag(c_v).

For every real λ such that λ≠c_v and λ≠c_v−a for all v∈V, the coordinate map

             ker(M−λI) → R^S, x↦(x_v:v∈S)

is injective. In particular m_M(λ)≤w, where geometric equals algebraic multiplicity by symmetry. Thus the same sensors work simultaneously for all nonexceptional potentials, both off-diagonal constants, and all admissible eigenlevels. This includes a=0 (rank-one plus diagonal).

More generally for arbitrary λ and R_λ={v: λ=c_v or λ=c_v−a}, arbitrary c and a,b as above,

             m_M(λ) ≤ |R_λ| + w(G−R_λ) ≤ |R_λ|+w(G),

where the empty graph has width0. This bound also follows from an injective sensor map on R_λ together with a universal sensor set for the induced residual graph (the additional set can depend on R_λ). No claim that this bound is sharp at resonant values, where the exact ordinary-Q prior is stronger.

Proof follows.

### 2.1 Threshold modules and width descent

We recall Ghorbani's threshold module lemma; a short equivalent width-descent form is included. A vertex set H is a module if each external vertex is adjacent either to all of H or to none of H. Every cograph of width w≥2 has a nonempty threshold module H such that w(G−H)≤w−1.

For completeness use induction on order. Vicinal width is invariant under complement because complement reverses the preorder: N_G(u)⊆N_G[v] iff N_{\bar G}(v)⊆N_{\bar G}[u]. Modules also survive complementation and threshold graphs are complement-closed. By the cograph union/join recursion, reducing to a disconnected graph is legitimate; since w≥2 it has at least one nontrivial component. Distinct nontrivial connected components are incomparable vertex-by-vertex (each vertex has a neighbor in its component but a vertex of another component cannot contain it in its closed neighborhood); isolates are comparable below every vertex. Thus width is the sum of widths of nontrivial components if any, and otherwise1. Choose any nontrivial component C. If w(C)=1 then C is threshold (Ghorbani Remark2: vicinal chain iff threshold), is a module, and deleting it decreases total width by at least1, with the only-edgeless residual of width1 still ≤w−1. If w(C)≥2, use induction on strictly smaller order C and delete a threshold module H leaving w(C−H)≤w(C)−1. A module of a component is also a module of the whole graph. The residual width bound follows by adding the unchanged widths of all other nontrivial components; if residual C−H is only isolates, those do not increase the width when any other nontrivial component survives, and if all residual vertices are isolates width≤1≤w−1. If no vertices remain use width0. In the connected initial case take complements back. This proves the descent.

A graph of width1 is threshold, including edgeless and singleton. For G empty set S empty. For w≥2 choose one H from the lemma, pick a threshold sensor v_H as in next subsection, then recursively choose sensors in G−H. For w=1 choose the threshold sensor of the whole graph. The number of selected sensors is at most w by strict width descent. Choices depend only on graph.

### 2.2 Threshold module zero propagation, arbitrary diagonal

Fix a nonempty threshold module H. For an eigenvector x of M at a nonexceptional λ, the eigen-equation at each v∈H is

        (λ−c_v)x_v = a Σ_{u∈H, u~v} x_u + α,
        α = a Σ_{u∉H, u adjacent to H} x_u + b Σ_{u∈V} x_u.

The rightmost forcing α is the same at every site of H; this is the role of the off-diagonal rank-one term. No diagonal equality among twin vertices is required.

If H is edgeless choose any v_H. Vanishing there forces α=0; then λ−c_v≠0 implies x vanishes throughout H.

Otherwise a threshold graph has one (nontrivial) connected threshold component F, and possibly isolates. Write F in the standard split representation as alternating nonempty independent groups U_1,...,U_t and clique groups V_1,...,V_t, with all U groups mutually nonadjacent, all V groups mutually complete, and a vertex of U_i adjacent exactly to V_1∪...∪V_i within F. This follows directly from its isolated/dominating creation word, placing the initial vertex in the independent side and grouping consecutive runs; Ghorbani Remark2 records the same representation. Even a complete connected F can use one singleton U_1, remaining clique V_1. Choose any v_H∈U_t.

Suppose x_vH=0. Since all vertices of U_t have the same internal neighbor set (all clique groups), their equations force the same right hand side to vanish, and λ−c_u≠0 forces all x on U_t to vanish. For any v∈V_t, its neighbors in F are all V except itself and U_t. Therefore its equation becomes

        (λ−c_v+a)x_v = a Σ_{u∈V_1∪...∪V_t} x_u + α =0

by the equation at v_H. Since λ−c_v+a≠0, all x on V_t vanish. Then at U_{t−1}, the sum over V_1∪...∪V_{t−1} is the same as the full clique sum (higher groups already zero), so all x vanish there as well. At V_{t−1} all its U neighbors (U_j with j≥t−1) now vanish, and the same equation gives zero on that clique group. Alternating down through all groups proves x|F=0. The equation at v_H now gives α=0. Every isolate in H then has (λ−c_v)x_v=0, so all x|H=0. This completes the local propagation, without dividing by a or comparing unequal diagonal entries.

### 2.3 Global injection and exceptional vertices

If x vanishes on S, the sensor of the first threshold module forces x=0 on that module. Restricting to the residual graph therefore yields an eigenvector of its principal submatrix, still exactly aA(residual)+bJ(residual)+diag(c_residual), with the same λ. (Crucially one does not reset any original degree diagonal when applying this argument to Q.) The no-exception condition survives on residual vertices. Iterate the chosen sensors to get the zero vector. Thus coordinate restriction injective and multiplicity≤|S|≤w. The same argument works for w=1 directly, and any c,a,b.

At an arbitrary λ, impose x|R_λ=0. The resulting linear subspace of the original kernel has codimension at most |R_λ|. Its restriction is injective into the residual principal matrix kernel; on residual vertices the nonexceptional theorem applies, so dimension≤w(G−R_λ). Induced subgraphs do not increase vicinal width, because comparability in G implies comparability after vertex deletion. This proves the exceptional bound.

## 3. Consequences and sharp scope

By choosing (a,b,c), this single theorem includes:
* A: (1,0,0), excluding λ=0,−1, Ghorbani prior.
* Seidel S=J−I−2A: (−2,1,−1), excluding λ=−1,+1, Li–Wang–Brunetti prior.
* Distance D=2J−2I−A for connected cographs (diameter≤2): (−1,2,−2), excluding λ=−2,−1, Lou–Lin prior.
* Ordinary Q=diag(deg)+A: (1,0,deg), in particular all noninteger λ, He exact prior.
* Distance signless Q_D=(2n−4)I+2J−Q for connected cographs: (−1,2,2n−4−deg), every noninteger λ.
* Arbitrary discrete Schrödinger operators with real site potentials c_v and off-diagonal hopping a on edges plus constant background all-pairs coupling b; every nonresonant λ obeys the common sensor bound. In particular integer a and all integer c_v imply every nonintegral λ obeys it, for any real b. No locality or physical implementation assertion.

The width bound is sharp in the full variable-potential class at every width: take w disjoint edges, a=1,b=0 and assign diagonal values 0,1 on the two endpoints of every edge. Each 2×2 block has eigenvalues (1±√5)/2, noninteger, each occurs w times. Vicinal width is w because nontrivial disjoint edge components are pairwise incomparable and each edge has width1. This also proves no universal sensor set smaller than w is possible on these graphs.

For connected examples the same sharp value is available at w=1; for arbitrary w≥2 one can join a single universal vertex to w disjoint copies of that two-vertex potential block, holding their diagonal values at 0,1 and assigning the new vertex any integer c. The original block eigenvector y has nonzero coordinate sum (if zero then its eigenvalue would have to be simultaneously −1 and 0 relative to its two differing diagonals). Vectors with coordinate y scaled by coefficients on each copy whose sum is zero and zero on the universal vertex form a (w−1)-dimensional eigenspace of the connected graph for the same noninteger eigenvalue. Width is w, with added universal vertex comparable above all. Thus near-sharp to within one in connected variable diagonal class; the [connected real-potential addendum](Connected-Sharpness.md) gives an alternative exact connected construction; no connected integer-potential or ordinary Q claim. This example is not claimed to be a signless Laplacian.

The general theorem is an elementary structural extension of Ghorbani's method with heterogeneous potentials and a rank-one interaction, not a replacement for prior graph-specific sharper local resonance classification. No first OP14.4 claim, no novelty claim for prior A/Seidel/D/Q consequences, and no claim of exhaustive priority or external validation.