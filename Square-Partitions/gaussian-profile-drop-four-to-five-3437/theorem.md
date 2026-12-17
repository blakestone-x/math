# A strict Gaussian multi-bubble profile drop from four dimensions to five

## 1. Statement and method

Let \(\gamma_n=w_n\,dx\) be standard Gaussian probability measure on
\(\mathbb R^n\), with \(w_n(x)=(2\pi)^{-n/2}\exp(-|x|^2/2)\).
For a prescribed vector \(v=(v_1,\ldots,v_q)\) of positive masses
summing to one, let \(I_n(v)\) be the minimum of half the sum of the
Gaussian BV perimeters of the labeled cells. Equivalently each interface
is counted once with density \(w_n\). No connectedness, shape or
regularity restriction is imposed on competitors. Existence follows
by BV compactness on balls and Gaussian tightness, with parallel strips
giving a finite upper bound. Products give \(I_{n+1}\le I_n\).

**Theorem.** For all such \(v\),
\[
 \boxed{\qquad I_5(v)<I_4(v)\quad\text{if }q\ge6,
       \qquad I_5(v)=I_4(v)\quad\text{if }2\le q\le5.\qquad}       \tag{1}
\]
For every \(n\ge5,\ q\ge6\), the \(q\) first moments
\(\int_{\Omega_i}x\,d\gamma_n(x)\) of every minimizing partition
span at least five dimensions.

For \(q\le5\) equality follows from the simplicial minimizers of
Milman and Neeman [MN, Theorems 1.1–1.2]. For \(q=6\) a minimizing
four-dimensional partition extruded into five dimensions cannot be
the unique simplicial type there, since the latter uses all five
directions. Thus the point is strictness for **arbitrarily many**
cells, \(q\ge7\). No classification of the optimal shapes in that
range is asserted.

Here is the mechanism. A hypothetically optimal extrusion has flat
interfaces and a dual subdivision of a polytope of slopes. Its low
dimensional faces are simplices. Simplex tilings alone cannot support
enough slopes; some four-cell has to be nonsimplicial. A small tilt
into the fifth direction opens new seams there. After a fixed-multiplier
cancellation and exact volume repair, the leading perimeter change is
cubic, given by the new seam areas weighted by one minus dual length.
An exceptional short diagonal has the wrong sign, but the aggregate
over individual slope tilts has strictly favorable sign even there.

## 2. The affine diagram forced by equality

Suppose \(q\ge7\) and equality holds. Extrude a four-dimensional
minimizer in a fifth coordinate. The product is minimizing, hence
stationary, stable and regular by [MN, §§4–6]. Its interface normals
are perpendicular to the extrusion direction. Proposition 8.4 of
[MN] says that a Gaussian-stable regular cluster which is
dimension-deficient is flat. **This proposition has no restriction on
the number of labels.** Hence the regular interfaces of the original
four-dimensional minimizer are flat as well, by taking the product
of each regular patch. Work henceforth with its open representatives.

We recall why flatness here gives convex polyhedral cells, without
extending the range of [MN, Theorem 8.2] by assumption.

* The connectedness argument in [MN, §8.4] uses only stationarity,
  regularity, flatness and stability. In detail, split a disconnected
  cell, say 1, into two nonempty unions of components, giving one the
  new label \(q+1\). This preserves the network and the index form
  with the multiplier of label 1 duplicated: locally on a regular
  sheet and at a triple or tetrahedral junction a label occupies a
  single sector, and the remaining singularities add no perimeter.
  The refined cluster is stationary and regular, as in that section.
  Its positive-interface graph is connected (any nontrivial subunion
  has positive perimeter), so its Gaussian interface-weight Laplacian
  \(D\) is positive definite on the zero-sum space. For the approximate
  inward fields of [MN, Proposition 7.1 and Lemma 7.8], the map from
  zero-sum coefficients \(c\) to the refined mass derivative tends
  to \(-D\). Choose the coefficients to give exactly
  \(e_{q+1}-e_1\); they converge to \(-D^{-1}(e_{q+1}-e_1)\ne0\).
  Original mass derivatives vanish, while the flat Gaussian index
  form is at most \(-c^{\mathsf T}Dc+o(1)\) by the same lemma and
  [MN, Theorem 6.2], contradicting stability.
