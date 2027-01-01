# Global finite-value rigidity and algebraic radii of compact sphere packings in three dimensions

## Abstract

Messerschmidt and Kikianty conjecture that, for fixed dimension and fixed number of distinct sphere radii, only finitely many normalized radius lists occur in compact sphere packings. We prove unconditional finiteness on every region where the minimum normalized radius is bounded away from zero in dimension three. Every normalized radius of every such packing is algebraic. The main result is a global rigidity theorem on an arbitrary embedded, quasi-uniform tetrahedral tessellation of Euclidean three-space: two finite-valued positive radius assignments producing nondegenerate tangent tetrahedra and identical zero solid-angle deficits are proportional. Only the first assignment is required to be realized by the actual tessellation. The nonlinear curvature energy of Cooper–Rivin–Xu and a two-step cutoff/relative-isoperimetric argument replace the closure and finite-vertex assumptions of finite-manifold rigidity proofs. In particular the entire set of labeled vertex-star counts determines the normalized radii, without a heteroperturbativity assumption. The sole possible infinite-family escape in the radius-list conjecture is now degeneration of the smallest normalized radius to zero. We make no claim that this escape is impossible.

## 1. Source question

M. Messerschmidt and E. Kikianty, On Compact Packings of Euclidean Space with Spheres of Finitely Many Sizes, Discrete Comput. Geom. 74 (2025), 719–742, DOI 10.1007/s00454-024-00628-y, arXiv:2305.00758, https://link.springer.com/article/10.1007/s00454-024-00628-y , Conjecture 1.1 asks whether for every d,n≥2 the collection Π_{d,n} of normalized radius lists of compact sphere packings in R^d with exactly n distinct radii is finite. Their definition of compact packing is a sphere packing whose contact hypergraph is precisely the vertex scheme of a homogeneous simplicial d-complex tessellating R^d, with the identity map a homeomorphism from its underlying space to R^d. All radii are positive, only finitely many values occur, and the largest is normalized to one.

In dimension two the full finiteness statement is known. In dimension three Fernique classified two and three distinct radii (arXiv:1812.03850 and 1912.02293); the source credits cardinalities 1 and 4 respectively. Messerschmidt and Kikianty prove a general finite-radius-list theorem conditioned on membership of all spherical links in a fixed heteroperturbative set (Theorem 1.2). Their Conjecture 2.8 asks if the full set of contact-realizable spherical triangulations Q is heteroperturbative. We do not assume or establish that conjecture.

Our input is the distinct classical rigidity theory of tangent sphere-packing metrics on triangulated three-manifolds. Cooper and Rivin, Combinatorial scalar curvature and rigidity of ball packings, Math. Res. Lett. 3 (1996), 51–60, introduced the local solid-angle variational form. The relevant Hessian proof was corrected by Rivin, arXiv:math/0302069v2. Xu Xu, On the global rigidity of sphere packings on 3-dimensional manifolds, arXiv:1611.08835v4, J. Differential Geom., defines the continuously extended solid-angle vector, globally concave extension of the local potential, and proves global rigidity on *connected closed triangulated three-manifolds*. We use his precise Lemmas 3.1, 3.4 and 3.7, not a global rigidity theorem on noncompact tessellations. https://arxiv.org/pdf/1611.08835 .

The new theorem uses the fact that the actual packing tessellates all Euclidean space and that the relative change of radii takes only finitely many values. Its proof does not require the off-diagonal signs of a discrete Laplacian, which need not have the maximum principle (see Xu Remark after Lemma 3.3).

## 2. Euclidean-mesh setting and local angle inequality

Let T be a locally finite tetrahedral tessellation of R³ by nondegenerate straight tetrahedra with disjoint interiors, whose faces match as a simplicial complex. Let V be its vertices. Assume uniform positive lower bounds on the volume of its tetrahedra and the Euclidean separation of distinct vertices, an upper bound on tetrahedron diameters, and a uniform finite bound on the number of tetrahedra incident to any vertex. These hold for a compact packing with finite radii: the center distance at a contact edge is r_v+r_w, nonoverlap of all balls gives center separation at least twice the minimum radius, and the finite list of radius values gives finitely many tetrahedral edge-length tuples and hence finitely many congruence classes of its nondegenerate tetrahedra. Incident tetrahedra have vertices in a uniformly bounded ball, with a uniformly bounded number of mutually separated centers. In a compact packing T is homogeneous, so its tetrahedra and faces cover space as required.

