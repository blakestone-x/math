# A discrete Gömböc with 17 equal vertex masses

Blake Stone — January 2, 2027

## Abstract

We give an explicit convex polyhedron in three dimensions with 17 vertices, 44 edges and 29 facets, which has exactly one stable and one unstable equilibrium and no saddle equilibria when equal point masses are placed at its vertices. The centroid of this mass distribution is exactly the origin. All coordinates are integers, and the complete convex-hull and equilibrium classification is certified by integer arithmetic. This improves the 21-vertex upper construction of Domokos and Kovács for the mono-monostatic vertex-mass problem. The published lower bound of 11 vertices due to Papp, Regős, Domokos and Bozóki continues to apply, so the exact minimum is now bounded between 11 and 17 by these results. This is a result about equal vertex point masses, not uniform three-dimensional volume density.

## 1. Exact witness

A polyhedral 0-skeleton, in the terminology of Domokos and Kovács [DK, Definitions 1–2], is a convex full-dimensional polyhedron with equal point masses at its vertices. Its mechanical center of mass is therefore the mean of its vertex coordinates, not its volume centroid.

Translate that center to the origin. A boundary point \(q\) is an equilibrium if the plane through \(q\) perpendicular to \(q\) is supporting, equivalently
\[
                        q\cdot(v-q)\le0
               \quad\text{for every vertex }v.               \tag{1}
\]
It is nondegenerate when the supporting plane in (1) contacts exactly the face whose relative interior contains \(q\). Nondegenerate equilibria in the relative interiors of facets, edges and vertices are termed stable, saddle-type and unstable, respectively. A polyhedron with \(S=U=1\), with no other equilibria, is mono-monostatic.

**Theorem.** There exists a convex polyhedral 0-skeleton with
\[
                (V,E,F)=(17,44,29),\qquad (S,H,U)=(1,0,1).
\]
All equilibrium points are nondegenerate. The coordinates and exact arithmetic certificate are given below.

Let the top vertex be
\[
                              p_0=(0,0,1000000).
\]
For each of the four base vectors in the following table, take its four-point orbit under quarter turns about the vertical axis:
\[
 (x,y,z),\quad(-y,x,z),\quad(-x,-y,z),\quad(y,-x,z).
\]
Number the points of these orbits in the displayed order, first the four points of ring 1, then ring 2, and so on.
\[
\begin{array}{c|rrr}
\text{Ring}&x&y&z\\ \hline
1&348100&0&141592\\
2&269356&-60605&-78130\\
3&200905&-56006&-137719\\
4&94813&-6966&-175743
\end{array}                                                   \tag{2}
\]
The polyhedron is the convex hull of these 17 points, with unit mass placed at each of its vertices. The horizontal coordinate sums vanish by quarter-turn symmetry. The sum of the four ring heights is
\[
           141592-78130-137719-175743=-250000,
\]
so the total vertical coordinate sum is \(1000000+4(-250000)=0\). Once all 17 listed points are shown to be actual extreme vertices, this proves that the point-mass centroid is exactly zero. The four bottom points form a square in the plane of height \(-175743\), and together with the top point already give full dimension.

The certificate shows that every listed point is extreme. The hull has 28 triangular facets and one quadrilateral, which is the bottom square with indices \(13,14,15,16\). It has 44 edges. The stable equilibrium is the point
\[
                                (0,0,-175743)
\]
in the relative interior of that bottom square. The sole unstable equilibrium is \(p_0\). No edge carries an equilibrium.

## 2. Exact hull certificate

For each triple of distinct listed points \(a,b,c\), take the integer cross product
\[
                       N=(b-a)\times(c-a).
\]
Skip the collinear triples. Let \(h=N\cdot a\). The plane \(N\cdot x=h\) is supporting if and only if the integer numbers \(N\cdot p_j-h\) do not have both positive and negative values. If necessary reverse the sign of \(N,h\) so that all these numbers are nonpositive. The vertices of its contact face are exactly the indices where equality holds. Such a supporting plane contains three noncollinear points, so its contact face is a facet. Conversely every facet contains a noncollinear triple of its vertices and is therefore found this way. Deduplicating the contact index sets enumerates all facets exactly.

The included checker runs this enumeration for all \(\binom{17}{3}=680\) triples. It verifies that each outward supporting plane has \(h>0\), that there are exactly 29 distinct contact sets, and that their sizes are 28 threes and one four. The contact set of size four is exactly the bottom ring. In particular zero lies strictly inside the hull: the hull is full-dimensional and all of its facet inequalities are strict at zero.

