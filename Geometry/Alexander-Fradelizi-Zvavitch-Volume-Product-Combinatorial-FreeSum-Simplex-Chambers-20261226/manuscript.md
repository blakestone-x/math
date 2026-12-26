# Maximal volume product in every combinatorial free-sum-of-simplices chamber

## Source, prior, and exact scope

M. Alexander, M. Fradelizi and A. Zvavitch, *Polytopes of maximal volume product*, Discrete & Computational Geometry (2019), arXiv:1708.07914, https://arxiv.org/pdf/1708.07914. The 2017 arXiv version gives the general prediction in the remark after Theorem 5.3 (p.13); the published formulation numbers it Conjecture 5.4. It concerns the global maximum of the Santaló volume product among d-polytopes with at most d+k vertices, 1≤k≤d. The predicted maximizer is a free sum of k simplices with balanced dimensions. For k=2, AFZ Theorem 5.3 already proves the global result, using Theorem 5.1 for two bodies on complementary subspaces intersecting in a point, and balances dimensions by log concavity. The regular centered product evaluation and this balancing principle are not new here.

The theorem below handles every geometric realization of the *combinatorial type* of a free sum of any number of simplices, with no assumption that the simplices' affine spans meet, that any common center exists, or that their subspaces are orthogonal. Other combinatorial types are not covered. In particular, this is not a full resolution of AFZ Conjecture 5.4 for k≥3. Classical shadow-system theorem and equality are credited to Meyer–Reisner, *Shadow systems and volumes of polar convex bodies*, Mathematika 53 (2006), 129–148, arXiv:math/0606305, https://arxiv.org/pdf/math/0606305, Theorem 1 and Proposition 7 (PDF p.9). Their result directly supplies the analytic inequality; the new candidate component is the combinatorial chamber-preserving shadow deformation and its classification. A conventional exact author/title/conjecture search, including free-sum and combinatorial cross-polytope phrases, found no directly overlapping theorem; live default-branch searches of the existing research repository for source ID1708.07914 and author triple were empty immediately before freezing on 2026-12-26. Independent priority review remains needed; no first-proof claim is made.

## Main result

Let d≥1, k≥1, m_1,...,m_k≥1 integers, sum m_i=d. Suppose P is a full-dimensional convex d-polytope whose vertices are partitioned as V_i={v_{i0},...,v_{im_i}}. Assume its facets are precisely the sets obtained by omitting one vertex from each V_i. Equivalently, P has the combinatorial type of the free sum of k simplices of dimensions m_i. Define the affine invariant volume product

Π(P)=|P| min_{z∈int P}|(P-z)^∘|.

Then

Π(P) ≤ (1/d!) ∏_{i=1}^k (m_i+1)^(m_i+1)/m_i!,

with equality precisely when P is an affine image of the free sum of centered regular simplices on pairwise orthogonal complementary linear subspaces. In the displayed combinatorial partition, equality means that the centroids of V_i are all the same point.

Moreover each local maximizer of Π in this labeled combinatorial chamber is already a global maximizer, and every other realization admits a single straight-line parallel-motion vertex perturbation within the same chamber increasing Π strictly, arbitrarily near the initial point.

Among the union of these combinatorial types with d+k vertices the maximum is attained exactly for balanced dimensions, |m_i-m_j|≤1, and affine copies of the corresponding centered free sum.

## Proof

### 1. A signed boundary determinant gives the complete volume formula

Order the blocks and the vertices within each block by their indices. For a facet F indexed by omitted tuple j=(j_1,...,j_k), list its d vertices in block order, omitting each j_i. Give its ordered oriented simplex coefficient ε_F=(-1)^(Σj_i). These choices are coherent up to a common sign: in the formal simplicial boundary, a ridge omits two vertices from one block and one from each other block, hence occurs twice with opposite induced coefficients. Indeed inside a block the alternating omit-one list is the boundary of its ordered simplex; concatenation of block lists is the join of their simplex boundaries, and the boundary formula for oriented joins gives cancellation. The same cancellation can be checked by noting that deleting the second missing vertex shifts its index by one when the first has already been omitted. This is also the usual orientation of the simplicial sphere given by the join of boundaries. The actual boundary orientation of P must agree with this system up to one common sign: every ridge meets two facets, and the facet adjacency graph is connected (here explicitly one may change one omitted index at a time).

For a list of d vectors write [v_1,...,v_d] for their determinant in a fixed ambient orientation. The standard signed coning formula for a closed oriented polytope boundary gives

d!|P| = | Σ_F ε_F [v∈F in its order] |.                                      (1)

To see that the formula is valid even if zero is outside P, apply the divergence theorem to x↦x/d (or expansion of determinants after translating an interior point to zero). For each oriented facet, the flux equals its signed cone volume measured from zero. No positive individual cone assumption is necessary.

By alternating multilinearity, the sum in (1) factors as the top-dimensional exterior product of the k terms