* Each connected open cell is locally convex at regular and triple
  boundary points, by flatness and the \(120^\circ\) law; the other
  boundary points have zero \(\mathcal H^2\) measure in four dimensions
  by [MN, Theorem 5.1]. Proposition 8.7 of [MN] gives convexity.
  Every contacting pair of cells has one separating hyperplane,
  since any separator must contain its three-dimensional interface.
  Regular sheets are dense in the boundary. Thus each cell is the
  interior of a polyhedron, cut out by its finitely many supporting
  half-spaces from contacts (cf. [MN, §§8.5–8.6]). Indeed its whole
  boundary lies in those hyperplanes, so a segment from an interior
  point cannot leave the cell while remaining in all the strict
  half-spaces.

A contact below means a positive-area interface. There are affine
functions
\[
 f_i(x)=a_i\cdot x+b_i,\qquad
 \Omega_i=\{x:f_i(x)>f_j(x)\text{ for every }j\ne i\},
 \qquad a_j-a_i=n_{ij}\ \text{on contacts},                       \tag{2}
\]
where \(n_{ij}\) points from \(i\) to \(j\) and has unit length.
For clarity, cross a facet from \(i\) to \(j\) at \(p\), adding the
affine function \(n_{ij}\cdot(x-p)\). This increment is independent
of the crossing point. Around a triple face the three increments
sum to zero by the normal balance [MN, Corollary 5.5], evaluating
their constants at any common point. Around any transverse polygonal
loop the sum is also zero: fill it by a triangulated disk, for
instance a cone from a generic point. Perturb its vertices slightly
in their open cells, preserving the boundary crossings. General
position for the finite polyhedral network makes its edges transverse
away from codimension two, and its triangles avoid codimension at
least three and meet codimension two transversely in finitely many
interior points. In the parameter disk the increments cancel along
each interface arc, leaving only the sums around those triple points.
This proves path independence; use paths inside cells to identify
all points of the same cell.

Integrating the increments gives affine pieces agreeing across
facets and, by the local adjacency of sectors, at all common
boundary points. Their continuous piecewise affine function is
convex: directional slopes jump upwards on every generic line,
and arbitrary segments follow by approximation. It is therefore
the maximum of its pieces. Different cells cannot have the same
affine piece, by the strict slope jump along a generic segment
between them; parallel distinct pieces cannot both be active.
Thus the slopes are distinct. An additional maximizing piece cannot
tie at an interior point of a cell, and a strict winner occupies
an open neighborhood. Every tie for the maximum puts the point
in the closures of all tying cells by interpolation toward their
interiors. This proves (2).

## 3. The slope subdivision and the low-rank alternatives

Let \(Q=\operatorname{conv}\{a_i\}\) and \(d=\dim Q\le4\).
If \(d\le2\) the diagram is a product of a partition in at most
two dimensions with trivial factors, by (2). Its cost is at least
\(I_2(v)>I_3(v)\ge I_4(v)\) by [P], a contradiction.

The polytopes
\[
 K_x=\operatorname{conv}\{a_i:f_i(x)=\max_j f_j(x)\}
\]
give the regular, face-to-face subdivision of \(Q\) obtained by
projecting the upper faces of \(\operatorname{conv}\{(a_i,b_i)\}\).
Indeed the upper height over \(Q\) is the graph of a concave
piecewise affine function, with supporting functionals \((x,1)\)
for its full pieces; if height is affine there is one full piece.
Every face of a piece occurs by changing \(x\) infinitesimally in a
direction exposing that face. Every slope occurs as a vertex since
it is a strict winner somewhere. Conversely every maximizing slope
at \(x\) is a vertex of \(K_x\), by perturbing toward a point
where that slope wins strictly.

For a \(k\)-cell the locus with exactly its vertex labels maximizing
is relatively open of codimension \(k\) in \(\mathbb R^4\): the
equalities have rank \(k\), and the other inequalities are strict.
Consequently all edges are exactly contacts and have length one.
Every two-face is a regular triangle and every three-face is a
regular tetrahedron. In fact [MN, Theorem 5.1 and §5.1] give
respectively three sectors with all three contacts at a triple
point, and four with all six contacts at a tetrahedral point. A
relatively open stratum of dimension \(4-k\), \(k\le3\), cannot be
covered by the residual set of Hausdorff dimension at most zero,
or by other strata of smaller dimension; it has at least \(k+1\)
incident labels, ruling out the lower-codimension types.

