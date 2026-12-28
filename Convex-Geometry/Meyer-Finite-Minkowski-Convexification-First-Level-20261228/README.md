# First-level exposed faces suffice for finite Minkowski convexification: arbitrary compact sets and convexifiers

28 December 2026. Two independent internal mathematical/source audits passed. External priority and peer review remain unconfirmed.

## 1. Exact source and claim

Mark Meyer, *Finite convexification by Minkowski summation*, arXiv:2610.26744v1, 19 October 2026, current unversioned abstract https://arxiv.org/abs/2610.26744 confirms only v1; direct HTML https://arxiv.org/html/2610.26744v1 lines 38–82. His Theorem 1.2 gives an if-and-only-if test involving all iterated exposed sets of depths 1 through n−1, centered by the relative centroids of the corresponding convexifier faces. The sentence immediately after Theorem 1.2 (line77) explicitly asks whether checking only the first level is sufficient. Theorem 1.3 proves the affirmative only when both the convexifier and the convex hull of the compact set are polytopes. We prove the affirmative without either polytope assumption, in all ambient dimensions and including lower-dimensional convexifiers of positive dimension. More generally the difference-body gauges have **no loss at any depth**. The method is a standard proximal selection idea applied simultaneously to exposed faces of two bodies, not an invention of subgradient graph-convergence.

Write A for a nonempty compact subset of R^n, C=conv A, and K for a nonempty compact convex set with dim K≥1. For a compact set S and nonzero vector u, S_u={x∈S:u·x=h_S(u)}. A flag U=(u_1,...,u_j) denotes successive exposed sets S_U=(S_{u_1,...,u_{j−1}})_{u_j}. Directions need not be orthogonal for the local lemma below, but the source uses pairwise orthogonal unit vectors. For compact convex F let g(F) denote its centroid in its affine hull, including g({z})=z. Write F*=F−g(F), D(F)=F−F. For a compact B and a compact convex G containing zero, define ρ^G(B)=inf{r>0:conv B⊆B+rG}, with infimum of empty set +∞. These definitions include singleton G={0}, for which the radius is zero if B convex and infinite otherwise.

Define the first-level quantity
 R= sup_{||u||=1} ρ^{D(K_u)}(A_u).
Theorem. The following conditions are equivalent:
 (a) There exists λ>0 such that A+λK is convex.
 (b) R<∞.
 (c) sup_{||u||=1} ρ^{K_u^*}(A_u)<∞.
 (d) There is a uniform s<∞ such that for each u some p_u∈K_u gives C_u⊆A_u+s(K_u−p_u); the choices need not even be measurable, or in relative interiors.

In fact for every nonempty finite flag U,
  ρ^{D(K_U)}(A_U)≤R,
  ρ^{K_U^*}(A_U)≤(dim K_U+1)R.                         (1)
Thus in Meyer's source Theorem 1.2, checking j=1 is sufficient. The first criterion (b) is independent of the centroid or a chosen center, and also works when some of the K_U are points. We give an explicit but not asserted optimal bound for the actual global convexification threshold c^K(A) below:
 R≤c^K(A)≤max{ρ^{K^*}(A),(dim K+1)n! R}.                 (2)
Here ρ^{K^*}(A)<∞ when R<∞, even for lower-dimensional K. The exact optimal numerical constant relating the threshold to these gauges is not claimed.

Priority gate: live GitHub blakestone-x/math exact source code search 2610.26744 returned zero. Direct current WRS fulltext index 13,837 PDF versions/100,595 pages returned zero pages for 2610.26744 and for the combined terms Meyer Minkowski convexification; the generic word convexification yielded unrelated works (finite ignored as common). Project Diderot live 330 papers search exact 2610.26744 and convexification both zero. Luminary live title index 807 works showed no relevant Minkowski/convexification/exposed-face title (only substring match unrelated Durrmeyer); archive all-fields exact source and convexification both zero. Current conventional exact source, author, title, iterated exposed faces and source question queries found the primary paper and metadata summaries, not a subsequent resolution. Meyer's own Theorems 1.1–1.3 and Lemmas 3.1–3.4, and standard convex analysis proximal/subgradient convergence and centroid asymmetry, are mandatory prior credit. Negative search is provisional, not proof of historical priority.

