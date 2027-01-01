# A universal gap between the two smallest radii in compact sphere packings of dimension at least three

## Abstract

In every dimension d≥3, every compact sphere packing using at least two and finitely many distinct radii has smallest radius strictly greater than one eleventh of its second-smallest distinct radius. The bound is independent of both the dimension and the total number of radius classes. The proof excludes an isolated microscopic radius class by inspecting the spherical link of each smallest sphere. No such link can have zero or one large neighbor: the exact spherical dihedral angles would give impossible integral angle sums. Elementary triangle comparison then limits the large spheres touching a smallest sphere or any immediate smallest neighbor to just two. All these smallest centers must lie on the intersection sphere determined by the same two large centers, where a radial supporting plane prevents their contact star from surrounding the central vertex. This rules out one degeneration mechanism in the finiteness conjecture of Messerschmidt and Kikianty but not collapse of a group of several comparable small radius classes.

## 1. Source and statement

M. Messerschmidt and E. Kikianty, On Compact Packings of Euclidean Space with Spheres of Finitely Many Sizes, Discrete Comput. Geom. 74 (2025), 719–742, DOI 10.1007/s00454-024-00628-y, arXiv:2305.00758, Conjecture 1.1 asks whether only finitely many normalized radius lists occur for every fixed dimension and fixed number of distinct radii. See https://link.springer.com/article/10.1007/s00454-024-00628-y . Their Theorem 1.2 proves finiteness conditional on a heteroperturbative class of contact links; the radius-ratio bootstrap in Sections 5–6 uses that condition. The planar case is known, as are the two- and three-size cases in dimension three (T. Fernique, arXiv:1812.03850 and 1912.02293). The early planar radius-gap argument of Fernique–Hashemi–Sizova (arXiv:1810.02231v4, Discrete Comput. Geom. 66 (2021), 613–635, DOI 10.1007/s00454-019-00166-y), credited in the source's introduction and Section 6, is a distinct two-dimensional antecedent.

In the source's convention a compact sphere packing consists of disjoint-interior positive-radius balls whose contact hypergraph is precisely the vertex scheme of a homogeneous simplicial d-complex tessellating R^d through its actual center positions. Thus each facet of the center link of a vertex is a nondegenerate spherical (d−1)-simplex, and the full link is a geodesic simplicial tessellation of S^{d−1}. All edges of an actual center simplex are contacts of the corresponding balls.

**Theorem.** For every integer d≥3 and every compact sphere packing in R^d with finitely many distinct positive radii

0<r_1<r_2<...<r_n,  n≥2,

one has r_1/r_2>1/11.

The constant 1/11 is an explicit uniform bound, not claimed sharp. The theorem treats the two smallest *distinct* radius values, with any number of balls of the minimum radius; it is not an assertion about individual multiplicities or all successive radius ratios.

## 2. Contact geometry in the spherical link

Suppose toward contradiction that r_2≥11 r_1. Rescale the packing by 1/r_1, so all smallest balls have radius 1 and every other radius is at least 11. Call these smallest and large balls, respectively.

Fix the center v of any smallest ball. A neighbor in its center star with radius R has center at Euclidean distance 1+R from v. Denote the unit direction of this center relative to v by y. If two neighbors have radii R,S and are tangent to each other, then their unit directions satisfy

y_R·y_S = 1− 2 R S / [(1+R)(1+S)].              (1)

Indeed apply the Euclidean cosine law to the triangle of the three centers, whose lengths are 1+R,1+S,R+S. In particular tangent smallest neighbors have dot product 1/2, while one large neighbor of radius R and a smallest neighbor have dot product t=1/(1+R). Since every simplex of the link corresponds to a mutually tangent center simplex, these inner products give the Gram matrix of its d vertices.

We recall the standard dihedral formula for a nondegenerate spherical simplex whose d unit vertices have positive definite Gram matrix G. For distinct vertex indices i,j, the interior spherical dihedral angle between the two opposite facets is

