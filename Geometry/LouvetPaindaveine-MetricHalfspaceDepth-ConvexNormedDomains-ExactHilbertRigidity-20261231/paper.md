# Exact Hilbert rigidity for anchored and free halfspace depth on arbitrary convex normed domains

## Abstract
We characterize the convex subsets of real normed spaces on which the anchored and free-site metric halfspace depths always agree. The condition is exactly that the norm on the linear span of the differences of the domain arise from an inner product. Testing only the arithmetic midpoints of equally weighted two-point distributions suffices. If the condition fails, there are two-point midpoint distributions with the maximal possible discrepancy for such tests: free-site depth zero and anchored depth one half, and the two support points may be arbitrarily close. Under the Hilbert condition both depths actually coincide with the ordinary affine halfspace depth in the Hilbert completion, including on the boundary of a domain, without any completeness, dimension, interior, compactness or regularity assumption on the domain. The proof combines strict Voronoi-cell convexity, reflections obtained at differentiability points of the norm, and projection onto the closed cone of admissible challenger directions.

## 1. Definitions and relationship to the source

Let X be a real normed vector space and C a convex subset containing at least two distinct points, with the induced metric. Set V=span(C−C). The span means the algebraic real span, not its closure. For distinct a,b in C define

H(a,b)={y∈C: ||y−a||≤||y−b||}.

For a Borel probability P on C and x∈C put

D_free(x;P)=inf{P(H(a,b)): a,b∈C, a≠b, x∈H(a,b)},

D_anch(x;P)=inf{P(H(x,z)): z∈C, z≠x}.

These are the actual free-site and anchored notions of Gaëtan Louvet and Davy Paindaveine, *Halfspace Depth on Metric Spaces: Axioms and Geometry*, arXiv:2612.28949v1, https://arxiv.org/html/2612.28949v1, equations (1.1), (1.4), and §3.1, where distinct challengers are explicitly required. Equation (3.1) records D_free≤D_anch. Their §4 characterizes the universal agreement of these depths among complete connected finite-dimensional Riemannian manifolds without boundary by the three constant curvature models; two-point tests suffice there. Their §5 develops localization and reductions in the model geometries. Their supplement §S.3 equation (S.3.1) and §S.4 equations (S.4.1)–(S.4.3), including Proposition 5.2, supply the finite-dimensional model-space localization and cone-projection antecedents of our Hilbert sufficiency argument. The present theorem considers instead the full category of arbitrary convex subsets of normed spaces, and the induced metric only (all sites and observations lie in C).

Classical norm characterizations through equidistance and comparative nearness are important antecedents; see P. Bankston and R. D. McCluskey, *On Betweenness and Equidistance in Metric Spaces*, J. Convex Anal. 30 (2023), especially Corollary 5.2, author preprint https://www.mssc.mu.edu/~paul/Paper/jca_equiset082422.pdf. The closed comparative-nearness region criterion is not asserted as new. The point of the present proof is that the strict-cell information supplied by two-point depths is enough even without strict convexity of the norm, and that the resulting equality is exactly the affine halfspace depth on arbitrary convex domains, including domains with no interior. No claim of a first characterization of Euclidean norms by bisectors is made.

## 2. Theorem

The following conditions are equivalent.

(A) For every Borel probability P on C and every x∈C, D_anch(x;P)=D_free(x;P).

(B) For every p,q∈C with p≠q, if x=(p+q)/2 and P=(δ_p+δ_q)/2, the two depths agree.

(C) For every such p,q, D_free(x;P)>0.

(D) The restriction of the given norm to V is an inner-product norm.

If the conditions hold, after translating C into V and completing V for its inner-product norm, both depths agree at every x∈C with

D_aff(x;P)=inf{P(C∩H): H is a closed affine halfspace of the real Hilbert completion with x∈H}.

Here a closed affine halfspace is defined by a nonzero continuous linear functional and a real threshold. The Hilbert completion is allowed to be infinite-dimensional and nonseparable; all sets in the formula are Borel in C. If the conditions fail, then for every η>0 there are p,q∈C with 0<||p−q||<η for which D_free((p+q)/2;(δ_p+δ_q)/2)=0 and D_anch((p+q)/2;(δ_p+δ_q)/2)=1/2.

For C=X this is a Hilbert-norm characterization, with no completeness assumption. If X is a Banach space and C=X, it is exactly the Hilbert-space characterization. For a complex normed space, the theorem applies to its underlying real normed space; when V is a complex linear space, the parallelogram identity also yields the usual compatible complex inner product.

## 3. Two-point tests force convex strict comparative cells

At an arithmetic midpoint x of distinct p,q, every challenger z≠x leaves at least one atom in H(x,z). Indeed if both are excluded, then

||p−q||≤||p−z||+||q−z||<||p−x||+||q−x||=||p−q||,