Σ_{j=0}^{m_i}(-1)^j v_{i0}∧...∧hat(v_{ij})∧...∧v_{im_i}
 = (v_{i1}-v_{i0})∧...∧(v_{im_i}-v_{i0}).

On expanding the right-hand side, terms with two copies of v_{i0} vanish; the remaining terms have exactly the coefficients on the left. As the block sizes sum to d,

d!|P| = |det( v_{ij}-v_{i0} : 1≤i≤k, 1≤j≤m_i )|.                             (2)

In particular these d difference vectors form a basis. Their block spans are complementary, and by a nonsingular linear change of coordinates we can send them to the within-block difference basis of arbitrary centered regular simplices in pairwise orthogonal subspaces E_i, dim E_i=m_i. No translation to a common center was assumed. We can and shall write the transformed vertices uniquely as

v_{ij}=u_{ij}+b_i,

where the u_{ij} are the vertices of a fixed regular simplex Δ_i⊂E_i with centroid zero and b_i is the centroid of V_i in the full ambient space. All subsequent changes will preserve u_{ij} and change only the b_i. Whenever the resulting polytope has the same labeled combinatorial chamber, (2) gives exactly the same positive volume.

### 2. A chamber-preserving shadow reflection

Choose one block h and a unit normal e in E_h that is proportional to the difference of two distinct regular simplex vertices in that block. Reflection R_e in e^⊥ swaps those two vertices, fixes every other u_{hj}, and fixes all u_{ij} for i≠h. This is the elementary reflection symmetry of a centered regular simplex: its Gram matrix has equal off-diagonal entries and all vertex norms equal, so all remaining vertices are orthogonal to the difference, while the two chosen vertices have the same orthogonal projection and opposite e components.

For t∈[-1,1] define

b_i(t)=b_i-〈b_i,e〉e+t〈b_i,e〉e,
v_{ij}(t)=u_{ij}+b_i(t),  P_t=conv{v_{ij}(t)}.

All motion is parallel to e. P_1=P, and P_{-1}=R_e P because R_e permutes the u vertices only within the chosen block. Both endpoints have the given labeled facet collection (all possible omitted tuples). Their within-block difference matrices are identical, hence so are their nonzero oriented determinant sums in (1). This observation resolves the potential orientation issue due to reflection plus relabeling.

For each prescribed facet F and each outside vertex w, consider the oriented affine determinant

D_{F,w}(t) = det(v_2(t)-v_1(t),...,v_d(t)-v_1(t),w(t)-v_1(t)),

where v_1,...,v_d is the fixed ordered facet list. For d=1 this is simply det(w-v_1). Every column has affine motion in one direction e, so determinant expansion contains at most one moving column and D_{F,w}(t) is affine in t. It is strictly nonzero at the endpoints because the endpoint facet is simplicial and supporting, with every other vertex strictly outside its affine hull. Moreover its sign at the two endpoints is identical. For detail, the sign of D multiplied by the coherent facet coefficient ε_F is determined by the global boundary orientation sign, up to a fixed dimension-order factor: the final column points into the polytope, whereas the boundary orientation uses outward normal. By (1) this global sign is the sign of the oriented determinant sum in (1), and (2) shows that sum, before taking absolute values, is identical at both endpoints. Thus each strict affine determinant inequality persists for every t in [-1,1].

It follows that each prescribed facet remains a genuine simplex facet of P_t, strictly separating its own list from every omitted vertex. Full dimension is guaranteed independently by the fixed difference basis in (2). Every label occurs in some prescribed facet, hence each remains an actual extreme vertex; the determinant tests also ensure distinctness (for vertices in different blocks one can choose a prescribed facet containing one and not the other). There are no other facets: every ridge of a listed facet is shared with another listed facet (the same omission tuple except one index changed within the block of the additional missing vertex). A ridge of a convex full-dimensional polytope lies in exactly two facets, so the listed collection is closed under facet adjacency. The facet adjacency graph of a convex polytope is connected, and the list is nonempty. This latter standard fact can be seen by drawing a general-position path on its connected boundary crossing only ridges, or using the connected graph of its polar after interior translation. For d=1 the two singleton facets are all facets directly. Hence the chamber is unchanged, and (2) gives |P_t| constant on the entire segment.

### 3. Improvement and strictness

The family P_t is a nondegenerate classical shadow system: it is the convex hull of a finite set of points moving affinely with parallel velocities. Meyer–Reisner Theorem 1 states that t↦|(P_t-s(P_t))^∘|^{-1} is convex, where s denotes the Santaló point. Since |P_t| is constant, f(t)=Π(P_t)^{-1} is convex as well. Reflection gives f(-t)=f(t) for all t, and hence f is nondecreasing on [0,1]. In particular Π(P_0)≥Π(P_1).