For a vector a=(a_1,a_2,a_3,a_4)>0 such that the six lengths a_i+a_j form a nondegenerate Euclidean tetrahedron, call a admissible. Write α(a)∈(0,2π)^4 for its four solid angles, measured as spherical areas, not normalized by 4π. As in Xu Lemma 3.1, there is a local analytic potential with gradient α and Hessian Dα symmetric negative semidefinite with kernel the span of a. This follows from the Cooper–Rivin Schläfli identity and the corrected local rigidity theorem. By Xu Lemmas 3.4 and 3.7 the angle vector extends continuously to the whole positive orthant as the gradient of a globally concave C¹ potential. Dilation of all radii of an admissible tetrahedron does not change its angles.

We need the following consequence.

**Lemma 1.** For admissible positive a,b and every c>0, the quantity

J_c(a,b)=(b−c a)·(α(a)−α(b))                      (1)

is nonnegative, and is zero if and only if b is proportional to a.

**Proof.** Since c a is admissible and α(c a)=α(a), monotonicity of the gradient of the globally concave extension proves nonnegativity. If b is proportional to a, angle equality gives zero. Otherwise restrict the extended concave function to the segment joining c a to b. The directional second derivative at its initial point is strictly negative by the Hessian kernel statement: the direction b−c a does not belong to the span of a. The same holds on a sufficiently small segment by continuity within the open admissible set. Its derivative strictly decreases on this small segment and, by global concavity and C¹ regularity, cannot subsequently increase even if the admissible domain is left. Hence the initial directional derivative is strictly greater than the final one, giving J_c>0. □

The extension is essential here: the whole segment between the two admissible endpoint configurations is not assumed to be admissible.

## 3. Global rigidity on an infinite mesh

**Theorem 2.** On a tetrahedral tessellation satisfying the uniform hypotheses in Section 2, let r,s:V→(0,∞) each take finitely many values. Assume that on every tetrahedron the restrictions r_T and s_T are admissible, and at every vertex the solid-angle sums of the two assignments agree:

Σ_{T∋v} α_{T,v}(r_T) = Σ_{T∋v} α_{T,v}(s_T).    (2)

Then there is a constant c>0 such that s=c r throughout V.

In particular this applies to compact sphere packings when the first radius assignment gives the actual geometric edge lengths. The two assignments are not required to be geometrically realized on the same positions; indeed neither assignment needs to realize the given embedding. Their induced angle sums need only coincide. The theorem works for arbitrary nonzero or zero common angle deficits; zero deficit is the application below.

**Proof.** Put f_v=s_v/r_v. Its value set is finite; denote it F. Call a tetrahedron mixed if its four f-values are not all equal. For each T define

Δ_{T,v}= α_{T,v}(r_T)−α_{T,v}(s_T).

On a nonmixed tetrahedron the radius lists are proportional and all Δ_{T,v}=0. For every mixed T and c∈F, Lemma 1 gives

J_{T,c}=Σ_{v∈T}(s_v−c r_v)Δ_{T,v}>0.             (3)

Only finitely many ordered pairs of local radius lists can occur, because both assignments take finitely many values. Thus there is a constant γ>0 such that J_{T,c}≥γ for every mixed T and c∈F, unless there are no mixed tetrahedra, in which case the theorem follows immediately by connectivity. We will show that there cannot be any mixed tetrahedra. All constants in the proof are allowed to depend on the mesh bounds and on the two fixed finite lists, but not on the spatial scale R or on the chosen c∈F. In particular each s_v−c r_v is uniformly bounded. Whenever it is nonzero its absolute value is bounded below by a positive constant, since the values come from finite sets. The angle differences are uniformly bounded (each solid angle is at most 2π).

### 3.1. A nonlinear cutoff estimate

Write Q_R=[−R,R]^3. For R≥1 choose a compactly supported Lipschitz cutoff η on R³, equal to 1 on Q_R, zero outside Q_{2R}, taking values in [0,1], and with Euclidean Lipschitz constant at most C/R. For example use a piecewise linear function of the max norm. At any vertex v denote its value η_v. Only finitely many tetrahedra have a vertex in the support.

At each vertex equation (2) says Σ_{T∋v} Δ_{T,v}=0. Multiply by η_v²(s_v−c r_v), sum over vertices and interchange the finite sums:

0=Σ_T Σ_{v∈T} η_v²(s_v−c r_v)Δ_{T,v}.           (4)

For each tetrahedron let m_T=min_{v∈T} η_v, and let δ_T=max η_v−m_T. Its diameter bound implies δ_T≤C/R. Subtract the common multiplier m_T² on its four terms. Equation (4) becomes

