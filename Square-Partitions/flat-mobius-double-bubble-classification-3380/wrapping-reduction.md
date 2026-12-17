# Compactness and the wrapping-chain reduction on the infinite flat Möbius strip

## Statement

Use the model and notation of [3376]:
\[
 M=\mathbb R^2/\langle (x,y)\mapsto(-x,y+1)\rangle,\qquad
 Z=\mathbb R\times(\mathbb R/2\mathbb Z),\qquad
 \sigma(x,y)=(-x,y+1).
\]
We prescribe finite areas \(0<a\le b\) and count interfaces once for
finite-perimeter partitions into the two finite labels and exterior \(X\).
Write \(P\) for cost, \(p\) for individual perimeter,
\(F\) for the planar optimum, \(c^2=8\pi/3-2\sqrt3\), and
\[
 K=\min\{F(a,b),2+c\sqrt a,4\}.
\]
A section of a set \(E\subset M\) means a half of its full preimage in
\(Z\), complementary there to its reflected translate, without extra
perimeter, in the precise sense of [3376, (1)].

**Reduction theorem.** The minimum is attained. Every minimizer other
than the planar, band-lens and nested-band types of [3376] has the
following properties:

* It has \(P\le K<4\) and is a finite regular network with positive
  pressures of both finite labels relative to \(X\).
* The filled union of the finite labels is a compact Möbius band.
  The exterior is a single annular end. The finite components are
  disks arranged cyclically in alternating order, each with two sides
  against \(X\) and two against its neighbors. A two-cell cycle has
  two distinct interfaces between the two cells.
* There are two or four cells. The center cycle, meaning the abstract
  cycle realized by arcs through the disks and their common sides,
  represents the primitive one-sided class up to sign. The orientation
  cover is a single essential annulus with twice as many cells.

This is the topological and variational part of the Möbius-strip
problem [C, Remark 6.7]. It does not assume the orientation cover of a
minimizer is minimizing among all cylinder clusters.

## 1. Existence and bounded support

The case \(K=4\) is settled by [3376]: then \(a\ge4/c^2\) and the
nested-band classification holds. Assume \(K<4\). By [3376, §5] a
bounded configuration of cost \(K\) exists.

For \(R>0\) use the compact flat Klein bottle \(Q_R\) obtained by the
additional translation \((x,y)\mapsto(x+2R,y)\). Its radial description
is \(0\le x\le R\) with circular coordinate \(y\bmod 2\), identifying
\(y\) with \(y+1\) on each endpoint circle separately. Its area is
\(2R\). Denote the prescribed minimum there by \(P_R\). On this compact
surface the finite-perimeter minimizer exists and is regular by Morgan
[M, §2, in particular Theorem 2.3, modified problem (4), and §2.4].
It is represented by finitely many smooth constant-curvature arcs
meeting three at a time at \(120^\circ\), with three distinct labels
at each vertex. Closed curves without vertices are allowed.

Fix \(R_0>(a+b)/2+2\) large enough that the bounded competitor fits
with room to spare for every \(R\ge R_0\), so \(P_R<4\).
For any cluster of cost \(<4\) on \(Q_R\), the set of radial levels
where the finite union has positive slice length has measure at most
\[
                        (a+b)/2+P/2.
\]
Indeed, a full circle takes area density 2 and a mixed one costs at
least two jumps by slicing the union, whose perimeter is at most \(P\).
In particular choose a pure exterior circle with the same traces on
both sides and cut there. The two pieces extend by exterior to copies
of \(M\); their costs sum to \(P\). One has cost \(<2\). Its finite
union has perimeter \(<2\), so by [3376, §§1–2] admits a section
(the empty union is harmless). The two finite labels inherit sections
with no seam cost. This bounded cluster on \(Z\) can be translated far
out into the cylindrical end of the other piece, preserving all areas
and cost. Hence \(P_R\ge I\), the infimum on \(M\).

Conversely \(P_{R_0}\le P_R\). In a regular minimizer on \(Q_R\) the
closed footprint of the finite union on the radial interval is a finite
union of intervals, since there are finitely many connected cells. Its
length obeys the same measure bound: the projection of the interior of
each finite cell is an interval, and passing to the closure adds only
endpoints. Thus the open exterior gaps have total length greater than
\(R-R_0\). Delete finitely many closed subintervals of those gaps,
away from both cores, of total length \(R-R_0\). Translating the
remaining cylindrical pieces together yields a competitor on \(Q_{R_0}\)
with no new interfaces.

