# A strict Gaussian multi-bubble profile drop from the plane to three dimensions

## 1. Statement

Write \(\gamma_n\) for the standard Gaussian probability measure on
\(\mathbb R^n\) with density \(w_n=(2\pi)^{-n/2}\exp(-|x|^2/2)\).
For a labeled partition into \(q\) cells use half the sum of the
Gaussian BV perimeters, so each interface is counted once with density
\(w_n\). For \(v_i>0,\ \sum_{i=1}^qv_i=1\), let \(I_n(v)\) be the
minimum at Gaussian masses \(v=(v_1,\ldots,v_q)\). As usual, cells are
taken modulo null sets and need not be connected a priori. Existence
also follows directly by BV compactness on balls, a diagonal subsequence
and Gaussian tightness. Parallel strips give a finite upper bound.

**Theorem.** For every \(q\ge4\) and every such \(v\),
\[
                            I_3(v)<I_2(v).                          \tag{1}
\]
For \(q=2,3\) these two profiles agree. For \(n\ge3,\ q\ge4\), the
first moments
\[
                   \int_{\Omega_i}x\,d\gamma_n(x),\qquad 1\le i\le q
\]
of every minimizing cluster span a space of dimension at least three.

In particular, for **any** number \(q\ge4\) of positive prescribed
masses in three dimensions, no minimizing cluster admits a single
affine plane bisecting all the cells simultaneously. This rules out a
lossless free-wall doubling of the Gaussian half-space at these masses.
A more general sharp reflection criterion is given in §5.

The inequality \(I_{n+1}\le I_n\) follows from Gaussian products.
The assertions for \(q=2,3\) and strictness for \(q=4\) already
follow from Milman–Neeman [MN], by the dimensions of the optimal
simplicial clusters. The point of (1) is the unbounded range \(q>4\),
where their classification does not apply. We do **not** identify the
minimizers there or assume that all minimizing planar clusters are flat.

The argument is by contradiction. Equality would force an extruded
minimizer to have flat interfaces. We separate its planar cells into
two systems of modifications of one strip partition. A rigid rotation
of just one system creates a small overlap far out in the Gaussian
tail. Giving priority to the better of the two systems saves perimeter
at the scale of the overlap's boundary, whereas restoring exact
volumes costs only at the scale of its mass.

## 2. Flatness under the equality hypothesis

Suppose \(I_3(v)=I_2(v)\). Take a planar minimizer and extrude it in
the last coordinate. This gives a minimizing three-dimensional cluster.
We use [MN, Proposition 8.4]:

> If a Gaussian-stable regular cluster is dimension-deficient then it is flat.

This proposition has **no** bound on the number of labels, unlike
[MN, Theorem 8.2]. Its hypotheses hold here: the product is minimizing,
hence stationary, stable and regular by [MN, §§4–6], and its regular
interface normals are perpendicular to the extrusion direction. Thus
its interface second fundamental forms vanish. The planar minimizer
is itself regular by [MN, Theorems 4.1 and 5.1]; its interfaces extrude
to those of the product, so they are straight. Locally in the plane
there are only regular edges and triple vertices of distinct labels
at \(120^\circ\). Use the open cell representatives.

We detail why the rest of the flat structure needed here holds without
a bound on \(q\).

**Connectedness.** The argument of [MN, §8.4] uses only regularity,
flatness, stationarity and stability at this step. In the plane one
can see it as follows. If a cell is disconnected, temporarily give
one component its own label. The resulting \(q+1\) labels have the
same network and pressure multipliers, duplicating the split
multiplier. No interface has been introduced, since an incident
label occupies a single sector at every vertex. The graph with
positive Gaussian interface weights \(A_{ij}\) of the refined labels
is connected, since any nontrivial union of cells has positive
relative perimeter in the connected ambient space.

