# Strict Gaussian multi-bubble profile drops in dimensions five and six

## 1. Unconditional result

Use standard Gaussian probability \(\gamma_n=w_n\,dx\), where
\(w_n(x)=(2\pi)^{-n/2}\exp(-|x|^2/2)\). For \(q\ge2\) prescribed
labeled masses \(v_i>0,\ \sum_i v_i=1\), let \(I_n(v)\) denote the
minimum of half the sum of the Gaussian BV perimeters, so a common
interface is counted once with weight \(w_n\). No hypotheses on the
shape, number of components or incidence of a competitor are imposed.
Minimizers exist by local BV compactness and tightness. Products give
\(I_{n+1}\le I_n\).

**Theorem.** For \(n=5,6\) and every such \(v\),
\[
 \boxed{\quad
 I_{n+1}(v)<I_n(v)\ \text{if }q\ge n+2,\qquad
 I_{n+1}(v)=I_n(v)\ \text{if }q\le n+1.\quad
 }                                                               \tag{1}
\]
Consequently if \(N\ge7,\ q\ge8\), the first moments of **every**
Gaussian minimizer in \(\mathbb R^N\) span at least seven dimensions.

For \(q\le n+1\) and for \(q=n+2\) this already follows from
the simplicial minimizers in the applicable dimensions in
Milman–Neeman [MN, Theorems 1.1–1.2]: at \(q=n+2\) an optimal
extrusion could not use the required \(n+1\) directions. Our concern
is the unbounded range beyond that classification. We use a
four-face exclusion, a rigidity statement for subdivisions with
regular-simplex ridges, and a Gaussian contraction by folding
the dual slopes. No identification of the optimal shapes in this
unbounded range is claimed.

The higher-dimensional **conditional** statement in §6 is distinct
from (1).

## 2. Affine diagrams and exclusion of nonsimplicial four-faces

Suppose a minimizing partition in dimension \(n\) remains minimizing
on taking its product with an extra line. By [MN, Proposition 8.4],
the dimension-deficient Gaussian-stable regular product is flat,
without a label bound. The original minimizer is then flat. As in
[D, §§2–3], it is a diagram of strict maximizers of
\[
 f_i(x)=a_i\cdot x+b_i.
\]
Indeed [MN, §§8.4–8.6] give connected convex polyhedral cells after
flatness: splitting a disconnected cell gives the destabilizing
approximate inward fields with duplicated multiplier; local convexity
away from codimension at least three gives convexity by [MN,
Proposition 8.7]. One integrates the affine jumps through facets
with gradients the unit interface normals. Their sum vanishes
around each triple, hence around any loop by a transverse disk.
This gives the convex piecewise affine maximum, as detailed in [D].
These steps use no bound \(q\le n+1\). The change in dimension in
this argument only replaces the exceptional null set for convexity
by an \(\mathcal H^{n-2}\)-null set and leaves the transverse disk
disjoint from strata of codimension at least three.

Subtract a common affine term, and restrict to the span of slope
differences, of dimension \(d\). The diagram there is minimizing,
as is its extrusion into dimension \(d+1\), by products and
monotonicity of the profiles. We use coordinates \(x\in\mathbb R^d\)
and write \(Q=\operatorname{conv}\{a_i\}\). It has a face-to-face
subdivision
\[
 K_x=\operatorname{conv}\{a_i:f_i(x)=\max_j f_j(x)\}
\]
by projection of upper faces of the lifted hull of \((a_i,b_i)\).
All slopes occur as distinct subdivision vertices by strict winning.
A \(k\)-face corresponds to an exact co-maximizer stratum of
codimension \(k\), by the rank of its affine equalities.
Subdivision edges are precisely positive-area contacts; they
have length one. By [MN, Theorem 5.1 and §5.1] and [D, §3],
all two- and three-faces are regular unit simplices. Indeed the
exceptional set has Hausdorff dimension at most \(d-4\), and the
triple and tetrahedral types supply every pairwise contact among
their incident labels.

**Four-face lemma.** If \(d\ge4\), every four-face of this
subdivision is a regular unit four-simplex.