To verify that no listed point lies merely in a nonvertex part of the hull, for each index \(i\) the checker intersects all facet contact sets containing \(i\) and obtains the singleton \(\{i\}\). The intersection of their exposed faces is exactly the convex hull of the common input indices: equality in each supporting inequality requires a convex combination to use only points attaining that equality. Thus a singleton intersection proves that the listed point is an extreme vertex. This also validates the centroid calculation above.

The edges of a full-dimensional three-polytope are exactly intersections of pairs of distinct facets with a one-dimensional intersection. Here all listed points are extreme, so a pair of facet contact sets having two common vertices gives an edge. Conversely every edge belongs to two facets and is found by their intersection. The checker obtains 44 distinct edges, verifies that every one belongs to exactly two facets, and verifies \(17-44+29=2\). It also checks that no two distinct contact sets have more than two common vertices.

## 3. Exact equilibrium classification

We classify (1) on the relative interior of every face of every dimension less than three. This rules out degeneracies as well as additional nondegenerate equilibria.

### 3.1. Vertices

For a vertex \(a\) the equilibrium test is
\[
                           \max_{v\ne a} a\cdot(v-a)\le0.
\]
A strict negative maximum implies nondegeneracy. A positive maximum excludes even a degenerate equilibrium. The checker finds that the top point is the only listed vertex with strict negative maximum; every other vertex has a strictly positive violation.

### 3.2. Facets

In the relative interior of a facet, the only possible equilibrium is the orthogonal foot of the origin on its plane. The bottom square lies in a horizontal plane, so its foot is the point displayed after (2). That point is the equally weighted mean of the four square vertices, hence in their relative interior. Its supporting plane contacts exactly those four vertices by the certified hull enumeration.

For every other facet let \(a,b,c\) be its three vertices and \(N=(b-a)\times(c-a)\). Write \(q\) for its perpendicular foot. The barycentric coordinates of \(q\) in this triangle have the following exact integer numerators over the positive denominator \(\|N\|^2\):
\[
 \bigl((b\times c)\cdot N,\quad
       (c\times a)\cdot N,\quad
       (a\times b)\cdot N\bigr).                               \tag{3}
\]
Indeed the general area numerator for the first coordinate is
\(((b-q)\times(c-q))\cdot N\); the terms involving \(q\) vanish after dotting with \(N\), since \(q\) is parallel to \(N\). The other two coordinates are analogous, and the sum of numerators is \(\|N\|^2\). Reversing triangle orientation changes \(N\) and the cyclic cross products together and leaves the barycentric values unchanged.

The checker evaluates (3) for all 28 triangular facets. In each case at least one numerator is strictly negative; the largest (least negative) of the 28 minima is exactly
\[
                         -8551805976307902500 <0 .
\]
Therefore none of their perpendicular feet lies even in the closed triangle, ruling out all other facet equilibria.

### 3.3. Edges

For an edge \([a,b]\) put \(v=b-a\), \(D=v\cdot v>0\), \(T=-a\cdot v\). Its perpendicular foot is
\[
                                q=a+(T/D)v.
\]
If \(T\le0\) or \(T\ge D\), there is no foot in the relative interior. The checker in fact verifies that no edge has its foot at an endpoint by asserting zero cases of equality.

For the other edges write \(Q=D a+T v\), an integer vector with \(q=Q/D\). The supporting condition (1) holds if and only if
\[
                         Q\cdot(Dp_j-Q)\le0
                         \quad\text{for every vertex }p_j.
\]
This tests the possibility of degenerate as well as nondegenerate support without dividing or rounding. Exactly 28 edges have the foot in the relative interior. For every one, the above inequalities have a strictly positive violation. The minimum, over these 28 edges, of the largest such violation is the positive integer
\[
                    154582960074051718141125625000.
\]
Hence no edge foot is an equilibrium.

Since every boundary point of a convex polyhedron lies in the relative interior of a unique vertex, edge or facet, the three cases exhaust (1). The only two equilibria found have contact sets exactly their minimal faces. This proves both the stated classification and nondegeneracy, without relying on a generic perturbation argument, numerical center-of-mass estimation or dynamical simulation.

## 4. Reproducibility and comparison

The companion file `verify.py` is a standalone Python 3 program using only the standard-library `itertools` and exact unbounded integer arithmetic. It explicitly constructs the 17 points (2), verifies full dimension and zero coordinate sum, exhaustively computes the convex hull through supporting triples, checks all listed points are extreme, enumerates the edges, and verifies the signs in Sections 2–3. No floating arithmetic, numerical convex-hull library or nonlinear optimization package is used for verification. Its exact output is:

