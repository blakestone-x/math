# Universal projection convex order for finite vertex support: exact total-splittability classification

Internally audited theorem; two independent cold mathematical audits passed. This is a connection between two existing areas, not a new classification of totally splittable polytopes (Herrmann–Joswig already proved that classification), and not a first result on finite planar boundary majorization (Bhandari 1988). The equivalence, sharp fixed-law quantifier, finite witness and irredundant hinge certificate are the proposed distinct contributions.

## 1. Statement and prior

For a finite nonempty set V of points which are precisely the vertices of their convex hull P, work in aff(P) ≅ R^d. Let ν be ANY fixed probability measure giving strictly positive mass to each vertex. For a probability measure μ on R^d with finite first moments, define μ≤proj ν if every scalar linear projection of μ lies below the corresponding projection of ν in scalar convex order. Define μ≤cx ν by comparison of expectations of all finite multivariate convex functions.

Theorem. The following are equivalent.
(a) For every μ, μ≤proj ν implies μ≤cx ν, for this fixed full-support ν.
(b) The implication holds for every probability law ν supported on V, including laws with zero vertex weights.
(c) Every coarsest nontrivial regular subdivision of P using its original vertices is a split (two maximal cells), i.e. P is totally splittable.
(d) P has the oriented matroid of a simplex, convex polygon, standard crosspolytope, prism over a simplex, or an iterated join of these.

For d≤1 the assertion includes point and segment, with no split tests needed once support and mean are known. In (d), apply the list in its affine dimension, with the zero-dimensional case separately trivial.

When the theorem holds, the following finitely many inequalities suffice: μ supported on P, common barycenter, and one positive hinge expectation inequality for each distinct split hyperplane of P. The sign orientation does not matter given the common mean. Each split hinge is individually indispensable, even for the fixed full-support ν in (a), if one uses a finite family of one-sided affine hinge inequalities to imply the entire multivariate convex order for arbitrary μ supported on P with common mean. More precisely, any sufficient finite test family must include an affine hinge whose zero plane equals each split hyperplane. On a simplex the list is empty, consistent with the ordinary barycentric Jensen argument.

If P is not totally splittable, the failure in (a) can be certified with μ of finite support on V and one relative-interior barycenter of each full-dimensional cell of a coarsest nonsplit subdivision. The support size is finite, independent of ν. The proof is constructive via finite rational LP when V is rational and the regular subdivision is given rationally: the candidate signed witness and hinge test matrix are rational, and when ν is rational the final witness can be chosen rational. No claim of a strongly polynomial enumeration algorithm; the number of cells/tests can be large.

Primary sources:
- Tokmachev arXiv:2607.08869v1 §4 Lemma 2, https://arxiv.org/html/2607.08869v1, mistakenly identifies univariate projected and full convex orders without support restrictions. The present theorem gives one exact finite support classification, not a full general repair of all source dimensions. A separate companion proves all planar boundary probabilities and repairs the original equal-centroid planar result.
- Bhandari, 1988 thesis, direct institution https://digitalcommons.isical.ac.in/doctoral-theses/401/, already proves the equal-weight finite planar boundary-support directional majorization implication in the abstract. Mandatory credit; the full thesis text was not accessible.
- Koshevoy–Mosler, Bernoulli 1998, https://wisotypo3.uni-koeln.de/sites/statistik/pdf_publikationen/1998_KoshevoyM98.pdf, Thm 5.2 and Cor 5.1, distinguish multivariate and lift-zonoid orders; Pinelis's triangle counterexample in Amer. Math. Monthly 133(3) (2026), 281–284, reprinted in arXiv:2610.07404v1 §2.1, https://arxiv.org/html/2610.07404v1. No generic counterexample novelty.
- Sven Herrmann and Michael Joswig, Totally Splittable Polytopes, DCG 44 (2010), 149–166, DOI10.1007/s00454-009-9217-8; https://arxiv.org/pdf/0901.0231v2, printed p1 intro and §3 Theorem 8 (arXiv numbering). They explicitly equate total splittability with every coarsest regular subdivision being a split, and classify the oriented matroid types precisely as (d). Their Splitting Polytopes, arXiv:0805.0774, is prior for split decompositions and secondary cones; we provide the required cone argument directly.
- Bhandari finite planar result and HJ classification are prior, so no new geometric type classification claim. Conventional indexed queries combining "convex order" and "totally splittable" or "lift zonoid" and polytope splits show the separate literatures, no exact connection found. Direct live WRS, Diderot and current literature searches found no matching cross-area theorem; priority is provisional.

## 2. Convex roofs, affine cell gradients and split decomposition

For vertex heights w:V→R define the roof

    G_w(x)=min { Σ_{v∈V} λ_v w(v) : Σλ_v v=x, Σλ_v=1, λ_v≥0 }, x∈P.

