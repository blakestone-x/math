# A sharp improvement to the Black–Criado average-shadow bound by spherical flux

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [energy-audit.md](energy-audit.md), [prior-audit.md](prior-audit.md). Frozen pre-status SHA-256 c04519d907f84603f58a6f5a9b198e93f76e5f05579db47b59974e89aab94030. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Private mathematical candidate, 26 December 2026. Independent audit and priority gate required; no publication or outside contact.

## Source and scope
Alexander E. Black and Francisco Criado, *Random Shadows of Fixed Polytopes*, arXiv:2406.06936v1, https://arxiv.org/pdf/2406.06936, Discrete Comput. Geom. 76 (2026), 2719–2737, DOI 10.1007/s00454-026-00880-4 (published Oct31 2026). Theorem 1.5 gives O(n²/δ) expected shadow size for simple full-dimensional n-polytopes with normal-ray separation δ. P12 explicitly identifies a lower bound Θ(n^{3/2}/δ) from a permutohedron prism, and asks to close the √n gap. Direct final journal search result still states O(n²/δ) and explicitly reports the same gap. Full direct preprint inspected; primary journal excerpt independently verified. Cor1.6 uses δ≥1/(nΔ²) for integral constraints with all subdeterminants bounded by Δ.

Here is an O(n^{3/2}/δ) general upper bound, matching their lower example in dimension order. It proves the old n²/δ bound not sharp in growing n and closes the specific √n gap to their permutohedral example. It does not assert a matching lower for every pair (n,δ) or settle deterministic combinatorial diameter (a different question).

**Theorem.** Let P⊂R^n be compact, full-dimensional and simple, n≥2. At each vertex the normal cone is simplicial, with independent unit extreme rays u_1,…,u_n. Let δ(P)>0 be the minimum, over all vertices and ray indices i, of the Euclidean distance from u_i to span{u_j:j≠i}. If W is a uniformly Haar-random 2-plane and s(P,W) the number of vertices of its orthogonal projection, then
[
 E s(P,W)\le \frac{n(n-1)}{\delta(P)}
 \frac{|S^{n-1}|}{|S^{n-2}|}
 =\frac{n(n-1)\sqrt\pi\Gamma((n-1)/2)}
 {\delta(P)\Gamma(n/2)}
 = (\sqrt{2\pi}+o(1))\frac{n^{3/2}}{\delta(P)}.
]
Here |S^j| denotes j-dimensional area of the standard unit sphere. The o(1) depends only on n. More precisely, the exact finite-dimensional bound replaces n by the largest norm of a sum of unit rays in a normal cone, which can be considerably smaller than n.

## 1. Exact shadow Crofton identity
Write C_v=N_P(v)∩S^{n-1} for the closed spherical normal cell. The finitely many C_v cover S^{n−1} with disjoint interiors; each is a full-dimensional spherical simplex. Every codimension-one face of the normal fan separates two full-dimensional cones (equivalently corresponds to an edge of P). The intersections of their boundaries of codimension≥2 have spherical dimension ≤n−3.

Almost every W meets no such codimension≥2 cone except at the origin. For any fixed linear span of such a cone, dimension≤n−2, a generic 2-plane intersects it trivially, and the finite union remains a Haar-null exception. For each codimension-one cone F, W intersects span F in one line, and the pair of antipodal unit points on this line is uniformly distributed as an unordered antipodal pair on S^{n−1}∩span F, by invariance under rotations of that hyperplane. The expected number of those points lying in F is thus exactly 2 |F∩S^{n−1}|/|S^{n−2}| (including boundary-null issues). This counts actual intersections without needing independence or assuming the two points are independent.

For generic W, rotating a unit objective in W around its circle crosses precisely one fan facet at each transition between two maximizing vertices. Projected image of an original exposed vertex appears as one vertex of the polygon; almost surely distinct original vertices have distinct projections by the finite pair argument. The set of directions maximizing any projected vertex is one connected nonempty angular interval because it is a vertex normal cone of the full-dimensional planar projected polygon. For generic W the open intervals of directions are in interiors of original normal cones; endpoints correspond exactly to crossed facets. Hence the number of crossings equals s(P,W). Summing individual expectations and counting each fan facet twice in cell boundaries proves
[
 E s(P,W)=\frac{\sum_v |\partial C_v|}{|S^{n−2}|}. \tag{1}
]
Here boundary is in sphere, with (n−2)-area; for n=2 it is counting measure. This elementary Crofton identity is classical integral geometry, not claimed new. It can also be read directly as incidence probabilities of projected original edges.