There is a precise strictness criterion. If f(t)=f(1) at some t∈[0,1), convexity and evenness force f to be constant on [-1,1]. For example monotonicity gives constant on [t,1], and the slope of any interval to the left is then ≤0, so monotonicity forces all earlier slopes zero. Now both |P_s| and reciprocal polar volume are affine in s. Meyer–Reisner Proposition 7 supplies a continuous family of affine bijections A_s mapping P_0 to P_s and A_0=identity (in coordinates along e their formula is an affine perturbation proportional to s). Crucially these maps match *every vertex label*. Indeed s↦A_s v_{ij}(0) is continuous and always one of the distinct continuously moving vertices of P_s. Its chosen index is locally constant by their finite positive pairwise separation at every s. Connectedness of [-1,1] then implies that index is the initial ij throughout.

Writing A_s(x)=L_s x+a_s, we therefore obtain L_s(u_{ij}-u_{i0})=u_{ij}-u_{i0} for every basis difference. Thus L_s=identity. All displacements are the same translation, so at s=1 we get that the numbers 〈b_i,e〉 are all equal. Conversely, if those numbers are all equal, the path is by common translations and f is constant. In all other cases Π(P_t)>Π(P_1) for every 0≤t<1, including t arbitrarily close to one. This derives strictness directly rather than needing a compactness argument about equality in the limit.

### 4. All centroids can be brought to their common origin

Select finitely many reflection normals e_1,...,e_M of the above kind spanning R^d: within each E_i take the m_i differences u_{ij}-u_{i0}, normalized, and use all blocks. The midpoint step t=0 replaces every b_i simultaneously by the orthogonal projection Q_e b_i onto e^⊥. Perform a fixed cycle of the M steps and repeat it indefinitely. Each is an admissible chamber-preserving shadow deformation and cannot decrease Π.

The product T=Q_{e_M}...Q_{e_1} has operator norm strictly smaller than 1. If the maximum norm on the compact unit sphere were 1, every intermediate orthogonal projection would preserve the norm of a maximizing vector, so it would fix that vector. That vector would lie in every e_j^⊥, impossible because the e_j span. Hence after j full cycles each centroid is T^j b_i→0. The transformed polytopes converge in Hausdorff distance to P_* = conv(Δ_1∪...∪Δ_k), which is full-dimensional and has the intended chamber (it is the free sum). Volume product is continuous on full-dimensional convex bodies under Hausdorff convergence. One may use AFZ Proposition 2.3 with K=P_*; it gives continuity of the polar minimum from continuity of the fixed-interior polar and Euclidean volume. The fixed-interior polar continuity follows from uniform convergence of positive support functions around that interior point and the polar volume radial integral. We conclude Π(P)≤Π(P_*).

If the b_i are not all equal, some reflection normal in the spanning list has different inner products with two of them. Apply just that step initially: strict improvement above and global upper bound for the improved realization imply Π(P)<Π(P_*). Also the strict improvement arbitrarily close to t=1 rules out local maximality. If the b_i are all equal, translating that common centroid to zero yields exactly P_*. This proves equality and local rigidity. The centroid criterion is affine invariant. In particular any affine image of the model has equal block centroids for the specified partition: the nonfaces minimal under inclusion are exactly the full blocks V_i, so a combinatorial isomorphism must map blocks to blocks.

### 5. Product evaluation and balanced dimensions

P_* has Santaló point zero. Each simplex symmetry group fixes the other subspaces and has no nonzero fixed vector on its own E_i; affine equivariance and uniqueness of the Santaló point force its common fixed point to be zero. The polar is the Cartesian product of the Δ_i^∘ within the orthogonal product of the E_i; hence its d-volume is the product of their intrinsic m_i-volumes. Formula (2) for P_* is the product of the block determinants divided by d!, and each block determinant magnitude is m_i!|Δ_i|. It follows

Π(P_*) = (1/d!) ∏ m_i! Π(Δ_i) = (1/d!) ∏ (m_i+1)^(m_i+1)/m_i!,

using the classical simplex product (m+1)^(m+1)/(m!)², also recorded in AFZ Theorem 5.3 proof.

Finally let g(m)=(m+1)^(m+1)/m!. Its adjacent ratio

g(m+1)/g(m)=(1+1/(m+1))^(m+2)

strictly decreases with m: differentiate (x+1)log(1+1/x) for x>0 to get log(1+1/x)-1/x<0. If m_i≥m_j+2, transferring one dimension from i to j strictly increases g(m_i)g(m_j). Repetition of these exchanges gives precisely balanced dimensions and strictness unless already balanced. This evaluates the maximal candidate within the union of the specified chamber types exactly, as claimed.

## Consequences and limitations

For k=d the chamber is that of the cross-polytope, and the result states Π(P)≤4^d/d!, equality exactly an affine cross-polytope; the bound is a maximum in that chamber, not a global Mahler minimum theorem, nor a statement about all 2d-vertex polytopes. Every geometric realization in this entire labeled chamber, not only antipodally symmetric ones, is handled. For k=2 the result agrees with AFZ's existing all-(d+2)-vertex theorem. For k≥3, polytopes of different combinatorial types (even if simplicial) are not compared. Whether all global maximizers with d+k vertices belong to one of these chambers remains the major missing ingredient in the unrestricted conjecture. No accepted publication, independent human review, or settled priority is claimed.