## 2. Simultaneous exposed-face convergence and point selection

For a compact convex set E, any nonzero u and any vector v, the following elementary principle controls the first and second scale of support maximization.

If t_k>0 tends to zero and v_k→v, put w_k=u+t_k v_k. For all sufficiently large k, w_k≠0. Every limit point of points z_k∈E_{w_k} belongs to (E_u)_v. Indeed, comparing support maximizers z_k to any z∈E_u gives
 u·(z_k−z)+t_k v_k·(z_k−z)≥0.
First take the limit to get u·z_*=h_E(u). Since u·(z_k−z)≤0, necessarily v_k·(z_k−z)≥0; taking the limit gives v·z_*≥v·z for every z∈E_u. This proves the claimed one-sided upper containment of the faces. By compactness it is also the uniform one-sided Hausdorff convergence dist_max(E_{w_k},(E_u)_v)→0, where dist_max(F,G)=sup_{x∈F}dist(x,G): otherwise extract a sequence bounded away with a limit point.

We next show that, as the perturbation direction itself may vary by a vanishing amount, **any chosen point in the iterated face can be recovered**. Let x∈(E_u)_v. For t>0 select the unique maximizer x_t∈E of
   y↦u·y+t[v·y−||y−x||²/2].                             (3)
Existence follows compactness and uniqueness strict concavity on E (a singleton is harmless). Comparing to x gives u·x_t−h_E(u)=O(t) (bounded second term), so any subsequential limit lies in E_u. Also the first difference is nonpositive, thus
   v·x_t−||x_t−x||²/2≥v·x.
On E_u the maximum of v·y equals v·x; every limit point must therefore equal x. We have x_t→x. First-order optimality on a convex set gives
   [u+t(v+x−x_t)]·(y−x_t)≤0 for every y∈E.
Thus x_t∈E_{w_t} with w_t=u+t(v+x−x_t), and x−x_t→0. This is a direct proximal proof of the needed subgradient-graph approximation; it does not require differentiability of any support function or smoothness of E.

Combining the two statements, for our C and K, given x∈C_{u,v}, select ordinary support directions w_t of C so that x_t∈C_{w_t}→x; simultaneously all points in C_{w_t} and K_{w_t} converge in one-sided distance to C_{u,v} and K_{u,v}, respectively. The latter property applies to K despite choosing perturbation by optimizing over C. This simultaneity is the key: it is not legitimate merely to assert that fixed linear perturbations u+t v recover every point in C_{u,v}; they need not. The vanishing correction x−x_t supplies that missing inner recovery.

## 3. All finite flags in one approximation, no cumulative factor

Claim. For every finite sequence U of nonzero vectors and every x∈C_U there are nonzero directions w_k and points x_k∈C_{w_k} such that
   x_k→x,
   dist_max(C_{w_k},C_U)→0,
   dist_max(K_{w_k},K_U)→0.                               (4)
The same assertion holds for any pair of compact convex sets, even points. Proof by induction on length. For length1 take w_k=u_1, x_k=x. For length j≥2 apply the induction hypothesis to the two compact convex sets E=C_{u_1} and F=K_{u_1}, with suffix flag (u_2,...,u_j). Thus there are directions v_k and points y_k∈(C_{u_1})_{v_k}→x; the two exposed faces in this assertion approach C_U,K_U one-sidedly. For each k, apply the preceding proximal selection with u=u_1, v=v_k, x=y_k to original C and simultaneously K. Choose t_k>0 sufficiently small that resulting ordinary direction w_k is nonzero, x_k is within 1/k of y_k, and the ordinary exposed faces of C and K have one-sided distances ≤1/k to (C_{u_1})_{v_k} and (K_{u_1})_{v_k}, respectively. This uses the verified fixed-k convergence as t↓0; no uniformity across k is assumed. Triangle inequality completes induction (4). Normalize w_k to unit vectors when invoking the first-level hypothesis; positive scaling leaves all exposed sets unchanged. Nested directions need not be generically exposed or attained as single directions exactly: the recovery is pointwise with simultaneous upper face bounds.