Assign constants \(b_i\) to the refined labels. Use normal speeds
\(b_i-b_j\) on interfaces, positive from \(i\) toward \(j\), multiplied
by a smooth cutoff \(\chi_R\), equal to 1 in radius \(R\), zero
outside radius \(2R\), with gradient bounded by \(C/R\).
These are realizable by smooth compactly supported ambient fields:
before multiplication each triple has a single constant velocity
near it, since the three normals in cyclic order sum to zero, as
do the three speeds. Interpolate on the edges, preserving their
normal projections, and extend in disjoint regular edge charts away
from the vertices. Only a finite network in a neighborhood of the
cutoff support is needed.

The refined area derivative is \(L_R b\), the graph Laplacian with
weights \(\int_{\Sigma_{ij}}\chi_R\,w_2\,d\mathcal H^1\), tending to
the Laplacian \(L\) of \(A_{ij}\). Take \(b=b_R\) of zero sum with
\(L_R b_R=e_{q+1}-e_1\), splitting label 1. This is possible for large
\(R\), with \(b_R\to b_*\ne0\), by invertibility on the zero-sum
space. The original mass derivative is zero. The Gaussian constrained
second variation in [MN, Theorem 6.2 and §8.4], for flat edges and
normal speeds \(u_{ij}\), reduces to
\[
 \sum_{i<j}\int_{\Sigma_{ij}}
     (|\partial_\tau u_{ij}|^2-u_{ij}^2)\,w_2\,d\mathcal H^1 .
\]
The curvature junction terms are zero. This is the original index
form, with the same multiplier on both refined parts. For the above
speeds it tends to \(-b_*^\mathsf{T}Lb_*<0\) by finite perimeter and
the cutoff estimates, contradicting stability.

**Convexity and finiteness.** Each open cell is connected. Its closure
is locally convex at every point, including triple vertices where the
sector angle is \(120^\circ\), and therefore convex by the local-to-global
convexity theorem (see also [MN, §8.5]). The open cell is its interior.
Each pair of cells can supply at most one supporting line, by separation
of their disjoint convex interiors. The closure of each cell is the
intersection of the half-planes of its incident edges: these suffice
also at the vertices by the local sectors, and a segment from an
interior point to any point outside first exits through an edge or
vertex. Consequently the diagram consists of finitely many polygons,
allowing unbounded ones.

## 3. A separating row of slopes

We give a planar construction, not an application of the
\(q\le n+1\) classification. Associate to every cell an affine
function \(f_i(X)=a_i\cdot X+b_i\) such that the cell consists of
points where \(f_i\) is strictly maximal. The slopes are distinct and
\[
                a_j-a_i=n_{ij}\quad\text{on each contact},           \tag{2}
\]
where \(n_{ij}\) is the unit normal from \(i\) to \(j\).

Indeed when crossing an edge at \(X_0\) from \(i\) to \(j\), add the
affine function \(n_{ij}\cdot(X-X_0)\); the increment is independent
of the crossing point. The sum around each triple is zero by the
angle condition, evaluating all increments at that vertex.
Thus the increments integrate independently of path: on the plane
minus the finite set of vertices a homotopy changes generic crossings
only by cancelling opposite pairs, and small loops about the vertices
generate its fundamental group. Paths inside each cell cost zero.
The resulting piecewise affine function is continuous and convex:
on a generic line its slope jumps upwards at each interface, and
one can pass to arbitrary lines by a limit. A generic segment from
one cell interior to another crosses at least one edge, so the two
gradients are distinct. Convexity now gives the asserted maximum
representation, including strictness in open cells. If a function
attains the maximum at a point, that point belongs to its closed
cell: interpolate toward a point of strict dominance.

If a whole line is an edge, the adjacent convex polygons have it in
their closures. Every supporting edge must then be parallel to it.
This propagates across adjacent cells: a parallel strip or half-plane
has full lines as boundary, and no triple can interrupt a straight
boundary by the sector angle. Thus this case consists of parallel
strips. Take one interior strip as the baseline, \(s\) the coordinate
normal to the strips and \(t\) the parallel coordinate, with the two
nonempty collections above and below it giving the modifications.

