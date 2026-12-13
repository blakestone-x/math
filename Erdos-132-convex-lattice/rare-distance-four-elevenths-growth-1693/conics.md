# Aggregate collisions of ordered triple records

Let $P$ consist of $m$ planar test sites, with at most $O(B)$ sites on any line. Suppose that for every planar $v$, all sites on positive-radius circles centered at $v$ containing more than $t$ sites of $P$ each form a set $P_v$ of size $o(m)$, uniformly in $v$. This is used with [the concentration result](concentration.md) and $P$ a fixed positive fraction of its pool.

Each of $m$ distinct owners has an ordered triple of distinct planar anchors, starting at that owner. For a noncollinear triple, discard from its tests $P_v$ for its own circumcenter $v$. Other deletions are allowed. A record is the ordered list of the three distances to a retained test. An ordered shape is determined by the three corresponding inter-anchor distances.

**Lemma.** After these per-owner deletions, the sum over ordered pairs of owners of **different** shapes of the numbers of shared distinct records is
$$
O\big(m^2(B+\sqrt m+t)\big).
\tag{A1}
$$
Only one center per noncollinear owner needs trimming. The result does not assume a pointwise $O(\sqrt m)$ cap on all noncircular conics.

## 1. The quadratic maps of the shapes

Write $\ell_j$ for the three squared distances of a record ($0\le j\le2$), and
$$
\delta=(\ell_1-\ell_0,\ell_2-\ell_0)^T,\qquad \delta_0=0 .
$$
For a collinear triple with anchors translated to $0,u,bu$, $b\ne0,1$, one has
$\delta_2=b\delta_1+b(b-1)|u|^2$. At a noncollinear triple the difference coordinates are affine and invertible in the test, so this condition restricts its test to a line. For two collinear triples, if the two relations agree then $b$ and $|u|$ agree, giving congruence. Otherwise there is at most one common $\delta_1$, again a line restriction. Thus all comparisons involving a collinear triple of a different shape cost $O(B)$ records per pair.

For a noncollinear triple translate its first anchor to zero. Write $A$ for the matrix whose columns are the other two anchors, $G=A^TA$, $g=(G_{11},G_{22})^T$. The positive definite matrix $G$ determines the ordered shape. In coordinates relative to the first anchor the test $z$ has
$$
\delta=g-2A^T z,\qquad \ell_0=F_G(\delta)=
\tfrac14(\delta-g)^T G^{-1}(\delta-g).
$$

**No three of the polynomials $F_G$ for distinct shapes are collinear in their coefficient space.** First, their quadratic parts determine $G$, so the map is injective. For each $j=0,1,2$, the polynomial $F_G(\delta)+\delta_j$ is nonnegative on all of $\mathbb R^2$ and has a unique zero, at the difference coordinates of anchor $j$. Indeed every $\delta$ comes from a unique test and the polynomial is its squared distance to that anchor. In a collinear triple, one polynomial would be a strict convex combination of the other two. Adding $\delta_j$ to all three and evaluating at the middle one's zero forces all three zeros to coincide for each $j$. At such a zero the distance-squared list can be recovered as $(-\delta_j,\delta_1-\delta_j,\delta_2-\delta_j)$, so all the inter-anchor distances agree. This is impossible for distinct shapes.

For a fixed owner of noncollinear shape $G$ and comparison shape $H\ne G$, the test must satisfy
$$
(F_H-F_G)(g-2A^T z)=0.
\tag{A2}
$$
For different $H$ these polynomials are nonproportional by the no-three assertion and the invertible coordinate change. All line or line-pair loci in (A2) cost $O(B)$ per owner pair; empty and singleton loci present no problem.

## 2. A circular comparison uses the circumcenter

For two noncollinear triples in their original coordinates write $a_j,a'_j$ for the anchors. Equality of difference coordinates defines an affine isomorphism $z'=Mz+b$ between the two test planes. For all $j$,
$$
|Mz+b-a'_j|^2-|z-a_j|^2
$$
is the same polynomial in the first test, namely (A2) with its translation understood. The two comparison loci are affine images of one another. If one locus is a positive-radius circle, its polynomial is proportional to the circle equation. Thus $M^T M-I$ is a nonzero scalar multiple of the identity and $M=\mu U$ for an orthogonal $U$, with $\mu>0$, $\mu\ne1$. The image locus is a circle too.

