# A near-simplex strict dimension theorem for Gaussian multi-bubbles

## 1. Result

For positive labeled masses \(v=(v_1,\ldots,v_q)\) summing to
one, let \(I_n(v)\) be the least Gaussian perimeter of a partition
of \(\mathbb R^n\) into cells of these masses, counting each
interface once with the standard Gaussian density. Equivalently
we minimize half the sum of the Gaussian BV perimeters. Products
give \(I_{n+1}\le I_n\).

**Theorem.** In every dimension \(n\ge1\),
\[
 \boxed{\qquad n+2\le q\le n+6
      \quad\Longrightarrow\quad I_{n+1}(v)<I_n(v).\qquad}          \tag{1}
\]
For \(2\le q\le n+1\), equality follows from the simplicial
minimizers [MN] (ordinary Gaussian isoperimetry for two cells). Strictness for \(q=n+2\) follows from their
uniqueness in dimension \(n+1\). The point of (1) is to go
past this range **uniformly in the dimension**. No claim is
made here for arbitrary \(q-n\).

The key comparison interpolates a slope diagram with part of an
orthoplex, preserving the affine dependencies of one crosspolytope
face. The Gaussian variables used in the comparison may be numerous,
but the **rank of the score differences** fits the permitted dimension.
No assumption that an \(n\)-dimensional minimizer uses all \(n\)
directions is needed.

For \(2\le n\le6\) use [P, T, D, H]. For \(n=1,\ q\ge3\)
an optimal extrusion of a line partition into the plane would
be a flat minimizing plane partition. Its cells must be connected
and convex by the flat argument [MN, §§8.4–8.5] detailed in
[P, §2]. Thus they are successive strips, with affine slopes
\(0,1,\ldots,q-1\) in order (choose consecutive intercepts
to tie on the interfaces). The cut at slope 1 separates two
nonempty sides with all cross distances at least two, so the
fold of [H, §3] strictly improves the line partition in the
plane, a contradiction.

## 2. Reduction under hypothetical equality

Assume \(n\ge7,\ q\ge n+2\) and \(I_n(v)=I_{n+1}(v)\). Take an
\(n\)-dimensional minimizer, which exists by local BV compactness
and Gaussian tightness. In its effective slope dimension \(d\le n\),
the reduction in [H, §2] gives an optimal affine diagram, with
scores and open cells
\[
 f_i(x)=a_i\cdot x+b_i^0,\qquad
 \Omega_i=\{x:f_i(x)>f_j(x)\ \forall j\ne i\}.
\]
In particular its extrusion into dimension \(d+1\) remains
minimizing. This uses [MN, Proposition 8.4] for a dimension-deficient
Gaussian-stable regular product, not an assumption of flatness for
unrestricted Gaussian minimizers. We have \(d\ge7\), since by [H]
cost in at most six dimensions is at least \(I_6>I_7\ge I_n\).

Write \(Q=\operatorname{conv}\{a_i\}\). Recall the finite
face-to-face subdivision with cells
\[
                 K_x=\operatorname{conv}\{a_i:f_i(x)=\max_j f_j(x)\}.
\]
Faces below include full cells unless called proper. Slopes are
distinct subdivision vertices; edges, precisely the positive-area
contacts, have length one. The stratum with exactly the vertex
labels of a given face maximizing has codimension the face
dimension. All faces through dimension four are regular simplices
by [H, §2].

There must be a regular crosspolytope face \(F\) of some dimension
\(k\ge5\). In fact, if some \((d-2)\)-face is nonsimplicial, choose
a nonsimplicial face of least dimension \(k\). By the congruent
regular-facet classification [B], a \(k\)-polytope with regular
unit simplex facets, \(k\ge5\), is a simplex, crosspolytope or
bipyramid of two regular simplices. The bipyramid is excluded
in any \((k+1)\)-cell containing this face by the equatorial
argument of [H, §4.1]: every \(k\)-facet there has regular
simplex facets by minimality of \(k\). If instead all
\((d-2)\)-faces are simplices, [H, §§4–6] leave only the
eight-dimensional \(4_{21}\)-plus-center alternative, whose
unsubdivided boundary includes regular seven-dimensional
crosspolytopes. This last use of [H] requires no assertion
that the exceptional configuration is minimizing.