If all full cells are simplices, they are regular of side one.
For \(d=3,4\) the internal dihedral angle \(\alpha=\arccos(1/d)\)
satisfies
\[
 3\alpha>\pi,\qquad
 \begin{cases}
    5\alpha<2\pi<6\alpha,&d=3,\\
    4\alpha<2\pi<5\alpha,&d=4.
 \end{cases}
\]
Use \(\cos(2\pi/5)=(\sqrt5-1)/4\in(1/4,1/3)\) and
\(\cos(\pi/3)=1/2\). A ridge (a face of codimension two in the
subdivision) cannot be interior, since its incident angles would
sum to \(2\pi\); at the boundary they sum to at most \(\pi\) by
convexity, so at most two full cells meet there. A simplex with
two distinct facet neighbors would give at least three cells at
the ridge shared by those facets. The facet adjacency graph of
the full cells is connected by generic segments, hence has at
most two vertices. This would give \(q\le d+2\le6\).

This excludes \(d=3\) altogether and forces \(d=4\) with at least
one nonsimplicial four-cell. For any noncontact pair \(\{i,j\}\),
write
\[
 F_{ij}=\{x:f_i(x)=f_j(x)=\max_k f_k(x)\}.
\]
By the simplex property in dimensions at most three, \(F_{ij}\)
is either empty or a single point \(p_K\), dual to a four-cell
\(K\) having \(a_i,a_j\) as nonadjacent vertices. Indeed a
positive-dimensional tie would include a co-maximizer stratum of
positive dimension (there are finitely many), and within such a
simplex every pair is an edge. A nonempty zero-dimensional convex
set is a point. Conversely a nonedge of any four-cell is just
such a pair, by the face-to-face property.

## 4. Single-direction tilts and exact area asymptotics

Fix any \(u=(u_1,\ldots,u_q)\in\mathbb R^q\). In five-dimensional
coordinates \(X=(x,z)\), tilt the diagram by taking the cells of
the maximum of
\[
 f_i(x)+t u_i z=c_i(t)\cdot X+b_i,\qquad c_i(t)=(a_i,t u_i).
\]
Use \(t\downarrow0\), and put
\[
 \ell_{ij}=|a_i-a_j|,\quad
 d_{ij}(t)=|c_i(t)-c_j(t)|=\sqrt{\ell_{ij}^2+t^2(u_i-u_j)^2}.
\]
Write \(m_i(t)\) for masses, \(A_{ij}(t)\) for Gaussian areas of
pair interfaces, and \(P(t)=\sum_{i<j}A_{ij}(t)\). Each cell has
positive mass for small \(t\), by strict winning on an open set.
Ties of three pieces have zero hypersurface area: three affine
pieces agreeing on a hyperplane would make one of them a convex
combination of the other two, contrary to strict winning.

We prove
\[
 \begin{aligned}
 m_i(t)&=v_i+O(t^2),\\
 A_{ij}(t)&=A_{ij}(0)+O(t^2) &&\text{for contacts},\\
 A_{ij}(t)&=O(t^4) &&\text{if }F_{ij}=\varnothing.                 \tag{3}
 \end{aligned}
\]
For a nonedge of \(K\) define
\[
 S^K_{ij}(u)=
 \{Y\in\mathbb R^4:
     a_i\cdot Y+u_i=a_j\cdot Y+u_j
       =\max_{a_k\in K}(a_k\cdot Y+u_k)\},
 \qquad
 B^K_{ij}(u)=\mathcal H^3(S^K_{ij}(u))+\mathcal H^3(S^K_{ij}(-u)).
\]
Here and below the maximum over \(K\) uses its vertex labels. These
sets are bounded (possibly empty), and for such a pair
\[
 A_{ij}(t)=t^3\sqrt{2/\pi}\ w_4(p_K)\,B^K_{ij}(u)+O(t^4).           \tag{4}
\]

### 4.1. Polyhedral displacement estimates