cos θ_{ij} = −(G^{-1})_{ij}/√[(G^{-1})_{ii}(G^{-1})_{jj}].      (2)

For completeness, the columns of the inverse transpose of the vertex matrix are dual vectors normal to the opposite facet hyperplanes, pointing into the simplex. Their Gram matrix is G^{-1}. The interior dihedral angle is the supplement of the angle between the inward normals, yielding the negative sign. This formula includes d=3, where the dihedral angle of a spherical triangle at the intersection of two sides is its ordinary spherical angle.

The simplex of d smallest neighbors is regular with Gram matrix

G_0=(I_d+11^T)/2,   G_0^{-1}=2(I_d−11^T/(d+1)).

Consequently every dihedral angle of such a link simplex is

α=arccos(1/d).                                     (3)

This lies strictly between 3π/8 and π/2 for every d≥3. Indeed 1/d≤1/3<cos(3π/8); the last inequality follows by squaring cos(3π/8)=√(2−√2)/2 and using √2<14/9. In addition α/π is irrational: if α were a rational multiple of π, 2cos α would be an algebraic integer (the sum of a root of unity and its inverse). But 2cos α=2/d is a rational noninteger for d≥3, contradiction. These facts are exact and require no decimal evaluation.

Now consider a link simplex with exactly one large neighbor of radius R and d−1 smallest neighbors. Put m=d−1 and t=1/(1+R)≤1/12. Ordered with the large neighbor first, its Gram matrix is

G = [ 1       t 1_m^T
      t 1_m   B ],    B=(I_m+1_m 1_m^T)/2.

We require its dihedral angle β between the facet opposite the large vertex and a facet opposite one of its smallest vertices; their common codimension-two face contains no large vertex. Compute B^{-1}=2(I_m−1_m1_m^T/d). The Schur complement is

S=1−2m t²/d>0.

The inverse entries are (G^{-1})_{00}=1/S, (G^{-1})_{0j}=−2t/(dS), and (G^{-1})_{jj}=2m/d+4t²/(d²S) for j among the smallest vertices. Equation (2) therefore gives

cos β = (2t/d) / √[2(d−1)/d − 4(d−2)t²/d].       (4)

This is strictly positive. The squared denominator is greater than one, since d≥3 and t≤1/12 give

2(d−1)/d − 4(d−2)t²/d ≥4/3−4/12²>1.

Thus 0<cos β≤2t/d<1/2. For 0≤x≤1/2 the derivative of arcsin x is at most 2, hence arcsin x≤2x. We obtain the explicit estimate

0<π/2−β=arcsin(cos β)≤4t/d.                     (5)

All these computations depend only on R and d, not on the geometry of other simplices.

## 3. Every minimum-radius sphere has exactly two large neighbors

First show at least two. The link of any smallest center is a full spherical simplicial tessellation of S^{d−1}. In any such tessellation, the sum of the incident interior dihedral angles around a codimension-two face is 2π; one can see this by intersecting a small normal two-dimensional transverse disk with the incident simplices at an interior point of the face. Since d−1≥2, these faces exist.

If there are no large neighbors, every link simplex is regular as in (3). Thus some positive integer k would satisfy kα=2π, contrary to irrationality of α/π.

If there is exactly one large neighbor direction g of radius R, its combinatorial link within the spherical triangulation is a simplicial (d−2)-sphere. Choose a ridge of that link (a face of dimension d−3). It is an all-small codimension-two face F of the original spherical (d−1)-triangulation and lies in exactly two maximal simplices of the link of g, since the latter is a triangulated closed manifold. Equivalently exactly two full-dimensional spherical simplices containing F also contain g. These are the mixed simplices of Section 2, with dihedral angle β at F by (4). Every other incident simplex at F has only smallest vertices and angle α. Thus for some nonnegative integer k the angle sum gives