We give the extension of [D, §§4–6] to positive-dimensional
co-maximizer strata, including the error estimates. Denote the
set where labels \(i,j\) both maximize by \(F_{ij}\). For a
noncontact this is empty or has dimension at most \(d-4\).
Its relative interior has one exact active set: any linear
inequality tight at a relative interior point is tight throughout.
In particular a noncontact with \(\dim F_{ij}=d-4\) is a nonedge
of a unique four-face \(K\). Conversely any nonedge of \(K\)
is such a pair: it is not an edge elsewhere by face-to-face
incidence, and its tie contains the stratum dual to \(K\).
Write \(F_K\) for the closed dual stratum, and
\[
                  W_K=\int_{F_K}w_d\,d\mathcal H^{d-4}>0.
\]

Tilt the scores by \(t u_i z\), where \(z\) is the extra standard
Gaussian coordinate and \(u\) fixed. For any old cell and contact,
the mass and Gaussian interface area respectively differ from their
original values by \(O(t^2)\). Indeed, conditional on \(z\), the
moving offsets are linear in \(s=tz\), and the signed linear
terms in the slice integrals vanish by symmetry. The estimate
[D, (5)] applies verbatim in dimensions \(d,d-1\): genuine moving
facets have one active inequality at a generic point, by the
two-label and triple laws. Redundant tests cost \(O(s^2)\) by
the polyhedral distance bound in [D, §4.1] and Gaussian projection
onto two normal directions. A moving equality hyperplane is
translated back normally, with area coarea factor
\(\sqrt{1+t^2(u_i-u_j)^2/|a_i-a_j|^2}\). All slice integrals
are uniformly bounded, hence fixed large-\(|s|\) tails are
negligible to every power of \(t\).

For a noncontact with empty tie there is no slice seam for small
\(|s|\), by linear infeasibility. Otherwise the slice seam is in
an \(O(|s|)\)-tube of \(F_{ij}\), by the same distance bound.
For \(\dim F_{ij}\le d-5\) this costs \(O(|s|^4)\) in the
moving \((d-1)\)-plane, projecting normally to the tie's affine
span after the plane translation. Thus those seams have total
area \(O(t^4)\).

For a nonedge of \(K\), decompose space into the tangent directions
of \(F_K\) and their four-dimensional orthogonal complement \(V\).
Write \(x=y+|s|Y\), with \(y\in\operatorname{aff}F_K,\ Y\in V\).
The tests involving the vertices of \(K\) alone give
\[
 S_{ij}^K(u)=\{Y\in V:a_i\cdot Y+u_i=a_j\cdot Y+u_j
                   =\max_{a_k\in K}(a_k\cdot Y+u_k)\}
\]
for \(s>0\), and \(S_{ij}^K(-u)\) for \(s<0\), using vertex
labels in the maximum. These polyhedra are bounded if nonempty:
a nonzero recession direction would extend the original tie
transversely near a relative interior point. For bounded \(Y\)
the remaining tests in \(y\) describe \(F_K\) up to offset changes
\(O(|s|)\). Constant tests there are strictly slack; the others
differ only in strips of width \(O(|s|)\). Their total effect on
weighted tangential volume is \(O(|s|)\), uniformly in \(Y\),
by Gaussian projection. So is the effect of translating the
density by \(|s|Y\). This includes zero-dimensional \(F_K\), where
there are only slack remaining tests. Hence the Gaussian area is
\[
 t^3\sqrt{2/\pi}\, W_K
 \big(\mathcal H^3(S_{ij}^K(u))+\mathcal H^3(S_{ij}^K(-u))\big)
 +O(t^4),\qquad t\downarrow0,                                    \tag{2}
\]
by the orthogonal product measure on the slice tie, scaling its
three normal dimensions and integrating the two Gaussian half
moments of degree three.

As in [D, (6)–(7)], for tilted masses \(m\) and perimeter \(P\)
the fixed functional \(P+b\cdot m\) therefore changes by the sum
of (2) times \(1-|a_i-a_j|\) over these nonedges, up to
\(O(t^4)\). Indeed the maximum-score integral has derivative
\(t\sum_{i<j}(u_i-u_j)^2 A_{ij}/d_{ij}\) for tilted areas
\(A_{ij}\) and slope distances \(d_{ij}\), by Gaussian integration
by parts. To obtain the fixed functional one adds
\(\sum_{i<j}(1-d_{ij})A_{ij}\), canceling the old quadratic
terms to order \(O(t^4)\). The tree of regular contact patches in
[D, §5] corrects masses exactly with smooth flow times \(O(t^2)\);
this costs only \(O(t^4)\) in the fixed functional, since its
first variation on each such tilted plane has factor
\((b_i-b_j)(1-1/d_{ij})=O(t^2)\).

