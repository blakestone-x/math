# Sharp lattice difference hulls of compact covering sets

## Abstract

For every nonempty compact set A in Euclidean d-space covering space by translations from a full-rank lattice Λ, its lattice difference hull P=conv((A−A)∩Λ) covers every point at least d+1 times by lattice translations. In particular vol(P)≥(d+1)det Λ. The bound is attained by an affine image of the Voronoi tile of the root-dual lattice A_d*. This proves the intended minimum conjecture in §3.1 of Codenotti–Freyer–Krivokuća, beyond convex tiles and beyond the Voronoi case already proved there. Their printed maximum has instead the elementary value 2^d. The result also establishes the proposed inverse-covering-radius improvement under their lattice-neighbor inclusion hypothesis.

## 1. Precise result and antecedents

Let d≥1, Λ be a full-rank lattice in R^d, and A be compact with A+Λ=R^d. Put

P_A = conv((A−A)∩Λ).

Then, for every y∈R^d,

# {λ∈Λ : y∈P_A+λ} ≥ d+1.                                  (1)

Consequently,

vol_d(P_A) ≥ (d+1) det Λ.                                   (2)

The minimum over all such A, and also over convex lattice tiles for Λ, equals the right-hand side of (2). Here det Λ denotes fundamental volume, not an oriented determinant.

The motivating source is G. Codenotti, A. Freyer and K. Krivokuća, *Minimal covering bodies and Brunn–Minkowski type inequalities for the covering radius*, arXiv:2606.14442v1, https://arxiv.org/pdf/2606.14442, §3.1, pp.17–18. Their Proposition 3.6 establishes (2) for quadratic-form Voronoi tiles using a Delaunay star and its (d+1)-fold covering. In the preceding discussion, the displayed definition of ν_d uses a maximum, while the application requires a minimum and the proposed value is d+1. We prove the minimum, explicitly distinguish the literal maximum, and obtain the stronger pointwise statement (1) without requiring A to be convex, a tile, centrally symmetric or to have nonempty interior.

A closely related topological mechanism is due to Y. Lian and F. Xue, *Minimal Covering Bodies and a Minkowski-Type Criterion for Lattice Coverings*, arXiv:2606.14584v4, December 28, 2026, https://arxiv.org/pdf/2606.14584. Their actual Theorem 1.1 (p.3) characterizes convex lattice-covering bodies by finite integral periodic chains of co-covering lattice simplices, of prescribed nonzero signed volume. That theorem also yields our lattice difference-hull multicover for convex A: a full-dimensional co-covering simplex has a translate in −A (equivalently A up to sign), so all its vertex differences belong to A−A; the periodic chain covers every generic point by at least one full-dimensional simplex, whose d+1 vertices then supply the translates in (1). We credit this immediate bridge, and give a self-contained compact-set proof requiring no chain formalism. We do not claim the lattice simplex-chain method as new.

## 2. A piecewise-linear argument for the multicover

The set A−A is compact. Choose η>0 with the following property:

z∈Λ and dist(z,A−A)<η imply z∈A−A.                         (3)

Indeed, take η≤1. There are only finitely many lattice points in the closed unit neighborhood of A−A; those outside A−A each have strictly positive distance from it. If this latter collection is nonempty, choose η no greater than the minimum distance; otherwise take η=1.

Triangulate R^d by a countable, locally finite simplicial complex with all simplex diameters strictly smaller than η. For example, subdivide the grid of axis-aligned cubes of side h<η/√d by the standard Kuhn simplices: in each translated cube, take the convex hulls of chains of vertices obtained by adding the coordinate unit edges in every possible order. The restrictions to shared cube faces agree, so this is a simplicial complex on all of R^d.

For each grid vertex p, the covering condition supplies a lattice point λ(p) such that p−λ(p)∈A. Fix one such choice per vertex. Let f:R^d→R^d be the continuous piecewise-affine map sending p to λ(p), defined by affine interpolation on each simplex. It is well-defined since the interpolation agrees on common faces; local finiteness implies continuity.

Set R=max_{a∈A}||a||. The covering condition in positive dimension implies R>0. For x=Σ_i t_i p_i in any simplex, with t_i≥0 and Σ_i t_i=1,

f(x)−x = Σ_i t_i(λ(p_i)−p_i),

so ||f(x)−x||≤R.

In particular f is surjective. For any target y, the map x↦y−(f(x)−x) is a continuous self-map of the closed Euclidean ball B(y,R). Brouwer's fixed-point theorem supplies an x with x=y−(f(x)−x), or f(x)=y.

For each simplex σ with vertices p_0,...,p_d, denote λ_i=λ(p_i), a_i=p_i−λ_i∈A. For every pair i,j,