2β+kα=2π.                                          (6)

Because β<π/2, this implies kα>π. Since α<π/2, necessarily k≥3. Using α>3π/8 yields

kα−π ≥3α−π>π/8.

On the other hand (6) and (5) give

kα−π = 2(π/2−β)≤8t/d≤8/(12d)≤2/9<π/8.

The last inequality follows already from π>3. This is impossible. Therefore a smallest ball cannot have exactly one large neighbor.

Next show there are at most two large neighbors at each smallest center, and the pairs must agree on adjacent smallest balls. We use a convenient general dot-product comparison.

For two large balls of radii R,S≥11 and centers a,b, let p be a reference point different from both centers. Suppose |a−p|≤R+c_1 and |b−p|≤S+c_2 with offsets c_1,c_2∈{1,2}. Put A=R+c_1, B=S+c_2, C=c_1+c_2. Nonoverlap gives |a−b|≥R+S=A+B−C, so the numerator of the cosine law is bounded above by

N=A²+B²−(A+B−C)²=−2AB+2C(A+B)−C².

Hence N/(2AB)=−1+C(1/A+1/B)−C²/(2AB). This expression is strictly decreasing as either R or S increases in the stated range: its derivative in A at fixed B is −C(1−C/(2B))/A²<0, and similarly for B. In each of the cases below its value at R=S=11 is negative; it therefore remains negative for larger R,S. Because the actual numerator is at most N<0 and the actual denominator at most 2AB, the unit-direction comparison is

[(a−p)/|a−p|]·[(b−p)/|b−p|]
 ≤ −1+C(1/A+1/B)−C²/(2AB).                       (7)

This sign check is necessary: replacing a denominator by an upper bound gives an upper bound here precisely because the numerator is negative.

At a smallest center v each of its large neighbors has |a−v|=R+1. Use c_1=c_2=1 in (7); its maximum over R,S≥11 is attained at R=S=11 and equals −196/288<−1/2. Three such directions would have pairwise dot products strictly below −1/2, impossible since the squared norm of their sum is then negative. Combined with the previous part, every smallest ball has exactly two large neighbors.

Now let v,w be two adjacent smallest centers, so |v−w|=2, and let p=(v+w)/2. Each large ball touching either center has distance at most R+2 from p by the triangle inequality. A ball touching both centers has the sharper bound R+1, since the midpoint is at distance √[(R+1)²−1] from that ball's center by the parallelogram identity. These distances are positive since R≥11, and p lies on both smallest-ball boundaries.

If the two pairs of large neighbors of v and w were disjoint, their union would have four members. With c_1=c_2=2 in (7), every pair of their direction vectors at p would have dot product at most −146/338<−1/3. But the squared norm of the sum of four unit vectors is 4 plus twice the sum of their six pair products, which would be negative. If the two pairs shared precisely one member, there would be three vectors. For the shared member use the offset 1, and for each exclusive member the offset 2. The two shared/exclusive pair products in (7) are at most −171/312 each, and the exclusive/exclusive product is at most −146/338. Their sum is strictly less than −3/2, as

2(171/312)+146/338 = 57/52+73/169 = 13429/8788 > 13182/8788 = 3/2.

Again the squared norm of the sum of the three unit vectors would be negative. These two possibilities exhaust the cases of different pairs. Hence the pairs must agree exactly on adjacent smallest centers.

We have proved that every smallest ball has exactly two large neighbors and any adjacent smallest ball has precisely the same two large neighbors. This argument uses only the lower threshold on large radii, not equality of the two large radii or a bound on their number of distinct size classes.

## 4. A common intersection sphere cannot surround a smallest center

Fix v and let a,b be the centers of its two large neighbors, of respective radii R,S≥11. Every immediate smallest neighbor of v touches the same two large balls by Section 3. Thus v and all such smallest neighbors belong to

Σ={x∈R^d: |x−a|=R+1, |x−b|=S+1}.