Finally any finite-cost cluster on \(M\) can be approximated in cost
from above by bounded competitors of the same areas. Cut on arbitrarily
distant pure exterior circles, which exist by the same slicing bound;
replace the deleted areas by small disjoint disks farther out, at
additional cost tending to zero. Each bounded competitor fits on all
sufficiently long \(Q_R\). Thus \(P_{R_0}\le I\), and the cut-and-transfer
construction applied to a minimizer on \(Q_{R_0}\) attains \(I\) on \(M\).

Every minimizer on \(M\) is bounded up to null sets. To see this, choose
two smooth compactly supported vector fields giving independent
first variations of the two areas. Such fields exist: any linear
relation holding on all test fields would make the corresponding linear
combination of the two indicators distributionally constant, impossible
for three positive-measure labels. The flows and the inverse function
theorem therefore restore small volume errors at cost at most a constant
times their size (use the smooth Jacobians and the Lipschitz distortion
of perimeter). If there were positive tails at arbitrarily distant pure
cuts beyond these supports, cutting a tail of total area \(\eta\to0\)
would save at least \(\min(4,2\sqrt{\pi\eta})\): the tail union extends
by zero to the circumference-two cylinder, so the slicing and planar
argument of [3376, §2] applies. The restoration costs only \(O(\eta)\),
a contradiction. A bounded minimizer embeds on a sufficiently long
\(Q_R\), where it minimizes since \(P_R\ge I\). This proves the stated
regularity for **every** minimizer. It applies also to any equal-cost
competitor produced by a deformation below.

## 2. The residual topology

By [3376, §§2–4] and \(P\le K<4\), if either finite label has a
complement admitting a section, the cluster is a band lens. If their
union admits a section, it is planar. In the remaining case both
finite labels separately admit sections, and their union does not.

Take the regular representatives. For a finite cell, i.e. a connected
component of a finite label, every loop is null-homotopic in \(M\).
Indeed the selected sheet is constant on each connected component of
the preimage of that cell: there can be no internal interface by the
no-seam property. An odd loop would connect the sheets. A nonzero even
loop would give a winding loop in the chosen sheet of \(Z\), so every
\(y\) would be occupied and the label perimeter at least 4 by slicing.
This is impossible. Thus each cell develops into the plane without
identifications. Its boundary consists of simple closed curves, because
at a regular vertex each label occupies just one sector. Each curve can
be pushed slightly into the cell and is therefore null-homotopic.
It bounds an embedded disk: the Jordan disks in the plane bounded by
the lifted curves are disjoint from their distinct translates (nesting
is impossible for equal areas). A finite cell is consequently a disk
possibly with holes.

We detail the contact argument used to remove such holes and separated
pieces. A disk enclosed by a hole boundary, including all its contents,
can be translated in the developed outer disk of the cell until first
contact with another hole or the outer boundary. Fill the vacated space
by the surrounding label. Until contact the areas and perimeter are
unchanged. At contact an overlapping arc would lower perimeter;
otherwise the meeting creates at least four incident half-arcs,
contradicting regularity. This argument uses the support of the interfaces,
not values assigned to individual contact points. In detail, the regions
converge in measure at first contact and areas persist. The interface
support is contained in the limiting arcs, with multiplicities of
overlapping arcs discarded. At an isolated contact the open subarcs
on each side remain genuine interfaces arbitrarily close to that point.
The same reasoning covers tangencies and contacts at old vertices.
Thus finite cells are disks.

Let \(U\) be the filled union: include the shared interfaces of the
finite labels, and take its closure. It is a compact surface with
piecewise smooth boundary, since at each vertex the two finite sectors
share an edge. It has a component containing a one-sided loop; otherwise
the orientation cover splits over every component and gives a section
by the smooth-sheet argument of [3376, §1], valid unchanged at these
corners. Only one such component is possible: the lift of a simple
one-sided loop separates the ends of \(Z\), and its complement downstairs
is orientable. Any other component has no nonzero even loop either:
choosing a sheet over this orientable component and slicing as above
would force its perimeter to be at least 4. It therefore develops in
the plane. Translate that whole component in the plane toward a lift
of the one-sided component until first contact, allowing contact also
with another component or a distinct deck image of itself. Before
contact it still projects injectively, areas and cost are fixed, and
only a bounded set of translates can intervene in this bounded motion.
First contact is impossible by the preceding argument. Thus \(U\)
is connected.