For a fixed nonempty polyhedron \(T=\{Y:NY\le h\}\) the distance
to \(T\) is at most a constant times the largest positive violation
(with zero included). To see this, project \(Y\) onto \(p\in T\).
Then \(Y-p\) lies in the cone of active row normals by the
projection inequality and finite-dimensional separation. Choose
a nonnegative representation with linearly independent normals,
eliminating dependencies until this holds. The sum of the coefficients
is at most \(C|Y-p|\), by the finitely many independent choices.
Taking the scalar product with \(Y-p\) proves the bound. Include
equalities as two inequalities. An infeasible fixed system remains
infeasible for sufficiently small offset changes by the linear
alternative (a nonnegative combination gives \(0\le-c<0\)).

We also use the following elementary first-order estimate. In a
fixed affine \(k\)-plane let \(T_s\) be cut out by finitely many
fixed-normal inequalities with offsets affine in \(s\), with \(T_0\)
full-dimensional in that plane. Suppose no inequality vanishes
identically there at \(s=0\), and each facet of \(T_0\) is supported
by only one tight inequality on its relative interior. With a
Gaussian density \(g\) restricted to the plane, optionally translated
in the ambient space by a vector \(sD\), one has
\[
 \int_{T_s}g(Y+sD)\,d\mathcal H^k(Y)
   = \int_{T_0}g(Y)\,d\mathcal H^k(Y)+sL+O(s^2)                    \tag{5}
\]
for some constant \(L\) independent of the sign of \(s\).

Indeed the facet inequalities alone define \(T_0\). After their
offsets move, omitting each remaining inequality costs only
\(O(s^2)\) in weighted volume: its possibly lost points satisfy the
original facet system and the omitted equality to within
\(O(|s|)\). The fixed equality locus in \(T_0\) is either empty,
in which case there are no such points for small \(s\), or lies
in an affine plane of codimension at least two. The distance
bound above confines the loss to an \(O(|s|)\)-tube about that
plane. A Gaussian gives this tube mass \(O(s^2)\) by orthogonal
projection. For the genuine facets, changes lie in strips of
width \(O(|s|)\). Two strips cost \(O(s^2)\) in overlap when
their hyperplanes are not parallel, and are disjoint for small
\(s\) when the planes are parallel and distinct. On each strip
replace all the other tests by their restrictions to the original
central hyperplane, projecting normally. The discrepancy is again
in such pairwise overlaps, with possibly enlarged constants.
The signed normal integral through the displaced width is \(s\)
times the signed normal speed times the original weighted area of
the facet, plus \(O(s^2)\). The same estimates hold for unbounded
facets: a Gaussian and its first two derivatives under bounded
translations are dominated by a constant times a broader Gaussian.
Consequently the translation of \(g\) itself contributes its
integrated linear derivative on \(T_0\) with \(O(s^2)\) remainder,
since the symmetric difference has broader Gaussian mass
\(O(|s|)\). This proves (5).

### 4.2. Slice integration

Condition on \(z\) and set \(s=tz\). The cells in \(x\) have
scores \(f_i+s u_i\). For a pair interface take the weighted
\(\mathcal H^3\) integral on the moving equality hyperplane in
\(x\), with the other score tests imposed. Integrating it against
\(w_1(z)\,dz\) and multiplying by
\[
                      d_{ij}(t)/\ell_{ij}=1+O(t^2)
\]
gives the full area, by the constant coarea factor of the \(z\)
projection on the tilted hyperplane. Multiple ties are immaterial
by coarea. All slice masses and Gaussian hyperplane integrals are
bounded uniformly, so the portion \(|tz|\ge s_0\) for any fixed
\(s_0>0\) is smaller than any power of \(t\).

For old cells apply (5) with \(k=4\); for old contacts translate
their equality hyperplane normally back to its original position
and use (5) with \(k=3\). There is no identically tight third
score, and on each relative facet the new tying label is unique:
these are respectively a regular sheet and a triple junction
at generic points, by §3. Thus there are no duplicated facet tests,
even if more labels meet in higher codimension. The linear terms
in \(s\) integrate to zero, proving the first two lines of (3).
If \(F_{ij}\) is empty, infeasibility persists for small \(s\),
which proves the third.