λ_j−λ_i = (p_j−p_i)+(a_i−a_j).

This is a lattice vector at distance at most ||p_j−p_i||<η from A−A. By (3),

λ_j−λ_i ∈ (A−A)∩Λ ⊂ P_A.                                  (4)

Exclude the images f(σ) of all simplices whose image has affine dimension less than d. There are countably many, and each lies in a proper affine subspace of R^d; their union is Lebesgue null. Its complement is dense.

For y in that complement, choose x with f(x)=y. Take a maximal simplex σ containing x. Its image must be full-dimensional, so the d+1 points λ_0,...,λ_d are affinely independent and in particular distinct. Writing y=Σ_j t_j λ_j with the barycentric coordinates of x gives, for each i,

y−λ_i = Σ_j t_j(λ_j−λ_i) ∈ P_A                              (5)

by convexity and (4). Hence y belongs to P_A+λ_i for d+1 distinct lattice vectors.

To extend (5) to an arbitrary y, let generic y_k→y. The polytope P_A is compact because (A−A)∩Λ is finite. Each of the d+1 lattice vectors obtained for y_k lies in y_k−P_A; for all sufficiently large k these sets lie in a single compact set. Only finitely many lattice vectors are available, so one unordered choice of d+1 distinct vectors recurs along a subsequence. Closedness of P_A then gives y−λ_i∈P_A for every vector of that choice. This proves (1) at every point, including all boundaries.

Finally let F be a bounded half-open fundamental parallelepiped of Λ. Tonelli's theorem and translation invariance of Lebesgue measure give

vol(P_A)
 = Σ_{λ∈Λ} ∫_{F−λ} 1_{P_A}(x) dx
 = ∫_F Σ_{λ∈Λ} 1_{P_A}(y−λ) dy
 ≥ (d+1) vol(F) = (d+1) det Λ.

No measurability assumption beyond compactness of A was used.

## 3. Exact attainment in every dimension

Write N=d+1 and work in the d-dimensional Euclidean hyperplane H={x∈R^N : Σ_i x_i=0}. Let π be orthogonal projection onto H, b_i=π e_i for i=1,...,N, and L=π Z^N. Thus L is the standard root-dual lattice A_d*.

We have Σ_i b_i=0. Any d of the N vectors are a basis of L: eliminating the omitted b_i gives integer spanning; if a linear combination of the remaining b_i vanishes, the corresponding vector in R^N (with the omitted coordinate zero) belongs to ker π=R·1, hence is zero. In particular L is a full-rank lattice in H.

Let Q be its Euclidean Voronoi cell at 0,

Q={x∈H : ||x||≤||x−z|| for every z∈L}.

This intersection of half-spaces is origin-symmetric and convex. It is a compact lattice tile: every point has a nearest lattice point, a bounded fundamental parallelepiped gives a uniform upper bound on nearest-point distance, and two distinct cells can meet only where two lattice points have equal distance. Such bisectors are hyperplanes, so the interiors are disjoint. A small ball about zero lies in Q since L is discrete, and only finitely many inequalities can affect Q in its bounded region, making it a convex polytope.

Since Q is convex and symmetric, Q−Q=2Q. A vector λ∈L lies in 2Q precisely when

⟨λ,z⟩ ≤ ||z||² for every z∈L.                              (6)

We claim that L∩2Q consists exactly of the N-vector subset sums

b_S=Σ_{i∈S} b_i=π1_S,   S⊂{1,...,N}.                       (7)

For the proof take λ=π k, k∈Z^N. Subtract min_i k_i from every coordinate, without changing λ. If M=max_i k_i, set S_t={i:k_i≥t}, 1≤t≤M. Then λ=Σ_{t=1}^M b_{S_t}; the S_t are nested nonempty proper subsets, allowing repeats. For nonempty proper subsets T⊆S,

⟨b_S,b_T⟩ = |T|(1−|S|/N)>0.                                (8)

If M≥2, test (6) with z=b_{S_1}: by (8),

⟨λ,b_{S_1}⟩=||b_{S_1}||²+Σ_{t=2}^M⟨b_{S_t},b_{S_1}⟩
             >||b_{S_1}||².

Thus a vector in 2Q has M≤1, hence is a subset sum (including λ=0). Conversely, for any S and any T,

⟨b_S,b_T⟩ = |S∩T|(1−|T|/N) − |S\T|·|T|/N
            ≤ |T|(1−|T|/N) = ||b_T||².

Decompose any z∈L into nested layers b_{T_t} as above. Then

⟨b_S,z⟩≤Σ_t||b_{T_t}||²≤||Σ_t b_{T_t}||²=||z||²,