For clarity, a connected compact subsurface of \(M\) containing a
one-sided loop has one outer essential boundary and possibly disk holes.
Indeed its preimage in \(Z\) is connected, compact and separates the
ends. On compactifying \(Z\) to a sphere by two points, the complementary
components of the lifted subsurface are disks, with the two end disks
exchanged by \(\sigma\). The remaining closed complementary disks
come in pairs (an invariant disk would give a fixed point). Thus \(X\)
consists of one annular end and possibly disk components. Its outer
boundary has a positive number \(N\) of vertices: otherwise a collar on
the finite side would give a nontrivial loop in one finite cell.
There are no vertex-free interface circles elsewhere. A contractible
one would be an isolated disk surrounded by a label, contrary to
connectedness of \(U\) or to the hole exclusion for finite cells, and
an essential one would again give a nontrivial loop in a finite cell.

## 3. Pressures and the high-component bound

Assign pressure 0 to \(X\). There are constant pressures on the two
finite labels such that the signed curvature with label \(i\) on the
left and \(j\) on the right in a local oriented chart is \(p_i-p_j\)
(here subscripts on \(p\) denote pressures). Indeed the independent
area variations of §1 give Lagrange multipliers for stationarity, and
testing in an edge interior gives this identity. The sign is positive
for an arc bowed into the lower-pressure label. On every disk cell,
the integrated signed curvature plus \(\pi/3\) per vertex equals \(2\pi\)
by Gauss–Bonnet. On the outer boundary viewed from \(X\), the sum is 0,
by truncating the annular end with a geodesic. Each boundary has an
even number of vertices because the two neighboring labels alternate.
In particular \(X\) is not of highest pressure, since \(N>0\).

Here is the Wichiramala component bound in this setting (compare [C,
Proposition 3.7]). Fix a highest-pressure label. All its components
are disks with at least one positive-curvature edge, since they border
\(X\), and all other edges have nonnegative curvature. Thus each has
at most four vertices. There are at most two such components.

For the last claim, on each such component prescribe a constant inward
normal speed \(f\), allowed to vary between components, and prescribe
normal speed zero on interfaces not bordering the selected label.
At a vertex the common velocity points along the inward bisector with
signed magnitude \(2f/\sqrt3\), consistent with all three speeds.
Interpolate tangential speeds on each arc between these endpoint
values. This gives a variation by displacing the arcs in flat charts,
linearly in time, with common endpoints. One can use a lift of each
arc and the affine deck identifications at its endpoints. The perturbed
network is embedded for small time and carries the same adjacent labels.