a contradiction. With z=p, the atom p is excluded, since ||p−x||>0. Thus D_anch(x;P)=1/2. Therefore (A) implies (B), and (B) implies (C).

Assume (C). For any a≠b in C the strict cell

U(a,b)={y∈C: ||y−a||<||y−b||}

is midpoint convex. If p,q belong to U(a,b) and their midpoint x does not, H(b,a) contains x but excludes both atoms, so D_free=0. This contradicts (C).

We next transfer this conclusion to an arbitrary finite-dimensional linear subspace Y of V. Take any a,b,p,q∈Y, a≠b, with p,q in the strict cell for sites a,b. Because Y is finite-dimensional and Y⊂span(C−C), there exist finitely many c_0,…,c_N∈C such that W=span{c_i−c_0:1≤i≤N} contains Y. The convex hull K of the c_i is contained in C and has nonempty relative interior in c_0+W: choose affinely independent points among the c_i spanning that affine space and take the interior of their simplex. Pick c in that relative interior. For sufficiently small λ>0, the points c+λa,c+λb,c+λp,c+λq and c+λ(p+q)/2 all lie in K. Under this affine similarity every distance is multiplied by λ, and midpoint comparisons are preserved. The strict cell in C is midpoint convex, so the strict cell in Y is midpoint convex as well.

Strict cells are open in Y by continuity of the distance functions. Every open midpoint-convex subset U of a normed space is convex: given p,q∈U, choose r>0 such that the open r-balls at p and q lie in U; repeated midpoint convexity puts the r-ball at each dyadic convex combination of p,q inside U. Approximating an arbitrary real convex combination by dyadic combinations puts that point in one of these balls. Consequently all strict cells in every finite-dimensional Y are convex.

## 4. Strict-cell convexity forces a Euclidean norm

We give a self-contained finite-dimensional lemma to avoid substituting the stronger, closed-cell criterion into the previous implication.

Lemma. Let Y be a nonzero finite-dimensional real normed vector space. If every strict cell {x:||x−a||<||x−b||}, a≠b, is convex, the norm comes from an inner product.

Proof. Fix auxiliary Euclidean coordinates. The given norm is Lipschitz in these coordinates, hence differentiable almost everywhere by Rademacher's theorem. Its set of differentiability points is dense. At a nonzero differentiability point v, write φ for the differential of the norm at v; it is a real linear functional with φ(v)=||v||>0 by differentiation along the ray through v.

Define the continuous odd function F(x)=||v+x||−||v−x||. Its negative and positive sets are strict cells for sites −v,v (in either order) and hence convex.

Suppose φ(x)>0. Differentiability gives F(εx)=2εφ(x)+o(ε)>0 for all sufficiently small ε>0. Oddness gives F(−εx)<0. If F(x)<0, convexity of the negative set would give F(εx)<0 for small ε∈(0,1), since εx lies on the segment joining −εx and x, a contradiction. Thus F(x)≥0 when φ(x)>0. By oddness, F(x)≤0 when φ(x)<0.

For x∈kerφ, apply these implications with x+δv and x−δv, δ>0. Since φ(v)>0, continuity as δ decreases to zero gives F(x)=0. In particular ||v+x||=||v−x|| for every x∈kerφ. By homogeneity and norm symmetry, for every real s and every x∈kerφ we have ||sv+x||=||sv−x||: for s>0 scale and apply the identity to x/s, for s<0 multiply by −1 and use the positive case, and for s=0 use symmetry.

Because Y=span(v)⊕kerφ, the map R_v(sv+x)=sv−x is a linear norm isometry. Its +1 eigenspace is span(v), its −1 eigenspace kerφ.

There is one fixed auxiliary positive definite inner product for which all linear norm isometries are orthogonal. Indeed, let B be the unit ball of the given norm in the chosen coordinates and let M=∫_B yy^T dy. Compactness and nonempty interior make M finite and positive definite. A linear norm isometry S maps B onto B, hence |det S|=1 by volume. The change of variables gives SMS^T=M, or S^T M^{-1}S=M^{-1}. Thus Q defined by ⟨x,y⟩_Q=x^T M^{-1}y is such an inner product.

As R_v is Q-orthogonal and the eigenvalues +1 and −1 are different, its eigenspaces are Q-orthogonal. It is exactly the Q-orthogonal line reflection 2Π_v−I, where Π_v is Q-orthogonal projection onto span(v). The map v↦2Π_v−I is continuous on Y\{0}, and norm differentiability points are dense there. Consequently, by taking limits in ||R_v y||=||y|| for every fixed y, the Q-orthogonal reflection across every line through zero is a norm isometry.

Given nonzero u,w with ||u||_Q=||w||_Q, if w=−u then ||u||=||w|| by norm symmetry. Otherwise u+w≠0, and reflection across the line span(u+w) sends u to w: the coefficient of u+w in Π_{u+w}u equals

⟨u,u+w⟩_Q / ||u+w||_Q² = 1/2.