~~~text
PASS sum zero; V=17, E=44, F=29, all listed points extreme
PASS S=1 bottom, U=1 root, no edge equilibria or degeneracy
side facet largest minimum barycentric numerator -8551805976307902500
edge interior feet 28 minimum strict support violation 154582960074051718141125625000
edge endpoint feet 0
~~~

The original numerical discovery used a fourfold rotational ring construction with differing horizontal phases between consecutive rings, and nonlinear optimization of parent and facet-foot margins. The displayed rational integer data are rounded from one sufficiently strict candidate, but none of the proof depends on that numerical discovery or on sampling its neighborhoods.

The previously published construction of Domokos and Kovács has 21 vertices and 21 faces [DK]. Our witness decreases the vertex upper bound to 17. It does not improve the separately studied face upper bound, since the present witness has 29 facets. The dimension-free lower bound of 11 vertices for mono-unstable equal-vertex-mass polytopes [PRDB, Corollary 6] still applies, so this witness gives
\[
                11\ \le V_0^\star\ \le 17 .
\]
The exact minimum in three dimensions remains open. In particular we do not claim that 17 is minimal, nor that 16 or fewer vertices are impossible. For homogeneous volume density rather than equal masses at the vertices, the centroid and equilibrium conditions differ, and our calculation does not apply.

## 5. Sources and scope

[DK] G. Domokos and F. Kovács, *Conway’s Spiral and a Discrete Gömböc with 21 Point Masses*, American Mathematical Monthly, DOI [10.1080/00029890.2023.2241336](https://doi.org/10.1080/00029890.2023.2241336); arXiv:2103.13727, [primary PDF](https://arxiv.org/pdf/2103.13727). Definitions 1–2 set out the point-mass 0-skeleton and equilibrium conventions; the explicit 21-vertex, 21-face mono-monostatic three-dimensional construction is credited. In particular this is the source of the previous upper bound and the geometric ring/spiral precedent.

[PRDB] D. Papp, K. Regős, G. Domokos and S. Bozóki, *The smallest mono-unstable convex polyhedron with point masses has 8 faces and 11 vertices*, European Journal of Operational Research 310(2) (2023), 511–517, DOI [10.1016/j.ejor.2023.04.028](https://doi.org/10.1016/j.ejor.2023.04.028); arXiv:2302.04252v2, [primary PDF](https://arxiv.org/pdf/2302.04252v2). Their exact Corollary 6 gives the dimension-free 11-vertex lower bound for the broader mono-unstable class, and their three-dimensional 11-vertex examples have two or three stable equilibria rather than the single stable equilibrium targeted here. That theorem and exact priority are fully credited.

The recent homogeneous mono-monostatic polyhedron with 112 faces (Hexagon 2612.01635v1) and related homogeneous-volume-density computations concern a different mass distribution. The weighted-polyhedron existence classification of Almádi–Dawson–Domokos–Regős, arXiv:2304.06984, allows general weightings rather than equal masses at all vertices. Neither is a witness for the present equal point-mass problem.

Current direct searches found no matching earlier three-dimensional equal-vertex-mass mono-monostatic witness with fewer than 21 vertices; the previous exact primary construction and lower bound are explicitly credited. Final audit and prior receipt: the prior reviewer directly checked the 21-vertex primary construction and the Papp lower bound, found no exact earlier equal-vertex-mass mono-monostatic construction with fewer than 21 vertices in targeted current queries, and found zero relevant exact aliases in live WRS 14,045 / AIRR 5,307 records at 02:03 UTC. The Director's fresh own repository screen at immutable commit 401afdc303430478fbe085541410bbfa01597ff4 also returned zero matching discrete Gömböc, mono-monostatic point-mass or 17-vertex aliases. The prior and discovery reviewers independently reconstructed the full proof and replayed exact BigInt hull and equilibrium computations from the literal coordinates; the discovery reviewer independently tested facet-foot containment by all supporting halfspaces rather than the barycentric numerator formula. Both found V=17, E=44, F=29, sole bottom stable facet, sole top unstable vertex, no edge equilibria or degeneracies, and exact zero centroid. The Director cold audited the entire 13,447-byte mathematical draft and independently ran the exact integer Python program, which passed all checks. The final checker additionally asserts the already observed zero edge-endpoint-foot count, and the author replayed it successfully. No external peer review or Lean formalization is claimed.