Translate both test planes to their circle centers, so the map becomes $z'=\mu U z$. In these centered coordinates denote the anchors by $p_j,p'_j$ and the first radius by $a>0$. On the entire first circle,
$$
|av-p_j|^2=|\mu aUv-p'_j|^2\quad(|v|=1).
$$
Consequently $p_j=\mu U^T p'_j$ and $a^2+|p_j|^2=\mu^2 a^2+|p'_j|^2$. Since $\mu\ne1$, every $|p_j|=\mu a$. Thus the first circle center is the circumcenter of its own triple, independent of which comparison caused it. The same holds on the second side. All circular comparisons therefore cost at most $t$ common records per pair by the stated deletions. This is the same similarity calculation as in [1664, radii §2](../rare-distance-thirteen-forty-eighths-growth-1664/radii.md), without the need for a single global center.

## 3. Two geometric facts about the remaining conics

Only nondegenerate, noncircular real conics with infinitely many real points remain. We record elementary proofs of the facts needed for them.

* Two nonproportional defining quadratics of such conics have at most four common real points. For a proof, take a real point of the first to the origin and choose coordinates with tangent $y=0$, so the equation is $y=Q(x,y)$ for a homogeneous quadratic $Q$ with $Q(1,0)\ne0$ (otherwise it factors). A projective parametrization covering all affine real points is
$$
[X:Y:Z]=[uv:v^2:Q(u,v)],\qquad [u:v]\in\mathbb{RP}^1 .
$$
Indeed the affine point at the origin is obtained at $v=0$, and for any other affine solution take $[u:v]=[x:y]$. Substituting into a second homogeneous quadratic gives a binary quartic. It cannot vanish identically unless the quadratics are proportional: $uv,v^2,Q(u,v)$ form a basis of the binary quadratics, and their products span the five-dimensional space of binary quartics. Thus the kernel on the six-dimensional space of ternary quadratics has dimension one. A nonzero binary quartic has at most four projective roots.
* Such a conic has at most eight Euclidean isometries preserving it as a set. Its quadratic part has distinct eigenvalues, since a scalar quadratic part gives a circle, singleton, empty set or lower degree. An isometry preserving the conic takes the polynomial to a scalar multiple by the preceding argument. Its orthogonal part thus permutes the two eigendirections, allowing at most eight signed permutations. Two preserving isometries with the same linear part would give a preserving translation. A nontrivial translation supplies infinitely many collinear points on the conic, impossible by restriction to a line.

Here the elementary real conic classification can also be seen by diagonalizing the quadratic part and completing squares: the cases not smooth with infinitely many points are empty, singleton or covered by at most two lines, already counted.

## 4. Separate light and large shape classes

For any collection of the distinct remaining conics with positive integer weights $w_C$, put $W=\sum_C w_C$, $M=\max_C w_C$ and $S=\sum_C w_C |P\cap C|$. Cauchy–Schwarz on the $m$ sites and the four-intersection estimate give
$$
S^2/m \le M S+4W^2,\qquad S\ll m M+\sqrt m\, W .
\tag{A3}
$$
Empty collections contribute zero.

Call a shape light if at most $\sqrt m$ owners have it. For pairs with at least one light shape, use symmetry of the shared-record count to orient the comparison with the light shape as $H$, allowing an overall factor two. For a fixed first owner, the other shapes give distinct conics by (A2). Weight each by its number of owners, at most $\sqrt m$, and use $W\le m$. The conic on the first test plane is independent of how the comparing shape is placed. Each test determines one record. Thus (A3) costs $O(m^{3/2})$ per first owner, or $O(m^{5/2})$ in all.

For the remaining pairs both shapes have more than $\sqrt m$ owners. Fix two such distinct shapes $G,H$ with multiplicities $r_G,r_H$. In a canonical placement of $G$, comparison with $H$ gives one fixed conic. For each owner of shape $G$ move that canonical triple by its unique isometry to the actual triple, allowing reflections. The corresponding test conic is moved by exactly this isometry by the distance formula. The isometries are distinct since the owners are distinct. No moved conic can occur more than eight times by the stabilizer bound. Thus (A3) with $W=r_G$ and $M\le8$ bounds the sum over the first owners by $O(m+\sqrt m\,r_G)=O(\sqrt m\,r_G)$. Multiplying by $r_H$ allows all comparing owners. Summing over the ordered shape pairs gives $O(m^{5/2})$.

The classification into lines, singleton or empty sets, circles and remaining conics is symmetric under exchange of the two noncollinear shapes by the affine comparison and §2. Hence the orientations used in these counts cover all cases. Adding the previously bounded comparisons proves (A1).