Every four-face has regular tetrahedral facets. By [D, §6] the
sum of these cubic coefficients over the \(q\) individual tilts
\(u=e_r\) is strictly negative at every nonsimplicial four-face
and zero at each simplex. That argument takes place entirely in
\(V\), as the tangent parts of the active slopes agree. It uses
the four-dimensional classification [BB4]: the regular cases
(including the 600-cell) and tetrahedral bipyramid have only
long nonedges, and the icosahedral bipyramid's one short
diagonal is outweighed by the antipodal base pairs. The positive
factor \(W_K\) is common to a given face. Any nonsimplicial
four-face would thus give one globally improving tilt after
exact repair. This proves the lemma.

## 3. A folding obstruction with exact masses

We give an independent comparison for diagrams in any dimension
whose contact distances are one and all pair distances are at
least one. Suppose an affine hyperplane in slope space has slopes
on both open sides and **every** pair across its open sides has
distance strictly greater than one. Then the diagram is strictly
improvable in one extra Gaussian dimension.

Translate the slopes together and use coordinates so that the
cut is \(h=0\). Fix the slopes \((p,h,0)\) with \(h\le0\); for
\(h>0\) replace them by \((p,h\cos t,h\sin t)\). Write the
resulting slopes as \(c_i(t)\). Same-side distances, including
distances to the cut, are unchanged; every cross distance decreases
strictly for \(0<t<\pi\), by the cosine formula. For sufficiently
small positive \(t\) all distances remain at least one.

For any distinct slopes \(c_i\), intercepts \(b_i\) and standard
Gaussian \(X\), put
\[
 \Phi(c,b)=\mathbb E\max_i(c_i\cdot X+b_i)-b\cdot v .
\]
This convex function of \(b\), modulo common constants, attains
a minimum. With \(\max_i b_i=0\), it is at least
\((\min_i v_i)\max_j|b_j|\), by testing the zero-intercept score
in the expectation. Its gradient is \(m-v\) by almost everywhere
uniqueness, so a minimizing choice gives **exact** masses. There
all cells have positive mass, triple ties have zero hypersurface
area, and Gaussian integration by parts gives
\[
 P=\Phi(c,b)+\sum_{i<j}(1-|c_i-c_j|)A_{ij},                       \tag{3}
\]
with \(A_{ij}\) the Gaussian areas. In particular the original
diagram has \(P_0=\Phi(c(0),b^0)\) at its original intercepts.