Otherwise the undirected edge directions are a single system of three
directions \(60^\circ\) apart. Indeed any two consecutive sides of a
cell meet at a triple and the boundary of a convex polygon containing
no full line is connected, including for an unbounded polygon.
For the latter fact, rays from an interior point parametrize the
boundary by the circle of directions with the closed recession arc
(or a single direction, or the empty set) removed. Propagate through
the connected cell graph. Hence by (2) the slopes lie in a translate
of the triangular lattice generated by the unit normals.

There is a lattice row with slopes strictly on both sides. To see
this, for each of the three unoriented unit steps use height
perpendicular to it, in multiples of \(\sqrt3/2\). If each of the
three ranges spanned at most one step of height, then every pair of
slopes would have distance at most 1, since some height projection
is at least \(\sqrt3/2\) times the distance. Distinct lattice points
are at distance at least 1, so the slopes would be pairwise equidistant,
impossible for \(q\ge4\) in the plane. Choose a strictly intermediate
row; it is occupied, since the contact graph is connected and no
unit step can skip a row.

Take orthonormal coordinates \((t,s)\) with \(t\) parallel to this
row and subtract one common linear function so that the row has
slope-height zero. Split the labels into the row, the ones above
and the ones below. Write the maxima within the three collections
as \(H(t),U(t,s),V(t,s)\), respectively. The first is the baseline
strip partition: its changes of maximizing label occur at a finite
set of distinct breakpoints \(t_j\), possibly empty. Every row label
has a strict interval since its full cell has interior. For fixed
\(t\), the strictly increasing \(U\) and strictly decreasing \(V\)
give
\[
 \{U>H\}=\{s>a(t)\},\qquad \{V>H\}=\{s<b(t)\}
\]
for finite continuous piecewise affine functions with finitely many
pieces. In fact \(a(t)>b(t)\) everywhere. Otherwise the crossing
\(U=V\) would be at or above \(H\), giving a point shared by closed
cells strictly on opposite sides of the row. Any two cells meeting
in the plane share an edge, even at a triple; (2) rules this out.
In particular
\[
                  \inf_{t\in\mathbb R}(a(t)-b(t))=\delta>0,         \tag{3}
\]
since the difference is affine on both terminal rays.

Thus the planar partition is the baseline modified separately in
two disjoint regions above and below these graphs. At almost every
graph point the interface is between a row cell and a cell one
step away. By (2) its unit normal has absolute \(t\)-component
\(1/2\). In the parallel-strip case take a constant single-label
baseline and the two boundary lines of the chosen strip, so (3)
also holds and this normal component is zero. The modifications in
that case simply reproduce the corresponding original strips.

## 4. A strict saving in the tail

Work in \((t,s,z)\) with standard Gaussian measure \(\gamma=\gamma_3\).
All surface areas in this section use density \(w_3\). Denote the
unchanged extruded baseline by \(\Lambda\) and its interface measure
by \(P_\Lambda\), the sum of Gaussian areas on the planes \(t=t_j\).
Turn just the upper modification through a small positive angle
\(\theta\) in the \((s,z)\)-plane, including all its internal labels.
Use the two regions
\[
 A_\theta=\{s\cos\theta+z\sin\theta>a(t)\},\qquad
 B=\{s<b(t)\},\qquad O=A_\theta\cap B .
\]
Each separate modification, against the unchanged baseline, still
has its original mass and perimeter increments by rotational symmetry.
But now \(O\) is nonempty and open (fix \(t\), choose \(s<b(t)\), and increase
\(z\)), with
\[
           O\subset \{|X|\ge R_\theta\},\quad
           R_\theta=\delta/(2\sin(\theta/2))\longrightarrow\infty ,
                   \qquad X=(t,s,z),                               \tag{4}
\]
since on \(O\) the change in \(s\) exceeds \(\delta\).
In particular \(M=\gamma(O)>0\) tends to zero.

Two competitors retain both modifications outside \(O\); on \(O\)
give priority throughout to either the upper or the lower one.
For either choice the mass error in \(\ell^1\) is at most \(2M\):
summing both separate increments against the baseline would give
the exact masses, and the discarded increment on \(O\) is a
difference of two label vectors.