This is the lower envelope of the lifted convex hull (equivalently a convex piecewise-affine function on P). Every vertex v is an extreme point of P, so its only representation is itself and G_w(v)=w(v). Each maximal affine cell is the projection of a lower lifted face with its vertices among V; the cells form a regular subdivision. Conversely any regular subdivision of this kind has heights w inducing it. Every G_w extends to a finite convex function on R^d by taking the maximum of the finitely many affine functions that give its cell restrictions. This extension agrees on P: each affine restriction is a support plane of the roof.

If f:R^d→R is finite convex, then f≤G_{f|V} on P by Jensen, and equality at V. Thus dominating ν supported on V permits reduction to all such roofs rather than all possible f.

Fix a triangulation T refining the regular subdivision of w and using original vertices only. A regular triangulation of this kind exists by generic small perturbation of w: each d+1 affinely independent vertices defines an interpolating affine function. There are finitely many such subsets. If an affine function from a subset is not a lower support for w, some vertex violates its inequality strictly, and sufficiently small perturbation preserves that violation. For generic perturbed heights, no d+2 vertices are cohyperplanar in a nonvertical lifted hyperplane spanning a full-dimensional projected cell (excluding degeneracies forced by lower-dimensional affine dependence, which cannot yield a nonsimplicial full-dimensional cell without such a circuit). All full-dimensional cells are therefore simplices, and every lower simplex was contained in an original lower face. This verifies refinement. Ordinary regular subdivision theory is also enough here.

Any heights z give a unique continuous function L_z on P affine on each simplex of T, obtained by barycentric interpolation. Across an interior codimension-one simplex F shared by two d-simplices, its gradient difference, oriented from one side to the other, is a scalar multiple j_F(z) of the unit normal. The coefficient is linear in z by affine interpolation; it is nonnegative precisely when the two neighboring affine pieces fit convexly. Convexity of L_z iff all j_F(z)≥0 follows by restricting to generic segments, which meet only relative interiors of interior facets transversally, where the directional derivative is nondecreasing; pass to limits for arbitrary endpoints and nongeneric segments using continuity.

The cone C_T={z:j_F(z)≥0 for all F} is polyhedral. Its lineality space is exactly the restrictions of affine functions: if z and −z both satisfy it, all jumps are zero; the simplex adjacency graph is connected (generic path through convex P), and continuity makes L_z globally affine. Modulo affine functions C_T is a finite-dimensional pointed polyhedral cone, and hence generated by finitely many extreme rays. If z∈C_T then L_z is convex, agrees at V, and is exactly G_z: for any x use its simplex barycentric representation to give G_z≤L_z, while convexity gives L_z≤G_z. The induced regular subdivision coarsens T, and its maximal affine cells are exactly the connected unions across zero-jump facets.

A nonzero extreme ray z in the quotient induces a coarsest nontrivial regular subdivision among all regular subdivisions. Indeed, suppose S is its regular subdivision and S' a strictly coarser nontrivial regular subdivision, with height vector z'. Then S' coarsens T as well and z'∈C_T. For every F with j_F(z)=0, the adjacent simplices belonged to a common cell of S and therefore to a common cell of S', giving j_F(z')=0. Thus z' lies in the minimal face containing z, the intersection of zero facets of all inequalities active at z. In the pointed quotient that face is the ray itself, so z' is proportional by a positive scalar to z modulo affine terms. This implies the same nonzero jumps and same subdivision, contradiction. The fact that inequalities may be redundant does not affect the minimal-face formula.

If all coarsest regular subdivisions are splits, every such extreme generator roof has two affine pieces separated by a split hyperplane H. Up to an affine function it is exactly a positive multiple of (u·x−b)_+ for any normal/intercept orientation of H. Conversely this expression is a convex roof of its vertex values whenever the split uses no new vertices (affine interpolation cell by cell).

Since C_T is generated modulo its lineality by those rays, each z∈C_T and in particular the given w have

    G_w(x)=a·x+c+Σ_H α_H(u_H·x−b_H)_+,   x∈P,   α_H≥0,   (1)

where all H in the sum are genuine split hyperplanes of P. To justify equality of actual functions under the decomposition, all component roofs belong to C_T (the extreme rays were chosen within this cone) and L_z depends linearly on heights; thus the sum formula holds on every simplex. This is a direct proof of the split cone representation in the needed case, without assuming all hand-picked split weights are compatible.

## 3. Sufficiency and canonical hinge tests

Projection convex order automatically implies common affine expectation and μ supported on P, since directional support-function hinges vanish under ν; use countable dense normals. On compact P all finite convex tests integrable. If all split inequalities hold and μ supported on P with common mean, then (1) gives

    ∫ f dμ ≤ ∫ G_{f|V} dμ ≤ ∫ G_{f|V} dν = ∫ f dν.