For \(F_{ij}=\{p_K\}\), the displacement estimate confines the
slice tie to distance \(O(|s|)\) from \(p_K\). The inactive tests
are strictly slack there. For \(s\ne0\) small the tie is precisely
\[
                 p_K+|s|S^K_{ij}(\operatorname{sign}(s)u).
\]
In fact the active tests give this set by rescaling, and the
homogeneous recession cone of the rescaled tests is \(\{0\}\):
a nonzero vector in it would yield a segment of the original tie
near \(p_K\). Thus both rescaled polyhedra are bounded if nonempty,
and all inactive inequalities do hold for small \(s\). Taylor
expansion of \(w_4\) on this bounded rescaling gives its weighted
three-area as \(|s|^3w_4(p_K)\) times the rescaled three-area,
with error \(O(|s|^4)\). Integrating and using
\(\int_0^\infty z^3w_1(z)\,dz=\sqrt{2/\pi}\) proves (4).

## 5. Cancellation at the old seams and exact mass repair

Use the fixed functional \(J=P+\sum_i b_i m_i\). Define
\[
 M(t)=\int\max_i(c_i(t)\cdot X+b_i)\,d\gamma_5(X).
\]
With outward normal \((c_j-c_i)/d_{ij}\) from cell \(i\), Gaussian
integration by parts gives
\[
 \begin{aligned}
 J(t)&=M(t)+\sum_{i<j}(1-d_{ij}(t))A_{ij}(t),\\
 M'(t)&=t\sum_{i<j}\frac{(u_i-u_j)^2}{d_{ij}(t)}A_{ij}(t).          \tag{6}
 \end{aligned}
\]
Indeed \(\int_{\Omega_i(t)} X\,d\gamma_5=-\int_{\partial\Omega_i(t)}
 n_i w_5\,d\mathcal H^4\); pairing with \(c_i\) and summing gives
\(\sum d_{ij}A_{ij}\). Differentiation of the maximum is valid by
almost everywhere uniqueness and the integrable bound
\(|z|\max_i |u_i|\) on difference quotients. Integrating the resulting
\(u_i z\) by parts gives the second identity. All integrations at
infinity follow by Gaussian decay.

By (3)–(4), only old contacts contribute through third order to
\(M(t)-M(0)\), and that contribution is precisely
\[
 \frac{t^2}{2}\sum_{\text{contacts }i<j}(u_i-u_j)^2 A_{ij}(0)
   +O(t^4).
\]
Since \(d_{ij}(t)=1+t^2(u_i-u_j)^2/2+O(t^4)\) on these contacts,
their terms in the first line of (6) cancel the quadratic term
with \(O(t^4)\) total remainder. In particular no assumption of
unchanged incidence near singular points was made. We obtain
\[
 \begin{aligned}
 J(t)-J(0)&=t^3\sqrt{2/\pi}\,\sum_K w_4(p_K)\,T_K(u)+O(t^4),\\
 T_K(u)&=\sum_{\{i,j\}\text{ nonedge of }K}
                   (1-\ell_{ij}) B^K_{ij}(u),                      \tag{7}
 \end{aligned}
\]
summing over nonsimplicial four-cells.

**Exact correction.** Fix a spanning tree of the old contact graph.
Choose disjoint balls in \(\mathbb R^5\) around regular interior
points of those extruded facets, with only the corresponding two
scores in contention on each closed ball. In each choose a smooth
compactly supported field of nonzero normal flux at \(t=0\). Let
\(\eta\in\mathbb R^{q-1}\) be the flow times. For small \(t,\eta\),
the mass increments under these flows are smooth in \((t,\eta)\),
because locally there is just one smoothly moving plane per ball.
At \(t=\eta=0\) their \(\eta\)-derivative is a tree incidence matrix
with nonzero column factors, invertible onto the zero-sum space.
The parameter inverse function theorem thus corrects (3) to the
masses \(v\) exactly with \(|\eta|=O(t^2)\). Only the increments
need be smooth, not the global mass error as a function of \(t\).

The first derivative of \(J\) for a flow at \(\eta=0\) is the
integral of its normal speed against \(w_5\) on the tilted facet
times
\[
 -X\cdot n_{ij}+b_i-b_j
       =(b_i-b_j)(1-1/d_{ij}(t))=O(t^2).
\]
Here \(X\cdot n_{ij}=(b_i-b_j)/d_{ij}(t)\) by equality of the
scores, and the facet is flat with no boundary in the field support.
Second derivatives in the flow parameters are bounded uniformly by
the same local smoothness. The total repair cost in \(J\) is
\(O(t^2|\eta|+|\eta|^2)=O(t^4)\), **not** an uncontrolled term
of order \(t^2\). After repair the difference in \(J\) from \(J(0)\)
equals precisely the difference in actual perimeter. Thus a
strictly negative cubic coefficient in (7) contradicts minimality.