### 4.1. Exact accounting

Write \(A=A_\theta\), and let
\[
 D_A=\int_{\partial A\cap B}w_3\,d\mathcal H^2,\qquad
 D_B=\int_{\partial B\cap A}w_3\,d\mathcal H^2,\qquad
 D=D_A+D_B=P_\gamma(O).
\]
The graph boundaries meet transversally on their planar pieces
because the first has nonzero \(z\)-normal component and the second
has none. Neither boundary coincides on positive area with a
baseline plane. All exceptional lower-dimensional intersections
can be ignored in area sums.

The perimeter gain of the better competitor, before repairing
the masses, is at least
\[
                         D/2-P_\Lambda(O).                         \tag{5}
\]
Indeed the cost of the original extruded cluster is the baseline
cost, minus \(P_\Lambda(A)+P_\Lambda(B)\), plus the two whole
boundary areas and both systems' internal interface areas inside
their respective regions. This identity follows first at angle
zero and then by rotating the separate upper terms. Giving the lower
modification priority on the overlap,
the subtracted baseline cost must be reduced by \(P_\Lambda(O)\),
the upper boundary on \(B\) disappears, and some upper internal
interfaces may also disappear. The entire lower boundary still
costs one per unit area regardless of its new neighbor. The same
reasoning with priorities reversed gives the other bound, so the
maximum saving is at least \(\max(D_A,D_B)-P_\Lambda(O)\).
This accounting allows an internal seam to coincide with a discarded
baseline seam; they occur in separate terms of the identity.

### 4.2. Charging the baseline planes