The centers a,b are distinct by nonoverlap. Subtracting the two squared equations gives an affine hyperplane H perpendicular to the axis line ab. Since Σ is nonempty (contains v), it is either a singleton or a round (d−2)-sphere in H with center o at the intersection of H and the axis ab. This is valid also for unequal large radii, because the affine hyperplane need not bisect ab; its orthogonality and its center o on the axis are the needed properties.

If Σ is a singleton, there can be no immediate smallest neighbor of v. It would then have only two neighbors total, impossible for a full-dimensional simplicial star containing a neighborhood of v in d≥3.

Otherwise write ρ=|v−o|>0 and let n=v−o, a nonzero vector perpendicular to the line ab. For every x∈Σ with x≠v we have

n·(x−v)=n·(x−o)−ρ²<0,

by Cauchy–Schwarz and the equality criterion for two equal-length vectors. For a and b, the vectors a−o and b−o are parallel to the axis and hence orthogonal to n, so

n·(a−v)=n·(b−v)=−ρ²<0.

Every contact neighbor center of v is either one of these two large centers or an immediate smallest neighbor on Σ. Thus all its neighbor centers lie strictly on the same side of the affine hyperplane through v with normal n. Every simplex incident to v is the convex hull of v together with a subset of these neighbors, and is consequently contained in the corresponding closed halfspace.

This is incompatible with the contact tessellation: the closed star of an actual interior vertex v contains an open neighborhood of v. In detail, the packing radii have a positive lower bound, so their mutually separated centers are locally finite, and the finite upper bound on radii bounds edge lengths. Only finitely many tessellation simplices meet a given bounded neighborhood. Those not containing v are closed and avoid v, so some ball about v is disjoint from them; since the complex covers space, this ball lies in the closed star. Such a ball meets both sides of every hyperplane through v. The one-sidedness above is therefore a contradiction.

We have disproved r_2≥11r_1. The theorem follows. □

## 5. Consequences and precise limitations

The argument is uniform in dimension d≥3 and in the number of radius classes. It gives a concrete exclusion region in the space of candidate normalized radius lists, including packings with arbitrarily many size classes. In particular if a sequence with fixed number of classes has smallest radius tending to zero after normalization, then its second-smallest radius must also tend to zero: r_2<11r_1.

The companion theorem on global finite-valued rigidity of three-dimensional compact sphere packings establishes that, for fixed n, only finitely many normalized radius lists occur when the smallest radius is bounded below, and that every attainable radius is algebraic. Combining the results shows that in dimension three a hypothetical infinite family must collapse at least two of its smallest classes simultaneously. This does not exclude such a multi-class degeneration for n≥4, does not assert the full finiteness conjecture, and does not quantify the optimal smallest-to-second-smallest ratio.

The one-large-neighbor dihedral argument fails in dimension d=2 because the link is a circle, a regular link arc has no codimension-two face, and a limiting half-circle can be tiled by equilateral contact arcs. The present statement is limited to d≥3; it does not infer a contradictory bound for planar disk packings.

## References

- M. Messerschmidt, E. Kikianty, On Compact Packings of Euclidean Space with Spheres of Finitely Many Sizes, Discrete Comput. Geom. 74 (2025), 719–742. DOI 10.1007/s00454-024-00628-y; arXiv:2305.00758. Conjecture 1.1; Definition 2.7; Sections 5–6.
- T. Fernique, Compact packings of the space with two sizes of spheres, arXiv:1812.03850; Compact packings of space with three sizes of spheres, arXiv:1912.02293.
- T. Fernique, A. Hashemi, O. Sizova, Compact packings of the plane with three sizes of discs, arXiv:1810.02231v4, Discrete Comput. Geom. 66 (2021), 613–635, DOI 10.1007/s00454-019-00166-y, Lemma 6.1 as cited by Messerschmidt–Kikianty in the introduction and Section 6.