## 6. The four-dimensional sign

For each nonsimplicial four-cell \(K\) we claim
\[
                            \sum_{r=1}^q T_K(e_r)<0.                \tag{8}
\]
Tilts of labels outside \(K\) have no effect here: all its local
offsets stay zero, and each nonedge tie reduces to a point. We use
the classification of G. Blind and R. Blind [BB] for a **convex,
full-dimensional Euclidean four-polytope all of whose facets are
regular tetrahedra**. The possibilities are regular polytopes and
the two bipyramids with regular tetrahedral or regular icosahedral
base. This applies to \(K\) itself, not just a local complex; §3
gives the required metric hypothesis on every facet, with common
edge length one.

In a regular polytope every nonedge has length strictly greater
than the edge length. Indeed, center its circumsphere at the
origin and fix a vertex \(a\). A different vertex maximizing
\(x\mapsto a\cdot x\) among all other vertices must be adjacent
to \(a\): unless already a global maximum it has an increasing
incident edge, since the tangent cone is generated by its edge
directions. Equal radii convert this to the asserted distance
property. In a regular nonsimplex here there is a nonedge, since
at most five mutually equidistant points exist in four dimensions.
For the bipyramid over the regular unit tetrahedron the sole
nonedge joins the apices, at distance
\(2\sqrt{1-3/8}=\sqrt{5/2}>1\). In these cases all contributions
are nonpositive and some are strictly negative. Indeed for any
nonedge \(i,j\), boost label \(i\) by one. Choose a direction
strictly exposing \(a_j\) in \(K\), and rescale it so that
\((a_j-a_i)\cdot Y=1\). The resulting tie is strict against the
other labels, so its three-area is positive.

For the remaining bipyramid, put its unit-edge icosahedral base
\(I\) at \((v_i,0)\in\mathbb R^3\times\mathbb R\), with apices
\((0,\pm h)\). A common translation of slopes does not affect any
tie. With \(\varphi=(1+\sqrt5)/2\), one may take the \(v_i\)
to be \((0,\pm1,\pm\varphi)/2\) and their cyclic permutations.
Then
\[
 R=|v_i|=\frac{\sqrt{10+2\sqrt5}}4,\qquad
 h=\sqrt{1-R^2}=\frac{\sqrt5-1}4.
\]
The apices have to lie on the orthogonal axis, being unit distance
from every base vertex. All base nonedges have length greater than
one by regularity, but the distance \(2h\) between apices is **less**
than one.

Write \(Y=(y,s)\), \(I^\circ=\{y:v_i\cdot y\le1\ \forall i\}\)
and \(V=|I^\circ|\). Its twelve faces have common area \(L=RV/4\)
by decomposing the polar into pyramids of height \(1/R\).
Calculate the local tie areas in (7) as follows.

* Boosting one apex by one gives the apex pair tie at
  \(s=\mp1/(2h)\) with score \(1/2\), so \(y\in I^\circ/2\) and
  its three-area is \(V/8\). Lowering it by one would give score
  \(-1/2\), impossible against the base. Changing one base score
  alone cannot give a positive-area apex tie: at \(s=0\) the
  other base vertices still include spanning antipodal pairs,
  forcing \(y=0\). Thus the total positive contribution in (8)
  is \(2(1-2h)V/8\).
* For each base vertex boost its score by one and tie it with
  its antipode. The score is \(1/2\) at \(v_i\cdot y=-1/2\).
  The allowed \(y\)'s are the corresponding face of \(I^\circ/2\),
  and \(|s|\le1/(2h)\). Thus the three-area is
  \(L/(4h)=RV/(16h)\). These twelve boosts alone contribute
  \(-12(2R-1)RV/(16h)\). This is a sum over the different
  perturbations, including both boosts for each opposite pair.

The negative magnitude exceeds the positive contribution already
using \(R>9/10\) and \(0<h<1/3\); every omitted term is nonpositive.
This proves (8).