where the final inequality follows from (8), and includes the empty decomposition for z=0. This proves (6), so (7) is exact.

The convex hull of all subset sums is the zonotope

P_Q=Σ_{i=1}^{N}[0,b_i].

The volume of a zonotope generated by m vectors in a d-dimensional Euclidean space is the sum of absolute d-dimensional determinants over the d-element subsets of the generators. For completeness, this formula follows inductively by adding a segment [0,v] to a convex compact zonotope C: when v≠0, the fibers parallel to v above the orthogonal projection onto v^⊥ are closed intervals (possibly points); their lengths increase by ||v|| wherever nonempty. Hence vol_d(C+[0,v])=vol_d(C)+||v||vol_{d−1}(proj_{v^⊥} C). Apply the induction on dimension and number of generators, using ||v|| times the projected (d−1)-determinant as the d-determinant with v. The d=1 case is the sum of segment lengths, and the rank-deficient cases are included by zero volume/determinants.

Each d-element subset of the N generators b_i is a lattice basis, so each determinant has absolute value det L. Thus

vol(P_Q)=N det L=(d+1)det L.

A linear isomorphism of H onto R^d sending a chosen lattice basis of L to any basis of Λ sends Q to a convex tile for Λ. It sends (Q−Q)∩L exactly to the corresponding lattice difference set, and multiplies its hull volume and lattice covolume by the same Jacobian. Equality follows for every Λ.

## 4. The printed maximum and the covering-radius consequence

The literal maximum in the source §3.1 is 2^d when det Λ=1. More generally, for a convex lattice tile Q, the classical central symmetry theorem for convex translative tiles (Minkowski–Venkov–McMullen, cited in the motivating paper) gives that Q−Q is the double of its centered translate, and vol Q=det Λ. Hence

vol P_Q≤vol(Q−Q)=2^d det Λ.

A fundamental parallelepiped (closed, with vertices in the lattice after translation) realizes equality since its difference is the convex hull of lattice vertices. Thus the literal maximum is 2^d det Λ, while the intended minimum is (d+1)det Λ; they agree only for d=1 among positive dimensions.

Suppose Q1,Q2 are centered convex tiles for the same Λ, and the lattice-neighbor inclusion holds:

(Q1−Q1)∩Λ ⊂ (Q2−Q2)∩Λ.

By symmetry and convexity,

(1/2)P_{Q1} ⊂ Q1∩Q2 = C,

so vol(C)≥(d+1)2^(−d)det Λ by (2). In particular C has nonempty interior.

We recall the source's Lemma 3.5 with a direct support-function proof: whenever origin-symmetric convex bodies C⊂B have positive volume,

B ⊂ [d vol(B)/vol(C)] C.                                   (9)

For d≥2, fix a unit u, write h_C(u) and h_B(u) for the support functions and S_C,S_B for the (d−1)-volumes of their central sections perpendicular to u. The central section of C is largest among sections perpendicular to u, by symmetry and Brunn–Minkowski, so vol(C)≤2h_C(u) S_C. The body B contains two pyramids of common base its central section and apices at opposite support points of heights ±h_B(u). Their interiors do not overlap; thus vol(B)≥2h_B(u) S_B/d. Together with S_C≤S_B this gives h_B(u)/h_C(u)≤ d vol(B)/vol(C). The support-function criterion for convex containment proves (9). In d=1 the two bodies are centered intervals, and (9) is equality.

Apply (9) with B=Q2. Since vol(Q2)=det Λ, we obtain

c Q2 ⊂ C⊂Q1,   c= (d+1)/(d 2^d).

Then Q1+Q2⊃(1+c)Q2. The lattice covering radius μ(K;Λ)=inf{t>0:tK+Λ=R^d} satisfies monotonicity under containment and inverse radius is positively homogeneous. Since a convex lattice tile has μ(Q2;Λ)=1 (it covers at scale 1, and smaller positive scales have less than one fundamental volume), this yields

μ(Q1+Q2;Λ)^(−1) ≥ 1+(1+1/d)2^(−d).                        (10)

This is precisely the inverse-radius bound suggested in §3.1 under its stated neighbor-inclusion hypothesis. It is not an assertion of the unrestricted best Brunn–Minkowski coefficient in their equation (1.3).

## References

1. Codenotti–Freyer–Krivokuća, arXiv:2606.14442v1, §3.1, especially Lemma 3.5 and Proposition 3.6, https://arxiv.org/abs/2606.14442.
2. Lian–Xue, arXiv:2606.14584v4 (December 28, 2026), Theorem 1.1 and Lemma 2.2, https://arxiv.org/abs/2606.14584.
3. P. McMullen, Convex bodies which tile space by translation, Mathematika 27 (1980), 113–121.