For an edge parametrized by arclength let \(u,v\) be the velocity
components in the left normal and tangent directions, respectively,
and let \(\kappa=p_{\rm left}-p_{\rm right}\). The second derivative
of perimeter minus pressure-weighted area on this edge is
\[
   \int\big((u')^2-\kappa^2u^2\big)\,ds+[\kappa uv]_{\rm start}^{\rm end}.
 \tag{1}
\]
Indeed the length term is \(\int(u'+\kappa v)^2\), while the weighted
area term is
\(\int\kappa[v(u'+\kappa v)-u(v'-\kappa u)]\), by differentiating
the area flux of the moving arc. This formula is independent of the
local orientation. With both incident edges of the chosen cell oriented
out from a vertex there, \(v=f/\sqrt3\) and \(\kappa u\) equals the
nonnegative pressure gap times \(f\). Thus each start contribution
\(-\kappa uv\) is nonpositive; the third edge has \(u=0\).
All \(u\)'s are constant, so the integral terms give strict negativity
whenever any \(f\ne0\).

With three or more components there is a nonzero choice killing both
area derivatives. Correct areas to all orders by the two flows of §1,
with parameters \(O(t^2)\) in the variation time \(t\). Stationarity of
the Lagrangian leaves its second derivative unchanged, contradicting
minimality. This proves the bound without any orientability requirement
on the ambient surface.

## 4. Both finite pressures are positive

Every vertex belongs to the chosen highest-pressure label. There are
thus at most eight vertices in all. Suppose a finite label has pressure
at most 0. It is a lowest-pressure label. Every one of its cells has
nonpositive curvature and has strictly negative curvature against the
highest-pressure label. It needs more than six vertices, hence at least
eight. Thus there is one such octagon, and the highest label consists
of exactly two quadrilaterals.

On the outer boundary from the exterior side, \(N/2\) arcs border the
highest label and the others have nonnegative signed curvature.
Each high-facing arc contributes strictly less than \(2\pi/3\) in
absolute curvature, since the entire corresponding high quadrilateral
has integrated curvature \(2\pi/3\), with other strictly positive edges.
Consequently the negative curvature is strictly insufficient to cancel
the \(N\pi/3\) corner contribution, a contradiction.

Thus \(X\) alone has lowest pressure. Any disk component of \(X\) would
now require at least eight vertices in addition to the positive number
on the outer boundary. Hence none exists. The filled union is a compact
Möbius band: its orientation cover is the annulus between the two end
disks in §2, and the involution exchanges those disks.

## 5. Elimination of leaves

Make a graph with one vertex per finite disk and one edge per interface
arc between the two finite labels. These gluing arcs on any disk are
pairwise disjoint, including their endpoints, because exterior arcs
alternate with them. Thus the filled union deformation retracts to a
realization of this graph (or use the disks and interval gluings to
compute its fundamental group). The graph is connected and unicyclic.
A leaf would be a digon \(D\) meeting a finite neighbor \(Y\) and the
exterior \(X\).

We give the local sliding argument, so that no global translations
or rotations of the Möbius strip are assumed. Develop the two disks
along the common edge into the plane. Write \(p_D,p_Y>0\) for their
pressures. At a common vertex \(q\) let \(n_D,n_Y\) point into the
respective finite cells normally to their exterior arcs, and \(n\)
point into \(D\) normally to the shared edge. The \(120^\circ\)
condition gives \(n_D-n_Y=n\). Thus
\[
   p_Yq+n_Y=(p_Dq+n_D)-((p_D-p_Y)q+n)
\]
has the same value at both endpoints: the first parenthesis is
\(p_D\) times the center of the exterior arc of \(D\), and the second
is constant by the curvature law, including the straight case.
Hence the two exterior arcs of \(Y\) incident to this digon lie on
the same circle, centered at some \(o\). These adjacent arcs are
distinct since \(Y\) cannot itself be a leaf in this connected
unicyclic graph.

Rotate both edges of \(D\) about \(o\) and adjust the two neighboring
arcs along that circle. One shortens by precisely the length gained
by the other, because the two ends run in the same sense along the
oriented circle bounding \(Y\). All other edges remain fixed.
The digon area is unchanged. So is the total finite area: the rotating
exterior arc has zero net normal flux since its endpoints are equally
distant from \(o\) (the flux is up to sign half the difference of their
squared distances), and the adjusted circle arcs move tangentially.
This gives an embedded variation on \(M\) until first collision,
using the lifted arcs and all their deck images. It must end in finite
angle since a shortening adjacent arc runs down to zero unless a
collision occurs earlier. At first collision we get the contradiction
of §2; in particular collapsing one edge between two trivalent vertices
leaves four incident arms unless positive-length overlap already
reduces the cost. A leaf is therefore impossible.

Every graph vertex now has degree two, so there is just the alternating
cycle, with four sides per disk. The high label has at most two
components; hence the cycle has two or four cells. Its generator is
primitive in \(M\), since adding the exterior annular collar does not
change the fundamental group. Lifting doubles the cycle, as asserted.

## References and scope

* [3376] [Double bubbles on the infinite flat Möbius strip: a sharp band threshold and the two outer regimes](https://github.com/blakestone-x/math/blob/5939a4f3303acb9f6304015e9968c2cbcd2015de/Square-Partitions/mobius-double-bubble-band-threshold-3376/theorem.md).
* [M] F. Morgan, [Soap bubbles in R² and in surfaces](https://msp.org/pjm/1994/165-2/pjm-v165-n2-p07-p.pdf),
  Pacific J. Math. 165 (1994), 347–361.
* [C] J. Corneli et al., [The Double Bubble Problem on the Flat Two-Torus](https://arxiv.org/pdf/math/0308262),
  especially §3, §5.2 and Remark 6.7. The component variation and
  digon slide follow the ideas cited and used there.

This reduction does not by itself classify the geometry of the remaining
cycles. No priority, formal verification or external peer review is claimed.