Σ_T m_T² J_{T,c}
 =−Σ_T Σ_{v∈T}(η_v²−m_T²)(s_v−c r_v)Δ_{T,v}.    (5)

Only mixed tetrahedra contribute. For these, the absolute value of the contribution on the right is at most

C(2m_T δ_T+δ_T²) Σ_{v∈T}|s_v−c r_v|.

Apply Young's inequality termwise to the first part, or to the sum of the four absolute values, to bound it by (γ/2)m_T² + C δ_T² Σ_{v∈T}|s_v−c r_v|². For the second part use the positive lower bound on nonzero |s_v−c r_v| to bound |s_v−c r_v| by a constant times its square. Thus (5), absorbing the half of the lower bound on the left, gives

Σ_{T mixed} m_T² ≤ C R^(−2) Σ_{T near support} Σ_{v∈T}|s_v−c r_v|².

Every tetrahedron with η nonzero at some vertex is within the fixed diameter bound d₀ of Q_{2R}. Uniform degree, finiteness of the possible values, and the fact that every tetrahedron intersecting Q_{R−d₀} has all its vertices in Q_R, now prove

E(R−d₀) ≤ C R^(−2) N_c(2R+d₀),                   (6)

where E(t) is the number of mixed tetrahedra intersecting Q_t and N_c(t) is the number of vertices in Q_t with f_v≠c. (For small negative radii this notation is immaterial; we use large R.) Constants are uniform over c∈F.

By uniform vertex separation, the total number of vertices in Q_t is O((1+t)³). Apply (6) with any fixed c∈F to obtain

E(R) ≤ C R for all sufficiently large R.         (7)

### 3.2. Turning sparse mixed tetrahedra into a unique majority

We next use Euclidean relative isoperimetry on the actual embedded mesh; this is where the complete tessellation of R³ matters.

Partition each tetrahedron into four polyhedral regions according to which barycentric coordinate is largest; ties have three-dimensional volume zero and can be assigned arbitrarily. The regions are equal in volume by affine symmetry of the standard tetrahedron. Each region is assigned the f-value of the corresponding vertex. On a common face of two tetrahedra their present barycentric coordinates agree and the absent coordinate is zero. The subdivisions therefore coincide on that face, and there is no codimension-one jump along the common face except where the face itself is divided into different labels with the same division on both sides. Consequently the labels of the resulting piecewise constant function on R³ can change only across the finitely many internal planar regions of mixed tetrahedra.

For each c∈F let U_c be the measurable region labeled c, with an arbitrary convention on boundaries of the polyhedral cells. The U_c partition R³ up to null sets. Their local perimeter is finite. The surface area of all internal interfaces in a single tetrahedron is uniformly bounded, since each interface lies in one of finitely many planar polygons of bounded diameter. Across shared faces the labels agree almost everywhere in the face as just noted. Hence the perimeter of U_c relative to Q_R obeys

Per(U_c; int Q_R) ≤ C E(R).                     (8)

The standard relative isoperimetric inequality in a Euclidean cube, invariant under rescaling, states

min(|U_c∩Q_R|, |Q_R minus U_c|)^{2/3}
 ≤ C Per(U_c; int Q_R).

Combining (7)–(8),

min(|U_c∩Q_R|, |Q_R minus U_c|) ≤ C R^(3/2)          (9)

for every c∈F and all sufficiently large R.

Since the finite sets U_c partition Q_R, some c has |U_c∩Q_R|≥|Q_R|/|F|. For large R this exceeds C R^(3/2), so (9) forces |Q_R minus U_c|≤C R^(3/2). This label is unique for all sufficiently large R because two distinct labels cannot each fill all but O(R^(3/2)) of a volume 8R³. Furthermore it is eventually independent of R: if R≤S≤2R and the majority labels differed, the large volume of the majority in Q_R, at least 8R³−C R^(3/2), would lie in the minority region of Q_S of volume at most C S^(3/2), a contradiction for large R. Comparing dyadic scales and intermediate R proves there is one fixed c_*∈F such that

|Q_R minus U_{c_*}|≤C R^(3/2) for all sufficiently large R.          (10)

To obtain a vertex count, for every vertex v with f_v≠c_* in Q_R, choose one incident tetrahedron and its barycentric region corresponding to v. Each such region lies in Q_{R+d₀}, has volume at least one fourth of the uniform lower tetrahedron-volume bound, and belongs to the minority set. For distinct vertices their chosen regions have disjoint interiors, since the original tetrahedra do and the four regions within one tetrahedron do. Thus

N_{c_*}(R)≤C R^(3/2).                           (11)

### 3.3. A second cutoff excludes all interfaces