We prove a somewhat sharper obstruction for this \(F\):
\[
                  q\le n+k+1\quad\Longrightarrow\quad
             \text{the assumed equality is impossible}.           \tag{2}
\]
In particular \(k\ge5\) will suffice for \(q\le n+6\).

## 3. An orthoplex target and its dimension

Pair up the \(2k\) labels in \(F\) by opposite vertices. Put
\[
 r=q-k,\qquad
 u_i=\pm e_j/\sqrt2\quad\text{on the }j\text{-th pair},
 \qquad 1\le j\le k,
\]
and give each of the \(q-2k\) remaining labels a separate
positive coordinate vector \(e_j/\sqrt2,\ k<j\le r\).
The target points lie in \(\mathbb R^r\); their distances are
one except for the marked opposite pairs at distance \(\sqrt2\).
Those pairs already have distance \(\sqrt2\) among the \(a_i\).

Consider
\[
             c_i(t)=(\sqrt{1-t^2}\,a_i,t u_i),
                         \qquad 0\le t\le1.                       \tag{3}
\]
Both endpoint configurations have the same \(k-1\) independent
affine relations saying that the sums of the two vertices of each
marked pair agree. Hence, for every \(t\), the affine dimension
of (3) is at most
\[
                       q-1-(k-1)=q-k=r.
\]
Equivalently, after subtracting one selected slope the score
differences depend on at most \(r\) independent Gaussian directions.
Thus **the sufficient condition is \(q-k\le n+1\)**, i.e.
\(q\le n+k+1\), including \(q=n+6\) for \(k=5\).
Any diagram built from (3) fits into \(\mathbb R^{n+1}\) under
this condition, with the very same masses and cost: use an
orthogonal basis of the difference space and omit or add independent
product factors. Assume this condition from now on.

Say a subdivision face **matches** if its labeled distances agree
with the distances of the corresponding \(u_i\). This means
Euclidean congruence on that face, including all affine relations.
In particular every simplex matches: it has only unit edges, so
contains no marked pair. Also \(F\) matches. If a face contains
both ends of a marked pair, it contains all of \(F\), since its
intersection with \(F\) contains the center of \(F\).

## 4. A lowest-dimensional mismatch cannot contain \(F\)

This is the geometric part needed to control all shorter
diagonals, not just the ones near a chosen point.

A matching face which contains \(F\) is an orthogonal join
of \(F\) with a simplex of additional apex vertices, in the
following explicit sense. After translation and rotation, its
vertices are the \(k\) marked pairs \(\pm e_j/\sqrt2\) and
one \(e_j/\sqrt2\) for each additional coordinate. We denote it
by \(F*U\), where \(U\) is this set of additional vertices,
possibly empty. For any dimension \(l=k+|U|\) this is a
regular \(l\)-crosspolytope cut by nonnegativity of the
additional coordinates. Its facets either drop an apex from
\(U\) or consist of one signed vertex on each axis of \(F\)
together with all of \(U\). The latter are called lateral and
are regular simplices. Its internal angles between two lateral
facets sharing a ridge, and between a lateral and an apex-dropping
facet, are respectively
\[
 \beta_l=\arccos(2/l-1),\qquad p_l=\arccos(1/\sqrt l)=\beta_l/2 ,
\]
from the sign-vector and coordinate-plane normals. The regular
\(l\)-simplex angle is \(\alpha_l=\arccos(1/l)\).

Let \(L\) be a mismatching face of least dimension \(l+1\),
and suppose it contains \(F\). As \(F\) matches, it is a proper
face of \(L\) and \(l\ge k\ge5\). All facets of \(L\) containing
\(F\) are of type \(F*U\); all the other facets are simplices,
since they match and have no marked pair.