Now sum (7)'s cubic coefficients over \(u=e_r,\ 1\le r\le q\).
Every \(w_4(p_K)>0\) and at least one nonsimplicial \(K\) occurs,
so the sum is strictly negative. One **single** choice \(e_r\)
therefore has negative total coefficient. Applying §5 with this
choice gives an admissible, exactly volume-prescribed improvement
for all sufficiently small \(t>0\), the contradiction proving (1).

## 7. Consequences and scope

By [MN, Lemmas 4.14, 4.16 and Corollary 4.15], Gaussian minimizers
have effective dimension equal to the rank of their mass derivative
under translations. The rows are the negatives of the first
moments. This uses Gaussian stability and perimeter regularity, not
a label bound. For \(n\ge5,\ q\ge6\), effective dimension at most
four would force cost at least \(I_4(v)>I_5(v)\ge I_n(v)\), proving
the rank assertion.

In particular no affine hyperplane bisects all cells of a minimizing
partition in \(\mathbb R^5\) with \(q\ge6\). Such a plane must
bisect the whole Gaussian and hence contain the origin. Doubling
the cheaper open half by reflection preserves the prescribed
masses and costs no more than the original: traces match along the
plane and any original area there only helps. The result would be
a minimizer with all first moments in that plane, a contradiction.

More generally, for a finite orthogonal reflection group in
\(\mathbb R^n,\ n\ge5\), with common fixed subspace of dimension
\(d\le4\), let \(I_C\) be the minimum in a fundamental chamber
with Gaussian density normalized by the group order for both
mass and area, and with zero wall charge. Then
\[
                  I_C(v)=I_n(v)\ \Longleftrightarrow\ q\le d+1,
       \qquad I_C(v)>I_n(v)\ \text{otherwise}.
\]
Indeed a chamber minimizer exists by compactness on interior
exhaustions and tightness, and extends by reflection with matching
traces on open walls and no extra area at codimension-two edges.
This gives a partition with the same cost and masses, hence
\(I_C\ge I_n\). Equality would give a labelwise invariant minimizer,
so the first moments belong to the fixed space. For \(q\ge6\)
this is impossible; for \(q\le5\) the minimizing simplex has rank
\(q-1\) by [MN]. Conversely, if \(q-1\le d\), orient the simplicial
partition inside the fixed directions and restrict to the chamber.
The interfaces carry no area on the mirrors, giving equality.

## Sources

* [MN] E. Milman and J. Neeman,
  [The Gaussian Double-Bubble and Multi-Bubble Conjectures](https://annals.math.princeton.edu/2022/195-1/p02),
  *Annals of Mathematics* 195 (2022), 89–206.
  Numbering refers to the [arXiv text](https://arxiv.org/pdf/1805.10961),
  especially [Theorem 5.1](https://arxiv.org/pdf/1805.10961#page=27),
  [Proposition 8.4](https://arxiv.org/pdf/1805.10961#page=47)
  and [§§8.4–8.6](https://arxiv.org/pdf/1805.10961#page=49).
* [BB] G. Blind and R. Blind,
  [Die konvexen Polytope im ℝ⁴, bei denen alle Facetten reguläre Tetraeder sind](https://link.springer.com/article/10.1007/BF01476586),
  *Monatshefte für Mathematik* 89 (1980), 87–93.
  The classification used in §6 is the one stated in the publisher's
  abstract; its proof is an external input, not reproduced here.
* [P] [A strict Gaussian multi-bubble profile drop from the plane to three dimensions](https://github.com/blakestone-x/math/blob/cd04d82cb01196eb660d1eebad2578b63665110c/Square-Partitions/gaussian-profile-drop-two-to-three-3428/theorem.md),
  Theorem (1), used solely for \(d\le2\) in §3.
* E. Milman, [Multi-Bubble Isoperimetric Problems](https://arxiv.org/abs/2510.07078),
  for context.

A literature screen on December 17, 2026 included Gaussian profiles
and effective dimension beyond the simplex range, regular clusters,
the multi-bubble survey and the tetrahedral-facet classification.
This is a result about successive Gaussian dimensions four and five,
not a general formula for every dimension or an identification of
all minimizing diagrams. No priority, external peer review or
formal verification is claimed.