Use (6) again, this time with the fixed majority c_*. Equation (11) yields

E(R−d₀) ≤ C R^(−1/2) → 0.

The left-hand side is a nonnegative integer and nondecreasing with R. Therefore no mixed tetrahedron exists anywhere. Since the tetrahedral tessellation is connected, values of f constant on every tetrahedron are constant on all vertices (the one-skeleton is connected). This proves Theorem 2. □

**Remark.** We have neither assumed periodicity nor averaged over a hypothetical invariant frequency distribution of vertex types. Such an averaging argument could lose rare or zero-density radius classes. The relative-isoperimetric step and second cutoff rule out even a single mixed tetrahedron. The finite-value hypothesis is used both in the strict uniform local gap and in the passage from a sparse set of mixed tetrahedra to a finite-label partition. No general Liouville theorem for arbitrary bounded continuum-valued nonlinear conformal changes is asserted.

## 4. Uniqueness from a finite collection of star counts

Let a compact packing of R³ have exactly n radii 0<r_1<...<r_n=1 and canonical radius labels 1,...,n at vertices of its contact tessellation. For each vertex record its own label and the counts of incident tetrahedra according to the unordered multiset of their three other vertex labels. Call this record its star-count type. The core point is that each such type gives a solid-angle sum equation in the n radius variables. There are finitely many star-count types in a fixed packing: bounded degree gives a bound on the number of incident tetrahedra, and the labels belong to a fixed finite set. Let C be the set of all occurring star-count types. This is even less information than the full set of labeled combinatorial links.

**Corollary 3.** C uniquely determines the normalized radius list among all strictly positive normalized lists s=(s_1,...,s_n), in increasing order, such that every tetrahedron type appearing in C is admissible and every central solid-angle sum equation encoded by C is equal to 4π.

Indeed on a straight tessellation of Euclidean three-space the solid angles of the tetrahedra incident to each vertex sum to 4π, because a sufficiently small sphere around that vertex is partitioned into their spherical link triangles with disjoint interiors. Thus r satisfies the angle equations. If another list s satisfies them, assign s_i to every vertex of original label i on the actual tessellation. This gives a finite-valued admissible assignment with the same angle sum at every vertex; it need not be geometrically realizable as a packing. By Theorem 2 it is proportional to r, and normalization gives s=r.

This uniqueness result is unconditional for the whole occurring star-count set. It does not claim uniqueness from every smaller fundamental code subset in the sense of Messerschmidt–Kikianty, or the heteroperturbative property of any particular individual spherical link.

## 5. Algebraicity and bounded-ratio finiteness

**Theorem 4.** Every normalized radius of every compact sphere packing of R³ with finitely many radii is algebraic over Q. For each n≥2 and each ε>0 the set

{(r_1,...,r_n)∈Π_{3,n}: r_1≥ε}

is finite. Consequently Π_{3,n} is countable and locally finite away from the boundary where its minimum radius tends to zero. More strongly, each occurring star-count set admits at most one normalized radius list that satisfies its exact solid-angle equations.

**Proof.** We first justify algebraicity, since solid-angle equations themselves involve transcendental angle functions and must not simply be declared algebraic.

For a positive candidate radius list s, nondegeneracy of each tetrahedron type is expressed by polynomial inequalities with rational coefficients. For example choose a reference vertex, take three edge vectors in a Gram matrix whose diagonal entries are squared lengths (s_i+s_j)² and off-diagonal entries are obtained from the squared-distance identity, and require positive definiteness by its principal minors. In a nondegenerate tetrahedron, the unit directions of three incident edge vectors at a vertex have Gram matrix entries rational functions of the radius variables, because the lengths are s_i+s_j>0. Let G denote this 3×3 unit-vector Gram matrix, positive definite, and D=1+G_{12}+G_{13}+G_{23}. The spherical solid angle Ω∈(0,2π) of their positive cone satisfies the classical three-vector solid-angle formula

exp(iΩ/2) = (D+i√det G) / √(D²+det G).          (12)

The square roots are positive. Formula (12) is the usual atan2 version of the solid-angle formula (A. van Oosterom and J. Strackee, The solid angle of a plane triangle, IEEE Trans. Biomed. Eng. 30(2) (1983), 125–126, DOI 10.1109/TBME.1983.325207). It also follows from the spherical triangle excess formula. The use of the complex unit phase avoids choosing an incorrect tangent branch when D<0. The real and imaginary parts in (12) are semialgebraic functions over Q: positive square roots are specified by polynomial equations and positivity, all denominators are positive.