For compact A, C_U=conv A_U and A_U=A∩C_U for every flag. At one level this follows from Carathéodory and equality in the supporting functional: any convex representation of a support point uses only maximizers. Apply this repeatedly to establish the flags. Hence limits of a_k∈A_{w_k} in (4) belong to A_U, by closedness of A and upper containment of C_{w_k}.

Now take R<∞ and any fixed r>R. For every ordinary w, C_w⊆A_w+r(K_w−K_w): the radius definition and 0∈D allow enlargement from any radius <r. Let U be any finite flag and x∈C_U. Select (4); write
  x_k=a_k+r(z_k−p_k)
with a_k∈A_{w_k}, z_k,p_k∈K_{w_k}. By compactness pass to a subsequence such that a_k→a, z_k→z,p_k→p. Then (4) gives a∈A_U and z,p∈K_U. So
   x=a+r(z−p)∈ A_U+r(K_U−K_U).
Let r↓R in the radius definition. This proves the first part of (1), with no loss for flag depth. For R=0 the same limit and compactness give C_U⊆A_U, so every flag set is convex. No assumption that the original center selection converges to the new centroid; we deliberately keep the difference-body gauge until the end.

## 4. Centering conversion and the answer to Meyer

For every k-dimensional compact convex F, −F*⊆kF* if k≥1, hence F−F⊆(k+1)F*. This is the standard centroid asymmetry inequality (also Meyer's cited BKFR 2026 Lemma 1.11.4, used in his Lemma3.2). A short independent proof: for a linear projection with range [−a,b] after centering, put L=a+b>0 and T=projection+ a for a uniformly distributed point in F. The homothetic copy of F of ratio s about a minimizing site lies in {T≤sL} and has relative volume fraction s^k, giving P(T≤sL)≥s^k. Thus E T≤L∫_0^1(1−s^k)ds=kL/(k+1). Since E T=a, a≤kb. The reversed direction gives b≤ka. Comparing support functions for every direction proves −F*⊆kF*. Constant projection and k=0 cases are immediate. Therefore (1)'s second bound follows. The purely geometric conversion factor k+1 can be sharp for a simplex, but we do not claim the global bound (2) optimal.

If c^K(A)<∞, any λ>c^K(A) works by convexity of K and definition. Then A_u+λK_u=(A+λK)_u is convex and equals C_u+λK_u. For every p∈K_u, C_u+λp lies in that sum, so C_u⊆A_u+λ(K_u−p). This proves (a)⇒(d), also centered condition and R≤c. Conversely any (d) makes R finite since K_u−p⊆D(K_u). In particular (c)⇒(b) by choose uniform λ above the centered-radius bound. If (b), the all-flag centered bound in (1) checks the conditions of Meyer's Theorem1.2 for every orthogonal flag of length 1 through n−1; thus his established theorem gives (a). This fully answers the source open question. A direct quantitative completion of that implication, using only his Lemma3.3 (reproduced in next section), yields (2).

## 5. Explicit global bound (2) and lower-dimensional details

First R0=ρ^{K^*}(A) finite when R finite. Let L=span(K−K), dim L≥1. For each boundary x∈∂C choose an ordinary supporting direction (if C has empty ordinary interior, any x∈C admits one: choose normal to affine hull). The first-level difference-body covering gives x−a∈L for some a∈A. For x interior choose nonzero l∈L and move along x+Rl until boundary of C; thus again x−a∈L. All differences x−a bounded by diam C, and K* contains a relative ball of positive radius r0 in L, so R0≤diam(C)/r0. This proves finiteness irrespective of relative positions of A and K. No convexification by a singleton is asserted: positive dim K is necessary, e.g. A the boundary of a smooth convex body and K point would otherwise satisfy the first-level condition without A convex.

We recall and credit Meyer's geometric lemma (Lemma3.3): if B compact, G convex compact dim d≥1, and Λ=sup_u c^{G_u}(B_u), then provided Λ and ρ^{G*}(B) finite,
 c^G(B)≤ max{ρ^{G*}(B),(d+1)Λ}.                          (5)
For completeness, translate G so g(G)=0 and put V=conv B. For any D strictly larger than both quantities, let μ=D/(d+1) and p=g(G_u). Both G_u and (G_u−p)/(d+1) lie in G by centroid asymmetry. The convex combinations of these two sets show B+DG contains B_u+r_t G_u−t μ p for every t∈[0,1], where r_t=D(1−t)+μt≥μ>Λ. Thus B_u+r_tG_u=V_u+r_tG_u, and 0∈G_u−p gives containment of V_u+(1−t)DG_u. As u,t vary this covers V+DG outside V: for y there choose minimal s∈[0,D] with y∈V+sG. For y∉V, s>0. Strict separating normals at s_k↑s, s_k<s, have a limit u with y∈(V+sG)_u=V_u+sG_u. This set already covered by choosing t=1−s/D. V itself covered by D>ρ^{G*}(B). Hence B+DG=V+DG. Let D decrease; this proves (5) using exactly Meyer's radial sweep and not claiming it new.

For a flag U of length j with pairwise orthogonal unit vectors, A_U,K_U lie in (possibly different translates of) the common subspace orthogonal to all u_i, of ambient dimension m=n−j. Translation does not change their radii or c, so view them in R^m. Directions for child flags are the unit vectors in that space, all covered by (1). Inductively for j≥1 prove
 c^{K_U}(A_U)≤(m+1)!R.
If K_U is a singleton, (1) implies A_U convex, so c=0. At m=1 with K_U a positive-length segment G and A_U compact on a line, c^G(A_U)=ρ^{G*}(A_U): both equal largest bounded complementary interval length inside conv A_U divided by length G (if A_U convex both zero; compact endpoints contained). Proof: adding interval of length λ|G| bridges every gap exactly when each such gap is at most that length, and centered expansion covers the hull at exactly that same threshold. By (1) this is ≤2R. For m≥2 and K_U positive dimensional, apply (5) in R^m. The centered radius is ≤(m+1)R by (1) and child convexification threshold ≤m! R by induction; dim K_U+1≤m+1. The displayed factorial bound follows. At top level apply (5) to A,K with first-face Λ≤n! R and R0 finite, giving (2). The n≥2 source includes n=2 where recursion begins directly at lines; n=1 elementary interval alone. This bound is intentionally coarse but explicit; no sharpness claim for it, and its deduction from Meyer's lemma is prior-derived apart from the new all-flags bound.

## 6. Limits and conceptual contribution

Existing polytope proof uses finite face combinatorics. The essential new step is recovering an arbitrary point in a nested face through ordinary faces while simultaneously forcing all accompanying directions' faces for another body into the desired nested face. Vanishing proximal correction repairs the failure of simply using fixed lexicographic linear directions, which may select only a strict subset. Difference bodies carry the bound across all finite flags at exactly the original radius; centering is performed just once. The resulting criterion is valid for arbitrary compact A and arbitrary positive-dimensional compact convex K, including nonsmooth, nonpolyhedral, lower-dimensional and degenerate exposed faces. No claim about computability of testing infinitely many directions from arbitrary oracle input, no optimal coefficient in (2), no first priority guaranteed. No external peer review. See the [linear dimension refinement](Linear-Dimension-Bound.md) for a stronger quantitative bound.