## 2. Exact spherical flux bound
Fix a cell C from a simplicial full-dimensional normal cone, let ν_i be the inward Euclidean unit normal to the hyperplane spanned by all rays u_j except u_i. Its inward orientation means ν_i·u_i>0. By the definition of δ, ν_i·u_i≥δ, while ν_i·u_j=0 for j≠i. Put w=Σ_i u_i; then ν_i·w≥δ, ||w||≤n. On the sphere the smooth tangent vector field
[
 X(x)=w-(w\cdot x)x
]
is the spherical gradient of the linear function w·x. Direct orthonormal tangent derivative trace gives div_S X=−(n−1)w·x. On the relative interior of facet F_i∩S the outward spherical conormal is −ν_i (ν_i·x=0 there), and X·(−ν_i)=−w·ν_i≤−δ. Piecewise smooth spherical simplex has Lipschitz boundary, so the spherical divergence theorem applies (corners codimension≥2 are area-null; n=2 ordinary endpoint integral). Therefore
[
 \delta |\partial C|
 \le \sum_i (w\cdot\nu_i)|F_i\cap S^{n−1}|
 = (n-1) \int_C w\cdot x\,dS
 \le(n-1)||w||\,|C|.
 \tag{2}
]
No assumption that all rays have positive mutual inner products or are close to their sum; the signed integral is nonnegative by divergence identity itself, and w·x≤||w|| is enough. Summing (2), using ∑|C_v|=|S^{n−1}|, then (1) proves theorem. Sphere area ratio is √π Γ((n−1)/2)/Γ(n/2)~√(2π/n), by standard Stirling.

Optional refined elementary bound: for i≠j, u_j lies in the hyperplane perpendicular to ν_i, so |u_i·u_j|≤sqrt(1−δ²). Thus ||w||≤sqrt(n+n(n−1)sqrt(1−δ²)). This improves the general estimate for large δ (not asserted sharp there). An even more intrinsic bound is obtained by choosing any vector w_C with ν_i·w_C≥1 for all facets, giving E s≤(n−1)(Σ_C||w_C|| |C|)/|S^{n−2}|. This extends to nonsimplicial complete normal fans with specified such vectors, but the δ defined in source is only for simple cones, so no general nonsimple δ claim.

## 3. Prior lower example reconstructed
Take the usual permutohedron Π_n=conv(permutations of (1,…,n)), of dimension n−1 in sum-fixed hyperplane. Add a nontrivial segment in direction of all ones to obtain full-dimensional simple prism P_n. The known zonotope representation has one segment generator parallel to e_i−e_j for each i<j, plus the prism segment. Under almost every 2-plane all projected generator directions are nonzero and pairwise nonparallel (algebraic exceptional condition, not identically true for independent generators), so the projected zonotope has exactly twice as many edges as generators: n(n−1)+2. This is the source's credited lower example.

The normal cone in the sum-zero subspace at a permutation is the order chamber x_1≥x_2≥…≥x_n. Its extreme rays are v_k=1_{[k]}−(k/n)1, k=1,…,n−1, since adjacent differences x_k−x_{k+1} give unique nonnegative coordinates in these rays. Norm ||v_k||=sqrt(k(n−k)/n). The inward facet normals are (e_k−e_{k+1})/sqrt2, orthogonal to every other v_j and dot v_k=1/sqrt2. The prism adds an orthogonal last ray ±1/sqrt n at either endpoint, whose ray distance is one; remaining distances unchanged. Consequently
[
 \delta(P_n)=\min\{1,\min_{1\le k<n}\sqrt{n/(2k(n-k))}\}
 =\sqrt{n/(2\lfloor n²/4\rfloor)}\quad(n\ge2).
]
Thus δ∼sqrt(2/n), actual shadow size∼n², and n^{3/2}/δ∼n²/sqrt2. The exponent 3/2 on n in a general bound of form C n^a/δ is optimal. The independent 1/δ dependence is necessary already at n=2 (regular m-gon, shadow m, δ=sin(2π/m) for m≥4), but these two examples do not imply joint matching for all n and δ. No unqualified full two-parameter optimality claim.

For integral constraints with determinant bound Δ, apply the source's cited standard δ≥1/(nΔ²) to simple polytopes, obtaining O(n^{5/2}Δ²). This in particular improves the simple totally unimodular bound in those variables. A nonsimple extension requires a separate perturbation argument, not claimed here.

## 4. Prior and repository gate
Direct primary 2024 preprint and indexed 2026 final journal theorem and lower-gap statement checked. Conventional exact-title and spherical normal-fan/Crofton shadow query yielded Black–Criado, standard shadow analysis and unrelated results, no matching improved exponent. Classical Crofton and divergence theorem credited. This is a direct new way to apply those tools to the source's ray separation parameter, not invention of either tool. Public repo exact 2406.06936 and exact title returned zero, live latest main 7f70efcbfa2e905e6eed864e8ec5ead34ae29756 on both gates. Specialty archive access had earlier returned forbidden; no bypass, no exhaustive novelty guarantee. Source narrow improvement and sharp n-exponent only. No claim of full linear-program complexity, selecting a deterministic efficient shadow, or accepted publication.