Therefore ||u||=||w||. The given norm is constant on the Q-unit sphere and hence is a positive multiple of the Q-norm. This proves the lemma, also in dimension one (where the conclusion is immediate). QED.

Apply the lemma to every two-dimensional subspace of V, or to the span of any pair of vectors (including collinear pairs). For every u,v∈V one obtains the parallelogram identity

||u+v||²+||u−v||²=2||u||²+2||v||².

The Jordan–von Neumann theorem yields an inner product inducing the norm on V. This proves (C)⇒(D).

Observe also that failure of (D) entails a strict-cell midpoint failure already in some finite-dimensional subspace Y: if none existed, the open midpoint-convexity argument and the lemma would imply the parallelogram identity on every pair. A finite configuration realizing such a failure can be sent into C by the similarity in §3 with arbitrarily small λ. Its two support points are distinct, its free depth at their midpoint is exactly zero, and its anchored depth there is one half by the elementary calculation above. This proves the final assertion of §2, including arbitrarily close support points.

## 5. The Hilbert condition implies equality, including the boundary of every convex domain

Assume (D). Fix an origin in C, regard C as a convex subset of V, and embed V isometrically in its real Hilbert completion E. Write its inner product as ⟨·,·⟩. Every metric halfspace in C is the intersection with a closed affine halfspace of E: squaring the two distances gives

H(a,b)={y∈C: ⟨y−a,b−a⟩≤||b−a||²/2}.

Consequently D_aff≤D_free≤D_anch. The reverse inequality D_anch≤D_aff is the issue when x lies on the boundary of C or C has empty interior. We establish it directly, without assuming that C is closed.

Fix x∈C and any closed affine halfspace H={y∈E:⟨y−x,u⟩≤s} with u≠0, s≥0 (the sign of u is chosen to write the inequality in this form). Thus x∈H. Let

T=closure_E {λ(c−x): λ≥0, c∈C}.

Because C is convex, the set inside the closure is a convex cone; for nonzero sum λ+μ the sum of two such vectors equals (λ+μ) times the corresponding convex combination minus x. T is a closed convex cone in the Hilbert completion. Let w be the Hilbert metric projection of u onto T. The projection variational inequality ⟨u−w,t−w⟩≤0 for all t∈T, applied at t=0,2w, shows ⟨u−w,w⟩=0. It follows that ⟨u−w,t⟩≤0 for all t∈T. In particular

⟨y−x,u⟩≤⟨y−x,w⟩ for all y∈C. (5.1)

If w=0, H contains all of C and D_anch≤1=P(C∩H).

If w≠0, choose w_j→w with w_j=λ_j(c_j−x)≠0, λ_j>0, c_j∈C. For example discard any zero elements from an approximating sequence, which is possible since w≠0. Choose t_j>0 with t_j→0 and t_jλ_j≤1. Then z_j=x+t_j w_j is in C by convexity and differs from x. The corresponding admissible anchored halfspace is

H(x,z_j)={y∈C:⟨y−x,w_j⟩≤t_j||w_j||²/2}.

For each y∈C with ⟨y−x,w⟩>0, the left side converges to a positive number while the right side tends to zero. Thus y eventually belongs to none of these anchored halfspaces. Pointwise,

limsup_j 1_{H(x,z_j)}(y) ≤ 1_{ {y∈C: ⟨y−x,w⟩≤0} }(y) ≤ 1_{C∩H}(y),

where the second inequality follows from (5.1) and s≥0. Reverse Fatou for the indicators under the probability P gives

D_anch(x;P) ≤ limsup_j P(H(x,z_j)) ≤ P(C∩H).

Taking the infimum over all affine halfspaces H containing x proves D_anch≤D_aff. The three depths are equal. This proves (D)⇒(A) and completes all claims.

The proof only uses metric comparisons, finite configurations, and a Hilbert projection onto a closed tangent-direction cone. In particular it does not require that C be Borel as a subset of E (P lives on the metric Borel sets of C), or that it possess a nonempty interior, or even that V be complete.

## 6. Scope and prior

The source is Louvet–Paindaveine arXiv:2612.28949v1, December 17, 2026, §3.1 and §4, with §5 for model-space localization. Their source theorem concerns complete finite-dimensional boundaryless Riemannian manifolds, not arbitrary convex subsets of normed spaces. Classical Bankston–McCluskey comparative-nearness convexity and the older bisector/equidistance characterizations are antecedents of §4. We claim neither those classical characterizations nor the source Riemannian theorem as new. Our exact extension is the midpoint two-point equivalence using strict cells and the all-probability conclusion including arbitrary convex domains and their boundary, with the sharp binary discrepancy in every non-Hilbert induced geometry. The Jordan–von Neumann inner-product criterion and the Hilbert projection theorem are classical. No conclusion is claimed for arbitrary nonconvex domains or arbitrary geodesic metric spaces.