Fix \(M=F*U\) a facet of \(L\). For each choice of signs
\(\sigma\in\{+,-\}^k\) let \(G_\sigma\) be the corresponding
facet of \(F\). Across the ridge \(G_\sigma*U\) of \(L\) the
neighboring facet \(N_\sigma\) is a simplex: no second facet
can contain both \(F\) and \(U\). Denote its additional vertex
by \(x_\sigma\), outside \(M\). We use convex joins here and
identify a face with its vertex set when listing vertices.

If \(\sigma,\tau\) differ in just one sign, the face
\((G_\sigma\cap G_\tau)*U\) has codimension three in \(L\).
The sector of \(M\) there has angle \(\beta_l\), and every
other incident facet is a simplex, as a second facet containing
\(F\) would contain \(M\). The total is strictly below \(2\pi\)
by the convex three-dimensional-section perimeter argument of [H, §4.1]
(the section can have any number of sectors). Since
\(\beta_l+3\alpha_l>2\pi\) for \(l\ge5\), exactly three facets
meet, namely \(M,N_\sigma,N_\tau\). Thus the last two share a
ridge. Their common vertices in \(M\) account only for the
codimension-three face, so \(x_\sigma=x_\tau\). The sign graph
is connected, giving one common \(x\). It is unit distance from
every vertex of \(F\) and \(U\). In the coordinates with center
of \(F\) at zero, this gives
\[
 |x|=1/\sqrt2,\qquad x\perp\operatorname{span}(F\cup U)
\]
by subtracting paired distance equations and then using the
distances to the apexes.