This proves (c)⇒(b) and all advertised sufficient conditions even if ν has some zero masses. The direction (b)⇒(a) is immediate.

The finite split list can be enumerated from hyperplanes through d affinely independent vertices; a genuine full-dimensional split has a common (d−1)-dimensional face with original vertices, so such a set exists. Equivalently validate that both intersections with closed halfspaces are full dimensional and no edges of P are cut in their relative interiors. No algorithmic complexity claim follows beyond this finite enumeration. Among these splits one sign suffices because (ℓ)_+−(−ℓ)_+=ℓ and common mean and mass make the expected difference of ℓ vanish.

## 4. Finite reduction of projected order on finite supports

Let S be a finite subset of P containing V. For every affine ℓ(x)=u·x−b, the hinge values at the finite set S give a vector r(ℓ)=((ℓ(s))_+)_{s∈S}. All such vectors lie in the union of finitely many finitely generated cones. Indeed split coefficient space R^{d+1} into its closed sign cones, one for each pattern of all ℓ(s)≥0 or ≤0. Each sign cone is a polyhedral cone cut out by homogeneous linear inequalities. Every polyhedral cone is finitely generated (if it has a lineality space, include both signs of a basis). On a fixed cone r(ℓ) is linear since each coordinate is either ℓ(s) or zero. Thus its image is generated by the images of finitely many parameter-generators from that cone. Taking the union of all these finite generators yields a finite family of actual affine hinges h₁,...,h_M sufficient to test all affine hinges on S (including constant/trivial hinges if generated). Scaling arbitrary normals to unit length gives the usual stop-loss tests, with constants trivial. Conversely any all-direction convex order satisfies these finite tests.

For two probability laws supported on S and V, respectively, scalar convex order in all directions is precisely common mean plus the hinge inequalities above. This follows from the one-dimensional positive-hinge characterization of convex order. No discretization or approximation of directions is being made. For rational S the coefficient cones are rational and rational generators can be chosen.

The linear alternative now says: if comparison of the expectation of some function g is implied for ALL nonnegative measures p on S, q on V with matching total mass, matching barycenter, and h_i inequalities, then a function

    h=affine + Σ_{i=1}^M α_i h_i, α_i≥0,

satisfies the simultaneous pointwise inequalities

    h(s)≥g(s) for all s∈S,   h(v)≤g(v) for all v∈V.      (2)

Proof by ordinary finite Farkas cone polarity: vectors (p,q)≥0 obey linear inequalities h_i·p−h_i·q≤0 and linear equalities for total mass and moment differences. The desired implication is that (g|S,−g|V) is in the polar cone. Its expression as a nonnegative combination of the h_i difference rows, arbitrary affine rows and nonpositive coordinate vectors is precisely (2). All cones are finite polyhedral and closed, so there is no duality closure assumption. If implication fails, some p,q give strict reverse; matching total masses and nonnegativity imply the common mass is positive. Normalize both to probabilities. Rational data admit rational witnesses via rational polyhedral cone generators or density in a face preserving the strict defect.

This finite alternative requires no preassigned weights for q; we fix those later by common-mixture adjustment.

## 5. Necessity and finite strict counterexample

If P is not totally splittable, Herrmann–Joswig's equivalence produces a nontrivial coarsest regular subdivision S₀ which has more than two maximal cells. Choose heights w inducing it and roof g=G_w, extended globally as above. Let S be V together with the arithmetic average b_C of all vertices of each full-dimensional cell C of S₀. These averages lie in relint(C), and because C is full dimensional their interior is nonempty. In particular each averages every cell vertex with strictly positive coefficients. Cell vertices are among the original V; this is critical.

Assume every probability pair supported on S and V with projected convex order also has ∫g dμ≤∫g dν. By homogeneity this would also hold for nonnegative measures with matching masses. Apply the finite alternative to obtain convex h=affine+positive hinges satisfying (2). For each C,

    g(b_C) ≤ h(b_C) ≤ average_{v∈Vert(C)} h(v)
                        ≤ average_{v∈Vert(C)} g(v)=g(b_C).

All inequalities are equalities. Hence h(v)=g(v) for every vertex of C, and h is affine on C. To see the latter rigorously, take a supporting affine function a at b_C (the globally finite convex h has one). The values h(v)−a(v) are all nonnegative; their weighted sum is h(b_C)−a(b_C)=0; therefore they all vanish, and by convexity h≤a throughout C while the support gives h≥a. Since g is also affine on C and agrees at all its vertices, h=g there. Full-dimensional cells cover P, so h=g everywhere on P.