For a fixed finite occurring star-count set C, impose admissibility of all its tetrahedron types, the list ordering and normalization, and for each star type impose the complex polynomial product equality

∏_{T counted in the star} exp(iΩ_T(s)/2)=1,     (13)

counting multiplicities and evaluating Ω at the root vertex. This is a semialgebraic condition over Q by (12), multiplying complex numbers as pairs of real numbers, and elimination of the auxiliary positive square roots (Tarski–Seidenberg). It is weaker than the exact angle sum: it says the sum belongs to 4π Z, rather than that it equals 4π. This distinction is important.

Let S be the resulting semialgebraic set. The actual normalized list r belongs to it. On every connected component of S, all solid-angle sums are continuous, since all tetrahedron types remain nondegenerate. By (13) each belongs to the discrete set 4π Z and hence is constant on that connected component. On the component containing r they are all exactly 4π. Corollary 3 therefore shows that this component consists only of r. A semialgebraic set has finitely many connected components, all semialgebraic; a singleton component is isolated in S. Standard real algebraic geometry implies that an isolated point of a semialgebraic set defined over Q has algebraic coordinates: equivalently the real algebraic numbers form a real closed field, so quantifier elimination over Q shows that a uniquely isolated solution in a rational box is definable over that field. To spell out the isolation, choose a rational open box containing r but no other points of S, possible by finite components and local semialgebraic structure (or by cell decomposition at the singleton). Then there must be a point of S in the same box over the real algebraic numbers by transfer, and it is r by uniqueness. This proves algebraicity, even when no explicit minimal polynomials are calculated.

For finiteness fix ε>0 and n. In a normalized packing with r_1≥ε, all centers are mutually separated by at least 2ε and every contact neighbor of a given vertex lies in its Euclidean ball of radius 2. Disjoint Euclidean ε-balls about those neighboring centers lie in the ball of radius 2+ε, so their count is at most a fixed integer B(ε), for example ceil((2+ε)^3/ε³). Thus a vertex has at most binom(B(ε),3) incident tetrahedra, since any such tetrahedron uses three distinct contact neighbors. The number of unordered multisets of three neighbor labels is binom(n+2,3). Every star-count type is determined by a central label and at most that many nonnegative integer entries each bounded by binom(B(ε),3). Therefore the total possible star-count types H(n,ε) is finite, and the number of possible sets C is at most 2^{H(n,ε)}. For each such occurring set C, Corollary 3 identifies at most one normalized radius list; hence the desired family is finite. The union over ε=1/j for positive integers j includes Π_{3,n}, proving countability. □

The bound on the number of types is elementary and extremely large; it is not a practical enumeration complexity claim. A potential infinite family with fixed n must have r_1→0 along some subsequence, but the present theorem does not rule this out. Accordingly this is a partial resolution of Messerschmidt–Kikianty Conjecture 1.1 in dimension three, not a resolution of the entire conjecture or of Conjecture 2.8.

## 6. References and priority scope

- M. Messerschmidt, E. Kikianty, On Compact Packings of Euclidean Space with Spheres of Finitely Many Sizes, Discrete Comput. Geom. 74 (2025), 719–742, DOI 10.1007/s00454-024-00628-y, arXiv:2305.00758, Conjectures 1.1, 2.8 and Theorem 1.2.
- D. Cooper, I. Rivin, Combinatorial scalar curvature and rigidity of ball packings, Math. Res. Lett. 3 (1996), 51–60, and I. Rivin, An extended correction to Combinatorial Scalar Curvature and Rigidity of Ball Packings, arXiv:math/0302069v2.
- X. Xu, On the global rigidity of sphere packings on 3-dimensional manifolds, arXiv:1611.08835v4; Lemmas 3.1, 3.4 and 3.7 (local potential and concave extension), Theorem 4.2 (closed triangulated manifolds).
- T. Fernique, Compact packings of the space with two sizes of spheres, arXiv:1812.03850; Compact packings of space with three sizes of spheres, arXiv:1912.02293.
- A. van Oosterom, J. Strackee, The solid angle of a plane triangle, IEEE Trans. Biomed. Eng. 30(2) (1983), 125–126, DOI 10.1109/TBME.1983.325207.

The exact local Hessian and finite-manifold global rigidity are essential antecedents, not new claims. The new mechanism is the extension to a complete infinite Euclidean mesh with finitely many radius values using a cutoff and finite-label relative isoperimetry, and its application to unconditional star-count uniqueness, algebraicity and finiteness away from the degenerating boundary of the radius domain. The proof neither presumes a maximum principle for Cooper–Rivin curvature nor assumes all projected contact links arise from convex inscribed polytopes.