There is a constant \(C\) independent of \(\theta\) such that
\[
                            P_\Lambda(O)\le D/4+CM .                \tag{6}
\]
Use a compactly supported, piecewise affine scalar function
\(\psi(t)\) with a jump of \(+1\) at each \(t_j\), absolute value
at most \(1/2\), and no other jumps. For example take disjoint
small intervals around the breakpoints, interpolate from zero to
\(-1/2\) on each left half and from \(1/2\) to zero on the right
half, and set it to zero elsewhere. If there are no breakpoints
take zero. The ordinary derivative off the breakpoints satisfies
\(|\psi'(t)-t\psi(t)|\le C\). Split \(O\) at the planes and integrate
the Gaussian divergence of \(\psi(t)e_t\) on each piece. With
\(\nu\) outward on \(\partial O\) this gives
\[
 P_\Lambda(O)=
  \int_{\partial O}\psi(t)\nu_t w_3\,d\mathcal H^2
   -\int_O(\psi'(t)-t\psi(t))\,d\gamma .
\]
Here \(|\nu_t|\le1/2\) almost everywhere by §3 and the choice of
rotation. This proves (6). These integrals and the next one can
equivalently be taken first in large balls, since the extra sphere
areas times the density tend to zero.

Finally integrate the Gaussian divergence of \(-X/|X|\) on \(O\),
using (4):
\[
 D\ge\int_O(|X|-2/|X|)\,d\gamma
                    \ge(R_\theta-2/R_\theta)M .                    \tag{7}
\]
Combining (5)–(7), the saving divided by \(M\) tends to infinity.

### 4.3. Exact mass repair

Choose a spanning tree of the original positive-interface graph
and disjoint balls about regular interior points of the corresponding
extruded facets, meeting only those two labels in each ball. Take
smaller balls and one compactly supported smooth field in each
giving nonzero normal flux at angle zero. On these fixed smaller
balls, for small \(\theta\) both priority choices have the same
local diagram: a single face with its original labels, unchanged
or smoothly rotated. Indeed an upper face is separated locally from
the lower region by (3), and conversely; an unaffected baseline
face can be sampled away from either graph. The balls may be
shrunk at the outset to ensure these strict separations.

The mass derivative in the \(q-1\) flow parameters is the tree
incidence matrix with nonzero flux factors, invertible onto the
zero-sum subspace at angle zero. The local mass **increments** under
the flows are smooth in angle and parameters, independently of the
tail, by the preceding description. Thus the inverse function
theorem with parameter gives exact correction of either error using
parameters \(O(M)\) with a uniform constant. On the fixed balls the
perimeter changes by at most \(C'M\) by smoothness. For a sufficiently
small positive angle this is strictly less than the saving above,
a contradiction. This proves (1).

## 5. Rank, bisection and free reflection chambers

By [MN, Lemmas 4.14, 4.16 and Corollary 4.15], a Gaussian minimizer
has effective dimension equal to the rank of its mass derivative
under translations. This applies to arbitrary \(q\): the cluster is
Gaussian stable with perimeter-regular cells. Differentiating the
translated Gaussian integral identifies the rows of that derivative
with the negatives of the first moments. Effective dimension at most
two would give a planar partition, possibly after adding a trivial
factor, of the very same cost. For \(n\ge3,\ q\ge4\) this contradicts
\(I_n\le I_3<I_2\), proving the rank assertion.

In \(\mathbb R^3\), a plane bisecting all cells of a minimizer must
bisect the Gaussian measure, hence pass through the origin. Reflect
the cheaper open half onto the other. Its traces match across the
plane so there is no added interface, and its doubled cost is at most
the original, even allowing interface area on the cutting plane.
This gives a minimizing partition preserving each label under that
reflection. All first moments would lie in the plane, a contradiction.

More generally let \(G\) be a finite orthogonal reflection group in
\(\mathbb R^n\), \(n\ge3\), with a fundamental chamber \(Q\) and
common fixed subspace of dimension \(d\le2\). Give \(Q\) normalized
Gaussian density \(|G|w_n\), including in the interface area, with
zero wall charge. Then for \(q\ge2\) and every positive mass vector
of sum one,
\[
 \boxed{\quad I_Q(v)=I_n(v)\ \Longleftrightarrow\ q\le d+1;
            \qquad I_Q(v)>I_n(v)\ \text{otherwise}.\quad}         \tag{8}
\]
Indeed take a minimizer in \(Q\) by the same compactness argument,
using exhaustion in the open chamber (the walls have zero Gaussian
volume). Reflect to the full partition. Traces match across each
open face because neighboring copies are reflections of each other;
intersections of faces have codimension at least two. Local BV
gluing in the polyhedral chambers thus gives an invariant partition
of the same normalized cost and masses, so \(I_Q\ge I_n\).
Equality would force every first moment into the fixed subspace.
For \(q\ge4\) this is impossible by the rank assertion. For \(q=2,3\)
the minimizing simplex uses exactly \(q-1\) dimensions by [MN,
Theorems 1.1–1.2], forcing \(q-1\le d\). Conversely in that range
one can orient its active directions inside the fixed subspace;
restriction to \(Q\) then realizes equality since the full diagram
is labelwise invariant and has no interface area on the mirrors.

## Sources and scope

* [MN] E. Milman and J. Neeman,
  [The Gaussian Double-Bubble and Multi-Bubble Conjectures](https://annals.math.princeton.edu/2022/195-1/p02),
  *Annals of Mathematics* 195 (2022), 89–206.
  Numbering here refers to the [arXiv text](https://arxiv.org/pdf/1805.10961),
  in particular [§4.4](https://arxiv.org/pdf/1805.10961#page=25),
  [Proposition 8.4](https://arxiv.org/pdf/1805.10961#page=47) and
  [§8.4](https://arxiv.org/pdf/1805.10961#page=49).
* E. Milman, [Multi-Bubble Isoperimetric Problems](https://arxiv.org/abs/2510.07078),
  for the broader landscape and the distinction between Gaussian
  and unweighted spherical or Euclidean problems.

A literature screen on December 17, 2026 covered Gaussian profiles,
effective dimension, stable clusters, Gaussian partitions beyond the
simplex range, and recent multi-bubble preprints. Recent work on
unweighted Euclidean and spherical bubbles is not used as a
Gaussian theorem. The strict dimension drop concerns the plane to
three dimensions; neither a general successive-dimension result nor
a proof of planar flatness is asserted. No priority, external peer
review or formal verification is claimed.