If \(U\ne\varnothing\), fix \(u\in U\), put \(U_0=U\setminus\{u\}\),
and let \(M'\) be the other facet along \(F*U_0\). It is
\(F*(U_0\cup\{y\})\) for some \(y\ne u\). Apply the preceding
argument to \(M'\), getting a common additional vertex \(x'\).
At the codimension-three face \(G_\sigma*U_0\), the two facets
\(M,M'\) supply consecutive sectors of angle \(p_l\) each,
and all remaining sectors are simplicial: any further facet
containing \(F\) would contain the ridge \(F*U_0\).
There are at most two simplicial sectors since
\(2p_l+3\alpha_l=\beta_l+3\alpha_l>2\pi\).

If there are two, these are the lateral neighbors of \(M\)
and \(M'\); they have to share a ridge. Thus
\(\{u,x\}\cap\{y,x'\}\ne\varnothing\). The cases \(u=x'\)
and \(x=y\) would make the ridge obtained by adding \(u\) or
\(y\), respectively, to \(G_\sigma*U_0\) incident with three
facets, impossible. Hence \(x=x'\). But \(u,y\) are perpendicular
to \(x\) and lie in the two-dimensional complement of
\(\operatorname{span}(F\cup U_0)\) in the direction space of
\(L\); they both have norm \(1/\sqrt2\). Thus \(y=-u\),
putting the center of \(F\) on a segment between two vertices
outside \(F\), impossible for a face.

There is therefore just one simplicial sector. Its vertices are
\(G_\sigma,U_0,u,y\), forcing \(y=x\). This works for every
\(u\). All the facets of the full-dimensional polytope
\(F*(U\cup\{x\})\) are now facets of \(L\): the lateral ones
are the \(N_\sigma\), dropping \(x\) gives \(M\), and dropping
any other apex gives the corresponding \(M'\). This includes
the case \(U=\varnothing\) without the last step. Intersecting
their supporting half-spaces gives equality with \(L\), so
\(L\) matches after all. This contradiction proves the claim.

Consequently a lowest-dimensional mismatching \(m\)-face
has no marked pair. Every proper face of it is a unit simplex.
Since \(m\ge5\), [B] leaves just a regular crosspolytope or a
bipyramid over a simplex. In each case **all nonedges have length
strictly greater than one**: \(\sqrt2\) or
\(\sqrt{2(m+1)/m}\), respectively. The target on these labels
consists of independent, mutually orthogonal vectors of norm
\(1/\sqrt2\).

## 5. A mismatch forces strict improvement

Assume for now that some mismatch occurs, with least face
dimension \(m\) as above. Let \(X=(x,Z)\) be standard Gaussian
in \(\mathbb R^d\times\mathbb R^r\), and take the scores
\(c_i(t)\cdot X+b_i\) from (3). Denote masses by \(v_i(t,b)\),
Gaussian interface areas by \(A_{ij}(t,b)\), and put
\[
 \begin{aligned}
 \ell_{ij}&=|a_i-a_j|,\qquad \rho_{ij}=|u_i-u_j|,\\
 d_{ij}(t)&=\sqrt{(1-t^2)\ell_{ij}^2+t^2\rho_{ij}^2},\\
 \Phi(t,b)&=\mathbb E\max_i(c_i(t)\cdot X+b_i)-b\cdot v .
 \end{aligned}
\]
As in [H, §3] the original cost is \(P_0=\Phi(0,b^0)\). At
intercepts \(b\) giving the exact prescribed masses, the cost is
\[
 P(t,b)=\Phi(t,b)+\sum_{i<j}(1-d_{ij}(t)) A_{ij}(t,b).               \tag{4}
\]
At fixed \(b^0\) for small \(t\),
\[
 \partial_t\Phi(t,b^0)=\sum_{i<j} d'_{ij}(t)A_{ij}(t,b^0).         \tag{5}
\]
These are Gaussian integration by parts, as every positive-area
tie has outward normal \((c_j-c_i)/d_{ij}\) from cell \(i\).
All original labels continue to win on open sets for small
changes, so there are no positive-area triple ties.

### 5.1. Exact intercept correction

Fix a gauge by fixing the sum of intercepts. The map of masses
is \(C^1\) near \((0,b^0)\). In detail, the contribution to
the derivative of mass \(i\) from a moving equality
between \(i,j\) is the integral over that seam of
\[
           \frac{(\dot c_i-\dot c_j)\cdot X+\dot b_i-\dot b_j}
                {d_{ij}}
\]
with Gaussian surface density. To justify differentiation,
telescope the change of the product of the winning inequality
indicators, changing one test at a time, and slice normally to
the old equality plane. For parameter increment of size \(h\)
the signed normal width divided by \(h\) is bounded by a constant
times \(1+|Y|\) on the old plane, with \(Y\) its tangential
variable. The other tests converge there away from lower-dimensional
intersections. Three scores cannot agree on an entire equality
plane since that would prevent strict winning by the middle
one. The tangential Gaussian times this linear bound is integrable,
proving the derivative formula. The same Gaussian domination in
continuously moving orthonormal coordinates gives continuity.

In the intercept directions the derivative is therefore a
Laplacian with positive weights \(A_{ij}/d_{ij}\) on the
connected contact graph. It is invertible on the zero-sum
space. By the implicit function theorem there are intercepts
\(b(t)\) giving the desired masses with \(b(0)=b^0\); they
satisfy \(b(t)=b^0+o(t)\) since the mass map at fixed intercepts
is even in \(t\) by reflecting \(Z\). They minimize the convex
function \(\Phi(t,\cdot)\), whose gradient is the mass error.
In particular
\[
                          \Phi(t,b(t))\le\Phi(t,b^0).              \tag{6}
\]

### 5.2. Uniform estimates by coactivity codimension

For a pair define \(F_{ij}=\{x:f_i=f_j=\max_l f_l\}\).
If nonempty, its relative interior has one active set, corresponding
to a subdivision face of dimension \(s=\operatorname{codim}F_{ij}\).
Call the pair changed when \(\ell_{ij}\ne \rho_{ij}\).
A changed pair has either empty \(F_{ij}\) or \(s\ge m\) by
minimality of the mismatch. At \(s=m\) all changed pairs satisfy
\(\ell_{ij}>1=\rho_{ij}\) by §4, since they are nonedges of
lowest mismatching faces. Short pairs \(\ell_{ij}<1\) are
always changed, and so have empty tie or \(s\ge m+1\).

For either \(b=b(t)\) or \(b=b^0\), as \(t\downarrow0\) we have
\[
 A_{ij}(t,b)=O(t^{s-1})\quad(F_{ij}\ne\varnothing),
 \qquad
 A_{ij}(t,b)=O(t^L)\text{ for every fixed }L\quad(F_{ij}=\varnothing).
                                                                    \tag{7}
\]
Indeed condition on \(Z\) and divide the scores by
\(\sqrt{1-t^2}\). This fixes the \(x\)-normals and changes
intercepts by at most \(Ct(1+|Z|)\). The coarea factor for
integration of the \(x\)-slice seams is
\(d_{ij}(t)/(\sqrt{1-t^2}\ell_{ij})\), uniformly bounded.
The polyhedral displacement estimate [D, §4.1] confines a slice
tie to a tube of radius \(Ct(1+|Z|)\) about its old tie:
the distance to a fixed nonempty linear system is bounded by a
constant times maximum positive violation, while an infeasible
system remains infeasible under small offset changes. Projecting
in the parallel moving equality hyperplane onto the \(s-1\)
directions normal to the old tie span within that plane gives
weighted area at most \(C'[t(1+|Z|)]^{s-1}\). Gaussian moments
are finite. For an empty old tie only tails \(|Z|\ge c/t\)
are possible, with bounded slice area. This proves (7).

For every changed pair \(d'_{ij}(t)=O(t)\); the other derivatives
are zero. Thus (5)–(7) imply
\[
                   \Phi(t,b(t))\le P_0+O(t^{m+1}).                \tag{8}
\]
In (4) the total **positive** residual is \(O(t^m)\) by (7).
No global separation assumption on the old noncontacts is
being made.

### 5.3. A strict leading-order seam

Choose a lowest mismatching face \(L\), and one nonedge \(i,j\)
of it. Its tie \(F_{ij}\) has codimension exactly \(m\), because
it includes the stratum dual to \(L\) and the pair is changed.
Take a compact patch of positive \((d-m)\)-measure in that
stratum, a singleton if \(d=m\). All other labels outside
\(L\) are uniformly slack there. The target scores \(u_l\cdot Z\)
on \(L\) use separate orthogonal coordinates. Choose a bounded
open ball of \(Z\)'s on which \(u_i\cdot Z,u_j\cdot Z\) are
both close to one and the other \(L\)-scores close to zero.
The ball has fixed positive Gaussian probability.

On this event take \(x=y+tY\), with \(y\) in the patch and
\(Y\) normal to its affine span, in \(m\) dimensions. Subtract
the common old maximal value and divide the score differences
by \(t\). On bounded \(Y\) the comparisons within \(L\)
are those of \(a_l\cdot Y+u_l\cdot Z\) up to a uniform \(o(1)\)
in the affine coefficients, since \(b(t)-b^0=o(t)\) and
\(\sqrt{1-t^2}=1+O(t^2)\). With a sufficiently small fixed
\(Y\)-ball about zero, and then a sufficiently small \(Z\)-ball
around the prescribed values, the \(i,j\) tie cuts the inner
half of that \(Y\)-ball and beats all other labels there for
small \(t\). Its normal is nonzero, proportional to \(a_i-a_j\)
in the normal space. We thus have a uniform positive
\((m-1)\)-area in the rescaled section. Undoing the scaling
and integrating over the patch and the \(Z\)-ball gives
\[
                         A_{ij}(t,b(t))\ge c\,t^{m-1},\qquad c>0.
\]
The coefficient \(1-d_{ij}(t)\) stays strictly negative and
bounded away from zero. Together with (4), (7) and (8), the
cost is strictly below \(P_0\) for small positive \(t\).
This contradicts equality by the dimension bound in §3.

## 6. When every face matches

Extending \(a_i\mapsto u_i\) affinely on each full cell defines
a continuous piecewise isometry of \(Q\) into \(\mathbb R^r\):
on a common face the affine maps agree at every vertex. Mapping
a segment gives a polygonal path of the same length, so
\(\rho_{ij}\le\ell_{ij}\) for every pair.

If all distances agree, the original slope set is congruent to
the target set. Its convex hull is a cospherical unit-edge
polytope: any nonopposite pair is exposed by the sum of the two
corresponding signed coordinate vectors, and opposite pairs
cannot form edges because their midpoint is the center of the
marked \(k\)-cross. It is not a simplex, so [H, §3] folds it
strictly in dimension \(d+1\le n+1\).

Otherwise some pair has strictly decreased length. It is not a
marked pair and hence is an exposed target edge. Every label
has a strict winning direction at \(t=1\) since the target
points are distinct and cospherical, and so each wins on
an open set for the intercepts \(b^0\). The exposed edge also
has positive Gaussian seam area at \(b^0\): go far along its
exposing direction and adjust by a bounded vector to tie its
two scores exactly. The strict margins against all other labels
give an open facet, persisting for \(t\) close to 1. For
\(0<t<1\) all labels likewise win strictly somewhere by using
the target directions in the extra coordinates. Hence (5)
holds there, with every \(d'_{ij}\le0\) and strict negative
derivative of \(\Phi\) near 1. By continuity
\(\Phi(1,b^0)<P_0\).

Finally minimize \(\Phi(1,b)\) over intercepts. This is attained:
under the gauge \(\max b_i=0\), testing the score with intercept
zero gives \(\Phi(1,b)\ge(\min v_i)\max |b_i|\). The minimum
has the exact masses, and (4) has no positive residual since
all target distances are at least one. This gives strict
improvement in at most \(r\le n+1\) dimensions. The two cases
complete the proof of (2) and (1).

## Sources and limitations

* [MN] E. Milman and J. Neeman, [The Gaussian Double-Bubble and Multi-Bubble Conjectures](https://annals.math.princeton.edu/2022/195-1/p02),
  *Annals of Mathematics* 195 (2022), 89–206; numbering as in
  the [arXiv text](https://arxiv.org/pdf/1805.10961).
* [B] R. Blind, [Konvexe Polytope mit kongruenten regulären (n−1)-Seiten im ℝⁿ](https://doi.org/10.5169/seals-41577),
  *Commentarii Mathematici Helvetici* 54 (1979), 304–308,
  together with the regular-polytope list recorded in [Dutour Sikirić–Myrvold, §1](https://arxiv.org/pdf/0708.3443).
* [P] [A strict Gaussian multi-bubble profile drop from the plane to three dimensions](https://github.com/blakestone-x/math/blob/cd04d82cb01196eb660d1eebad2578b63665110c/Square-Partitions/gaussian-profile-drop-two-to-three-3428/theorem.md).
* [T] [Nonflat Gaussian minimizers in three dimensions and failure of stability under products](https://github.com/blakestone-x/math/blob/5dd5a6a8f28382eca6797134b1c1ea4df0b0b75c/Square-Partitions/nonflat-gaussian-minimizers-in-three-dimensions-3436/theorem.md), Theorem B.
* [D] [A strict Gaussian multi-bubble profile drop from four dimensions to five](https://github.com/blakestone-x/math/blob/8ff2e94b6eaf116d74cf76bf682ff7db2e502055/Square-Partitions/gaussian-profile-drop-four-to-five-3437/theorem.md), in particular the polyhedral displacement estimate in §4.1.
* [H] [Strict Gaussian multi-bubble profile drops in dimensions five and six](https://github.com/blakestone-x/math/blob/62f0d68e55756a74f181d5e8344a35a5e33deb98/Square-Partitions/gaussian-profile-drops-five-to-seven-3445/theorem.md), §§2–6.

The December 17, 2026 literature check considered Gaussian
profiles beyond the simplex range, effective dimension and the
polytope classifications. This is a strict comparison of two
dimensions at fixed prescribed masses, not a shape classification,
a conclusion for unrestricted label counts, a priority claim or
an externally reviewed or formal proof.