At the fixed \(b^0\), strict winning persists on open sets for
all labels and all small \(t\), and
\[
 \frac{d}{dt}\Phi(c(t),b^0)=
       \sum_{i<j}\frac{d}{dt}|c_i(t)-c_j(t)|\, A_{ij}(t).          \tag{4}
\]
Indeed differentiating the winning score is dominated by a
constant times \(|X|\). Pair the Gaussian integrals of \(X\)
on the cells with \(c_i'(t)\); their boundary normal terms yield
(4).

For \(0<t\) small a cross seam has positive area. At fixed generic
coordinates tangent to the cut, the two normal arguments \(x\)
and \(x\cos t+z\sin t\) vary independently. The negative and
positive groups each have a score growing to infinity as their
own argument tends respectively to minus and plus infinity.
For generic tangent coordinates each extreme slope level in its
group has a unique best label (parallel-height ties within a
level exclude only finitely many hyperplanes). Match their
maxima at a sufficiently high common value, above every cut
score. This gives a two-way tie strict against all others and
hence an open patch in the tie plane. Thus (4) is strictly
negative. Minimizing in \(b\) can only lower \(\Phi\) further;
the residual terms in (3) are nonpositive. This proves the
strict improvement.

One useful case is when the slopes are exactly the vertices of
a cospherical unit-edge polytope which is not a simplex. All
nonedges are strictly longer than one: with center zero, the
largest scalar product with a fixed vertex among the other
vertices is attained only at neighbors, since a nonmaximal
vertex of a linear functional has an increasing incident edge.
Some vertex has a nonneighbor, since an equidistant set in
dimension \(d\) has at most \(d+1\) points. The hyperplane
through that vertex's neighbors perpendicular to its radius
separates it from all nonneighbors. This supplies the cut.

## 4. The regular-faced hull

The rest of the argument applies when \(d\ge5\) and every
\((d-2)\)-face of the subdivision is a simplex. This extra condition
is **automatic for \(d=5,6\)** by §2. All its simplices are regular
of side one because their edges are.

### 4.1. Excluding bipyramids as proper facets

If \(d=5\), all subdivision facets are regular four-simplices by
the four-face lemma; there is no residual 600-cell or bipyramid.
For \(d\ge6\), put \(k=d-1\). Each subdivision facet is a convex
Euclidean \(k\)-polytope with congruent regular simplex facets.
By [B, BB], for \(k\ge5\) it is a regular simplex, regular
crosspolytope, or bipyramid consisting of two regular \(k\)-simplices
joined along a common facet. We call these types \(A_k,C_k,B_k\).
The internal dihedral angles of \(A_k,C_k\) are respectively
\[
 \alpha_k=\arccos(1/k),\qquad \beta_k=\arccos(2/k-1).
\]
These follow from regular simplex facet normals and from the
sign-vector facet normals of a crosspolytope. The angles of
\(B_k\) are \(\alpha_k\) and \(2\alpha_k\), the latter at
equatorial ridges.

Suppose \(B_k\) is a facet of a full cell. At one of its equatorial
ridges \(H\) (a codimension-three face of the full cell) the
incident facet angles sum to less than \(2\pi\). Indeed a normal
three-dimensional section gives a pointed convex polyhedral cone;
its angular perimeter on the unit sphere is strictly less than
\(2\pi\), by spherical polarity (the polar polygon has positive
area equal to \(2\pi\) minus that perimeter). At least three
facets occur there. For \(k\ge5\),
\[
                5\alpha_k>2\pi,\qquad 3\alpha_k+\beta_k>2\pi .
\]
The first follows by \(\cos(2\pi/5)>1/5\); the second compares
\(2/k-1\) with \(4/k^3-3/k=\cos(2\pi-3\alpha_k)\), using
\(k^3-5k^2+4>0\). Thus, besides \(2\alpha_k\), exactly two
sectors occur, both \(\alpha_k\).

Let the base of \(B_k\) have vertices \(u_1,\ldots,u_k\),
center zero, radius \(r=\sqrt{(k-1)/(2k)}\); the apices are
\(\pm h e\) normal to the base with \(h^2=1-r^2\).
Take \(H\) opposite \(u_1\) in the base. The two other incident
facets meet along a regular simplex ridge \(H*x\), where the
star means convex join and \(x\) is one additional vertex.
Each of those sectors is in a regular \(k\)-simplex, even if
it is the single-half sector of another bipyramid. Therefore
\(x\) is unit distance from both apices and from
\(u_2,\ldots,u_k\). Subtracting the apex equations gives
\(x\cdot e=0\) and \(|x|^2=r^2\). The remaining equations give
\(x\cdot u_j=u_1\cdot u_j\) for \(j\ge2\); these \(k-1\) vectors
span the base directions. Thus the base projection is \(u_1\),
using the whole norm, so \(x=u_1\). But the full base cuts
through the relative interior of \(B_k\) and cannot be a
boundary ridge. This contradiction excludes \(B_k\).

### 4.2. Boundary facets cannot coalesce

Every full cell now has regular facets of types \(A_{d-1}\)
or \(C_{d-1}\). The regular-faced classification [BB, DM] gives,
in dimensions \(d\ge5\), just the following possibilities under
these facet restrictions:
* \(A_d,C_d,B_d\);
* the pyramid \(P_d\) over \(C_{d-1}\) in every dimension under
  consideration, and, only for \(d=5,6,7,8\), the nonregular
  semiregular Gosset polytope \(G_d=(d-4)_{21}\).

The regular cube is excluded by its facets. In dimension five
the second bullet is excluded altogether since it involves a
crosspolytope facet. These uses of the classification concern
convex Euclidean polytopes with regular facets, not merely
combinatorial isomorphism types.

We verify two angle properties in each fixed dimension: every
internal dihedral angle is greater than \(\pi/3\), and no two
available angles sum to \(\pi\). For \(A,C,B\) the angles are
\(\alpha_d,\beta_d,2\alpha_d\) as above. Cutting a unit
crosspolytope through its center along a coordinate hyperplane
gives \(P_d\), with angles \(\beta_d\) and
\(\beta_d/2=\arccos(1/\sqrt d)\). The first property is immediate.
For the second, the only positive cosines are \(1/d\) and,
if present, \(1/\sqrt d\). The absolute values of the negative
cosines \(1-2/d,\ 1-2/d^2\) are both greater than \(1/\sqrt d\)
for \(d\ge5\).

Here is the check including \(G_d\). For edge length one their
squared circumradii \(R^2\) and the quantities
\(-\cos\theta_{UV}\) for possible facet pair types \(U,V\)
are given by the table (it is safe to include even unrealized
pairs).
\[
\begin{array}{c|c|ccc}
 d & R^2 & AA & AC & CC\\ \hline
 6 & 2/3 & 7/8 & \sqrt6/4 & 1/4\\
 7 & 3/4 & 13/14 & 2/\sqrt7 & 1/2\\
 8 & 1 & 31/32 & 5\sqrt2/8 & 3/4
\end{array}                                                       \tag{5}
\]
For the radii see [IMM, §§1.7, 1.11, 1.13–1.14]. Explicitly the
240 vertices of \(G_8\) are unit vectors with product \(1/2\)
on edges. The 56 of \(G_7\) are the neighbors of a fixed vertex
on the hyperplane of product \(1/2\) with that vertex, hence
have squared radius \(3/4\). The 27 of \(G_6\) in the Lorentz
model of [IMM, §1.11] have squared norm one and lie in the
hyperplane of Lorentz product \(-1\) with
\(u=(1,1,1,1,1,1,3)\), whose squared norm is \(-3\). Thus the
Euclidean affine hyperplane has sphere center \(u/3\) and squared
radius \(4/3\) before rescaling. Edge products zero give squared
edge length two, yielding \(2/3\) after rescaling.

For the angles put
\[
 r^2=\frac{d-2}{2(d-1)},\quad
 r_A^2=\frac{d-1}{2d},\quad r_C^2=\frac12,\quad
 t_U=\sqrt{\frac{R^2-r_U^2}{R^2-r^2}} .
\]
The first three numbers are the squared circumradii of the ridge
and two facet types. In a normal section at the ridge center
the two inward normals make angles \(\arccos t_U,\arccos t_V\)
with the direction toward the polytope center, on opposite sides:
the orthogonal projections of the center are the facet centers
in their relative interiors. Hence
\[
           -\cos\theta_{UV}
         = t_Ut_V-\sqrt{(1-t_U^2)(1-t_V^2)},
\]
giving (5). All listed angles are obtuse, and no entry equals
\(1/d\) or \(1/\sqrt d\). This proves both properties.

A facet of \(Q\) inherits a subdivision by boundary facets of
full cells. If there were two pieces, two of them would meet
along a relative interior ridge, by a generic segment in the
facet. In a transverse two-plane the incident full-cell angles
would sum to \(\pi\), impossible by the two properties (one
sector alone is also strictly less than \(\pi\)). Therefore
every facet of \(Q\) is an entire regular boundary facet, with
no subdivision. All boundary subdivision vertices are now
vertices of \(Q\), and **the same classification applies to
\(Q\)** with the same facet restrictions.

### 4.3. Interior vertices and the fold

Each possible \(Q\) fits in a closed ball centered at zero
after translation. For \(A_d\) the squared radius is
\(d/(2(d+1))\), for \(C_d,P_d\) it is \(1/2\); for \(B_d\)
the base center gives squared enclosing radius \((d+1)/(2d)\)
from the apices. For \(G_d\) use (5). Thus all radii are
strictly below one except for \(G_8\), where the radius is one.

A subdivision vertex \(x\) interior to \(Q\) has incident edge
directions positively spanning space: the full cells containing
it cover a neighborhood, and the tangent cone of each is
generated by its edges there. If \(x\ne0\), an edge to \(y\)
with \(x\cdot(y-x)>0\) gives
\[
                       |y|^2>|x|^2+1
\]
since every edge is unit. This is impossible. If \(x=0\), even
a single incident unit edge is impossible for a radius strictly
less than one. Thus no interior vertex occurs except possibly
the center of \(G_8\); slopes are distinct so at most one such
vertex occurs.

Absent that exception the slopes are exactly the vertices of
\(Q\). For \(q>d+1\), if \(Q\) is cospherical the fold of §3
applies, since its hull edges are unsubdivided and unit. This
covers \(C_d,P_d\) and the Gosset cases; \(A_d\) has too few
vertices. For \(B_d\), the base plane separates the two apices,
the only nonedge, of length \(\sqrt{2(d+1)/d}>1\); all other
distances are one, so §3 again applies.

## 5. Completion of (1)

Take \(n=5,6,\ q\ge n+2\) and assume equality of the profiles.
The effective slope dimension in §2 cannot be at most four:
the cost would be at least \(I_4(v)>I_5(v)\ge I_n(v)\) by [D].
Hence \(5\le d\le n\le6\). The simplex-ridge hypothesis of §4
holds by §2, and the exceptional eight-dimensional case cannot
occur. The exact improvement of §3 contradicts optimality of
the extrusion, proving (1).

For \(N\ge7,\ q\ge8\), effective dimension at most six would
give cost at least \(I_6(v)>I_7(v)\ge I_N(v)\). By [MN,
Lemmas 4.14, 4.16 and Corollary 4.15], effective dimension
equals the rank of the translation mass derivative for Gaussian
minimizers, whose rows are the negatives of the first moments.
This proves the stated consequence.

## 6. Conditional higher-dimensional obstruction only

Suppose \(n\ge7,\ q\ge n+2\) and equality \(I_{n+1}=I_n\)
holds. The effective slope dimension \(d\) of any minimizing
diagram obtained in §2 must be at least seven by (1). Its
four-faces are regular simplices. **If in addition every
\((d-2)\)-face of its subdivision is a simplex**, §§3–4 force
\(d=8,\ q=241\), with the slope set, up to rigid motion,
the 240 vertices of \(4_{21}\) (unit-normalized \(E_8\) roots)
and the center. This is only a necessary alternative. We do
not claim this configuration minimizes, nor do we exclude
higher-dimensional subdivisions with nonsimplicial ridges.

## References and scope

* [MN] E. Milman and J. Neeman, [The Gaussian Double-Bubble and Multi-Bubble Conjectures](https://annals.math.princeton.edu/2022/195-1/p02),
  *Annals of Mathematics* 195 (2022), 89–206. Numbering as in
  the [arXiv text](https://arxiv.org/pdf/1805.10961).
* [D] [A strict Gaussian multi-bubble profile drop from four dimensions to five](https://github.com/blakestone-x/math/blob/8ff2e94b6eaf116d74cf76bf682ff7db2e502055/Square-Partitions/gaussian-profile-drop-four-to-five-3437/theorem.md),
  §§2–6 and Theorem (1). The dimensional changes needed here
  are in §2 above.
* [BB4] G. Blind and R. Blind, [Die konvexen Polytope im ℝ⁴, bei denen alle Facetten reguläre Tetraeder sind](https://link.springer.com/article/10.1007/BF01476586),
  *Monatshefte für Mathematik* 89 (1980), 87–93.
* [B] R. Blind, [Konvexe Polytope mit kongruenten regulären (n−1)-Seiten im ℝⁿ](https://doi.org/10.5169/seals-41577),
  *Commentarii Mathematici Helvetici* 54 (1979), 304–308.
* [BB] G. Blind and R. Blind, [Über die Symmetriegruppen von regulärseitigen Polytopen, p. 105](https://gdz.sub.uni-goettingen.de/download/pdf/PPN362162050_0108/PPN362162050_0108.pdf#page=110),
  *Monatshefte für Mathematik* 108 (1989), 103–114, recording the
  regular-faced list for \(d\ge5\); and [The semiregular polytopes](https://doi.org/10.1007/BF02566640),
  *Commentarii Mathematici Helvetici* 66 (1991), 150–154,
  Theorem 1 and §2.
* [DM] M. Dutour Sikirić and W. Myrvold,
  [The special cuts of the 600-cell, §1](https://arxiv.org/pdf/0708.3443#page=1),
  *Beiträge zur Algebra und Geometrie* 49 (2008), 269–275,
  for a consolidated list and notation.
* [IMM] G. Italiano, B. Martelli and M. Migliorini,
  [Hyperbolic manifolds that fibre algebraically up to dimension 8](https://doi.org/10.1017/S1474748022000536),
  *Journal of the Institute of Mathematics of Jussieu* 23 (2024),
  609–646, §§1.7, 1.11, 1.13–1.14, for the Euclidean Gosset data.

The December 17, 2026 literature check covered Gaussian dimension
and regularity, regular-faced classifications and the indicated
Gosset models. The external classification theorems are inputs,
not proofs reproduced here. No claim of priority, formal
verification or external peer review is made.