Now consider any hinge in h with strictly positive coefficient whose zero hyperplane H cuts the interior of P, i.e. has points of P strictly on both sides. There is at least one such hinge since otherwise h is affine on P and g is nonaffine. If H cut the interior of any full-dimensional affine cell C, then a short line segment inside C transverse to H would show a strictly positive derivative jump in this hinge; every other hinge restriction is convex, so their sum cannot cancel this jump. This contradicts h=g affine on C. Consequently all full cells are entirely in one or the other closed halfspace; none crosses H. For each side, P∩H^± is the union of its full cells (lower-dimensional boundary points obtained by closure). Each such half-polytope has vertices among V because it is the convex union of finitely many cells with vertices in V: it equals the convex hull of their vertices. Since H cuts through int(P), both sides are full dimensional and their intersection is a common full facet in H. Thus the two resulting cells form a genuine split of P and a nontrivial regular subdivision coarsening S₀. Its regularity can alternatively be seen from the single convex hinge function with exactly these two cells and vertex interpolation in each. This contradicts coarseness of S₀ because S₀ has more than two cells.

Thus the hypothesized universal comparison of g fails: by the finite alternative there exist finite μ₀ on S and ν₀ on V with μ₀≤proj ν₀ but ∫g dμ₀>∫g dν₀. This proves failure of (b).

To prove the stronger fixed full-support law failure, let ANY ν assigning strictly positive mass to every v∈V be prescribed. Choose δ∈(0,1) sufficiently small that δν₀(v)≤ν(v) for all v. Define σ=(ν−δν₀)/(1−δ), a probability on V, and μ=δμ₀+(1−δ)σ. Then ν=δν₀+(1−δ)σ, and for every test function the expectation difference between μ and ν is δ times the corresponding μ₀/ν₀ difference. All scalar projection orders persist while the strict convex-test violation persists. The support of μ is still S. This is failure of (a) for every full-support weight vector, not merely one adversarial choice. In particular uniform vertex measures satisfy the exact geometric classification.

If V is rational, a rational w inducing any given regular subdivision exists by density in its rational polyhedral cone, S is rational and g values rational. The finite alternative gives rational witness probabilities; choosing δ rational small also gives rational final μ when prescribed ν is rational. Thus there is an exact LP-certifiable finite counterexample for rational vertex sets outside the listed types.

## 6. Indispensability of every split hinge

Fix a split hyperplane H₀ and its roof g=(u₀·x−b₀)_+ on P. Let T be any given finite collection of affine hinges with none having a zero plane equal to H₀. (Constant and affine-on-P test functions do not help.) Take S=V together with the relative-interior barycenters of its two full cells. If this finite test collection plus support and barycenter conditions implied full convex order for every pair on S,V, the same finite Farkas argument, using only T rather than all sign-cone generators, would yield h=affine+nonnegative T-combination satisfying (2). The barycenter equalities again force h=g on P. At least one participating hinge must cut int(P), since g is not affine. But no hinge hyperplane can cut the interior of either full cell, by the same strictly positive transverse jump argument. A hyperplane cutting int(P) and avoiding both cell interiors must be H₀ (its relatively open intersection with int(P) lies in H₀). This contradicts the hypothesis on T.

Hence a strict failure pair exists, and common-mixture adjustment makes its dominating law any predefined full-support vertex law ν, while keeping the tested inequalities and strict defect. Therefore every split hyperplane must appear in any sufficient finite hinge collection, for a totally splittable P or otherwise. When P is totally splittable, Section 3 gives the converse sufficiency. This proves the canonical minimal finite list, with either sign and arbitrary positive scaling of the affine functional, modulo support and mean tests. It does not assert that split tests alone suffice for a nonsplittable P; Section 5 proves even all projected tests fail there.

## 7. Type classification and scope

The remaining equivalence (c)⇔(d) is exactly the prior Herrmann–Joswig theorem, with their own equivalence of regular triangulation splitting and coarsest regular subdivision splits. The resulting list is oriented-matroid, not merely combinatorial face-lattice equivalence. For example a generic perturbed octahedron may be combinatorially an octahedron but have no split; HJ Remark 11 notes this. It fails the projection-order implication against any positive vertex law. A standard crosspolytope with its central opposite-pair configuration satisfies it, as do simplex prisms, polygons and joins. The theorem concerns arbitrary laws μ and vertex-supported ν; no claim that adding additional nonvertex atoms preserves the property. The planar boundary extension has its own separate roof approximation and covers arbitrary boundary nodes; in higher dimensions interior/boundary nonvertex atoms may change the subdivision structure and require additional analysis.

This gives an exact reusable bridge between statistical projection order and polytope secondary subdivision geometry. Its mathematical inputs from source literature are the HJ classification/coarsest equivalence and earlier finite planar majorization; the new content is the two-sided universal-order equivalence proved by explicit finite Farkas separation, failure for every positive prescribed vertex law and finite minimal split tests. No claim of first discovery or external review. No public edits; Two independent cold mathematical reviews passed; historical priority remains provisional.