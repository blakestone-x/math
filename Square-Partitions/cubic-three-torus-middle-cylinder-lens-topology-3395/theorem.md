# One small chamber on the cubic three-torus: the middle phase has cylinder-lens topology

## Result

Use the notation of [P] on the unit flat cubic three-torus \(T^3\).
The labeled chambers \(A,B,E\) have volumes \(a,b=1-a-v,v\)
with \(0<a\le b,\ v>0\). Minimize total interface area \(I_v(a)\)
among all finite-perimeter partitions, counting each interface once.
Use the usual regular representatives, up to null sets: open chambers
with boundary the closure of their reduced boundary. By a **middle
minimizer** we mean one that is neither the embedded standard double
bubble of volumes \(a,v\) nor the slab lens with lens volume \(v\).

**Theorem.** For every sufficiently small \(v>0\), every middle
minimizer has the following topology, including at either coexistence
threshold of [P].

* Start with a round solid tube around a shortest closed geodesic.
  In a ball at one point of its wall, flatten the wall in local
  coordinates and insert a single lens across it. The resulting
  labeled partition is homeomorphic, by a homeomorphism of the
  ambient torus, to the minimizer. \(A\) is the tube side and
  \(E\) the lens.
* In particular the \(AE\) and \(BE\) interfaces are two disks and
  the \(AB\) interface a torus with an open disk removed, taking
  closures in each case. They meet along **one** simple closed
  triple curve. There are no other singularities. All three
  chambers are connected.

Moreover along any sequence of middle minimizers with \(v\to0\),
after extraction and choice of centers, the rescaling by \(v^{-1/3}\)
at the small chamber converges locally to the standard Euclidean lens
of volume one separating two half-spaces. The **entire** small chamber
is captured on this scale. Away from that point the large interface
converges locally in \(C^1\) to a straight round tube. The limiting
tube and lens statements are made precise below.

Thus [P] and this theorem give the three topological regimes for
one sufficiently small volume:
\[
       \text{standard}\quad\longrightarrow\quad
       \text{cylinder lens}\quad\longrightarrow\quad
       \text{slab lens},
\]
with adjacent types coexisting at the switches of [P]. In particular
all chambers are connected throughout this range, a case of [A,
Conjecture 3.2]. “Cylinder lens” here is **topological**, as described
above: no exact circular cylinder away from the lens at fixed \(v\),
spherical cap formulas at fixed \(v\), or uniqueness of the middle
optimizer is claimed.

The argument has three scales. A volume comparison at the small
scale identifies a single infinite double bubble, and rules out loss
of any positive fraction of the small volume. At intermediate scales
one sees planes. At fixed scale one sees a tube. We use the local
regularity results of [CLM, LM] to connect these conclusions without
assuming a priori component or genus bounds.

## 1. Uniform control of volume changes

Throughout, \(r=v^{1/3}\), and \(a\) is in a fixed closed interval
inside \((.148,.34)\) containing \([.15,.33]\) in its interior.
All middle minimizers are covered when \(v\) is small, by [P].
Constants below may be enlarged slightly to cover a neighborhood
of this interval. We use three facts from [P, §§1–4] and [T, §5]:

1. Uniformly on this interval,
   \[
    I_v(a)=J(a+v/2)+\sigma v^{2/3}+O(v^{4/3}),\quad
    J(s)=\min\{(36\pi)^{1/3}s^{2/3},\,2\sqrt{\pi s},\,2\},
    \quad \sigma=3(5\pi/12)^{1/3}.                            \tag{1}
   \]
   At \(v=0\) write \(I_0=J\), by [O].
2. \(P(E)\le Cr^2\), where \(P(E)\) is the single-chamber perimeter.
   For any sequence of middle minimizers with \(v\to0\), after
   extraction \(a\to\alpha\) and \(A\to U\) in \(L^1\) for a round
   tube \(U\) of volume \(\alpha\) about a shortest closed geodesic.
   \(B\) tends to its complement, and their individual perimeters
   tend to \(P(U)\).
3. There is a uniform upper comparison for normalized volume changes:
   for some \(p,\tau\) depending on the minimizing partition,
   \[
     I_{v(1+k)}(a+h)\le I_v(a)+ph+\tau k+C(h^2+k^2),
                        \qquad |p|\le C,                     \tag{2}
   \]
   on a common neighborhood of \(h=k=0\).

For clarity, (2) needs both variables, whereas [T, (12)] only states
the one-variable consequence. For a middle minimizer use the proof
of [T, §5] as extended in [P, §3]: along every sequence there is a
subsequence with a radial field and an axial field giving a uniformly
invertible Jacobian for
\((|\Psi(A)|,|\Psi(E)|/v)\). The volume maps and deformed interface
areas have uniformly bounded first and second derivatives. Invert
the same two-variable map at \((a+h,1+k)\), not just \((a+h,1)\);
this gives (2) by Taylor. The bounds on \(P(E)\), the convergence
of perimeters and the axial atom argument of [T] are unchanged.
Uniform constants follow by contradiction, taking successive failures
with radius \(1/j\) and bound \(j\). For standard bubbles use their
explicit analytic expansion [P, §1] and for slab lenses use the exact
cost in [S]. Both are competitors at all the indicated nearby
volumes, with bounded second derivatives in the normalized variables.

Comparison of (2) with (1) at \(h=0,\ k=\pm r^2\) gives
\(|\tau|\le Cr^2\): the absolute difference of the two profile values
is \(O(r^4)\) since \(J\) is Lipschitz and the remainder is \(O(r^4)\).
Consequently
\[
        |I_{v'}(a')-I_v(a)|\le C\big(|a'-a|+r^{-1}|v'-v|\big)
                    \qquad(v/2\le v'\le 2v) .                \tag{3}
\]
Indeed subdivide the volume segment into \(N\) equal parts, apply
(2) in both directions on each, and let \(N\to\infty\) for the
fixed endpoints. The normalization denominators are comparable
to \(v\) along the segment and the sum of quadratic errors tends
to zero.

A change of labels compactly supported in a ball of radius \(\delta r\)
for a small absolute \(\delta\) keeps the volumes in this range.
By (3), the original perimeter in that ball is at most the competitor
perimeter plus \(C/r\) times the volume relabeled. Thus the periodic
lifts rescaled by \(1/r\) are \((\Lambda,\delta)\)-minimizing clusters
in \(\mathbb R^3\) in [LM, (1.1)], with \(\Lambda\) uniform. A change
in one such lifted ball is tested on its injective image downstairs.
Away from \(E\), changes between \(A,B\) alone have the stronger
bound \(C\) times volume relabeled in the **original** units, on balls
of a fixed sufficiently small radius. This is ordinary two-phase
perimeter almost minimality there.

We record the density consequences. For any chamber \(D\) and point
of its closed support, \(W(s)=|D\cap B_s|\) satisfies
\[
                       W(s)\ge c s^3\qquad(0<s\le\delta_0 r)  \tag{4}
\]
with uniform \(\delta_0,c>0\). Indeed for almost every radius reassign
all of \(D\) in the ball to the neighboring label with larger interface
area there. This saves at least half of \(P(D;B_s)\) in the interior
and costs at most \(W'(s)\) on the sphere. By (3) and Euclidean
isoperimetry for \(D\cap B_s\),
\[
           c' W^{2/3}\le 3W'+C W/r.
\]
For small \(\delta_0\) absorb the last term and integrate the
differential inequality for \(W^{1/3}\), using \(W(s)>0\).
The same argument in two-phase balls with fixed penalty \(C\) gives
two-sided density at boundary points up to a fixed local scale.
Filling a small ball with one label gives local area bounds of order
\(s^2\) up to \(\delta_0 r\), since the new cut costs at most
\(4\pi s^2\). All these comparisons can be made at almost every
radius using matching BV traces, with the change compact in a
slightly larger ball. Bounds extend to open balls by approximation.

## 2. Every small-scale limit is one whole lens

Take a sequence of middle minimizers as above and choose a center
in the closed support of each \(E\). Use these centers as origins
and dilate by \(1/r\). We omit sequence indices where harmless.
The area bounds of §1, by covering fixed balls, allow a subsequence
to converge in local \(L^1\) to a partition \(\mathcal X\) of
\(\mathbb R^3\) with locally finite perimeter. Its small label
\(E_\infty\) has volume
\[
                          0<\theta\le1
\]
by (4) and the original prescribed volume. Normalize the representatives
as in [LM]; this normalization is available also by local almost
minimality, inherited by the usual cut-and-paste argument below.

For **any** compactly supported change to a partition \(\mathcal Y\)
of locally finite perimeter, let \(\theta'\) be the new volume of the
small label. Total interface measure is written \(P(\mathcal X;D)\)
in a region \(D\). For a ball containing the change compactly, we have
\[
  P(\mathcal X;B)-P(\mathcal Y;B)
      \le \sigma\big[1-(1-\theta+\theta')^{2/3}\big].         \tag{5}
\]
Indeed insert the new partition into the rescaled sequence. Choose
a cutting sphere outside the change where the traces of the original
rescaled partitions converge in measure to the limiting trace, all
traces agree across the sphere for each partition individually, and
the sphere charges no interface. This is possible after a further
subsequence by slicing local \(L^1\) convergence on a collar and
choosing an almost-everywhere good radius. The seam costs \(o(1)\)
in rescaled units, and inside the sphere use lower semicontinuity
of the original areas. In original units the \(A\)-volume changes
by \(O(r^3)\), while the new small volume divided by \(v\) tends to
\(1-\theta+\theta'\). Compare with the minimum at these new volumes:
by (1), after division by \(r^2\), the change in the \(J\) term
is \(O(r)\), giving (5). The perimeter difference is independent
of the particular enclosing ball because the change is compactly
contained. This also permits a small label of zero volume in the
comparison. On small balls (5) implies uniform almost minimality
directly since the power function is Lipschitz near 1.

Both large labels have **infinite** limiting volume. Otherwise let
\(D\) be the union of all finite-volume labels, including \(E_\infty\),
with the sole remaining label of infinite volume. Erase \(D\) in
larger and larger balls into that label. Choose regular radii with
\(\mathcal H^2(D\cap\partial B_R)\to0\) by finite volume. Apply (5)
in slightly larger balls, cancelling the unchanged parts. This gives
\[
 (36\pi)^{1/3}\theta^{2/3}
 \le P(E_\infty)\le P(\mathcal X;\mathbb R^3)
 \le \sigma[1-(1-\theta)^{2/3}]\le \sigma\theta^{2/3},
\]
a contradiction since \((36\pi)^{1/3}>\sigma\).

Now (5) with \(\theta'=\theta\) is precisely local minimality of a
\((1,2)\)-cluster as in [BN, Definition 2.5]: both infinite labels
may exchange arbitrary finite amounts. By [BN, Theorem 2.9] in
dimension three at equal tensions, after scaling to normalize the
finite volume, the limit must be a standard lens across a plane.
Replace that lens with the missing planar disk. This is a compact
change saving exactly \(\sigma\theta^{2/3}\) by the two-cap calculation
of [S, §1]. Putting \(\theta'=0\) in (5) now gives
\[
                       \theta^{2/3}+(1-\theta)^{2/3}\le1.
\]
Hence \(\theta=1\). This is stronger than merely identifying a
component of the limiting small chamber.

Translate the centers by \(O(r)\) to put the lens center at the origin
in the limit, and write \(x_j\) for the resulting centers on the torus.
The full closed support of \(E_j\) lies in \(B_{Cr_j}(x_j)\) for a
fixed \(C\) eventually: a fixed rescaled ball enclosing the limiting
lens already contains \(1-o(1)\) of the normalized mass. Any support
point farther out by \(\delta_0\) in these units would yield a disjoint
ball of mass bounded below by (4). In particular there are no remote
satellites, however small.

## 3. The topology in a fixed lens-scale ball

In the recentered coordinates of §2, the standard infinite lens has
two smooth caps and a plane outside their common disk. Apply the
**local** convergence theorems [LM, Theorems 3.1 and 3.2]. Their
hypotheses (3.1) hold: the periodic lifts and limit are uniformly
\((\Lambda,\delta)\)-minimizing (decrease \(\delta\) if needed),
the convergence is in \(L^1\) on every fixed ball, and the regular
parts of the limit are smooth. There is no bounded-cluster requirement
in these local theorems; we do not apply [LM, Theorem 1.3] to the
unbounded lens.

Here are the consequences and details of their use. On compact subsets
of the regular faces one has single normal graphs converging in \(C^1\).
The singular sets converge locally in Hausdorff distance by type;
there are no tetrahedral points near the lens and there are triple
points approaching every point of its equator. Near such a point
the three sheets and common curve converge in local \(C^1\) charts,
up to extraction. Indeed take converging triple points and recenter
by the vanishing translations making these coincide with the chosen
limit point. The tangent cones converge by [LM, (3.8)], and (3.9)–(3.10)
give uniform \(C^{1,\alpha}\) charts with controlled inverses taking
the three half-planes and common line onto the entire local boundary
and triple set. On smaller neighborhoods the charts subconverge in
\(C^1\) after matching the cones by rotations tending to the identity.
The inverse bounds give nondegenerate limiting charts (use smaller
balls contained in the images); Hausdorff convergence identifies
their sheets with the limit lens. The labels match by convergence
off the interfaces. In particular one cannot have two local strands
or extra sheets converging to the same triple point.

Use the lens axis as vertical in these coordinates. All limiting face
normals have absolute vertical component at least \(1/2\), including
the one-sided limits at the triple curve. Fix \(R\) large compared
with the lens and the confinement constant in §2. In the rescaled
cylinder of horizontal radius \(2R\) and vertical half-height \(2R\),
all faces are therefore locally vertical graphs, up to their common
boundary, for large indices. There are no interfaces near its top and
bottom. The projected triple curve is a single \(C^1\)-small graph
over the equatorial circle in the radial direction. To see the global
multiplicity, the angular projection in its thin annulus is locally
invertible on the triple curve. Its image is open and closed on the
circle, and two preimages of one angle would have a subsequence
converging to the same limit point, excluded by the single local
chart and \(C^1\) convergence there. Let \(D_j\) be the disk inside
the projected curve.

Over \(D_j\) there are exactly the upper and lower cap graphs and
over its exterior exactly the \(AB\) graph. Indeed vertical projection
has locally constant finite multiplicity for each face off the
projected curve, by local invertibility and compactness over compact
subsets. Test at the center and at a fixed point well outside the
disk using regular convergence. At the projected curve the three
graphs join, by the local triple charts. This also identifies all
labels, since the top and bottom sides agree with the limit. Denote
the graphs by \(h_+,h_-\) inside and \(h_0\) outside.

We spell out why the concentric ball of rescaled radius \(R\) is a
ball with a single lens across an otherwise separating disk. Define
\(h=(h_++h_-)/2\) inside \(D_j\), \(h=h_0\) outside. It is continuous
across the common curve and tends to zero uniformly with Lipschitz
constant tending to zero on the disk of radius \(3R/2\). Indeed the
limiting cap graphs are opposite, and the chart convergence gives
the corresponding gradient bounds right up to the moving boundary.
A continuous piecewise \(C^1\) function with these bounds is Lipschitz,
also by its weak gradient. Subtract \(h\) from the vertical coordinate.
The separating graph becomes horizontal and the lens symmetric about
it. The image of the sphere of radius \(R\) is a continuous radial
graph close to that sphere: along a ray \(s\omega\) its equation is
\[
             s^2|\omega_h|^2+(s\omega_3+h(s\omega_h))^2=R^2 .
\]
The left side is strictly increasing near \(R\) for large indices
(by its almost-everywhere derivative \(2s+o(1)\)); away from there
uniform smallness excludes other intersections in the chart. Rescale
rays to restore the round ball, fixing the ball of radius \(R/2\),
by piecewise linear interpolation. This preserves the plane and
leaves the lens unchanged.

The footprint \(D_j\) can be sent to the round equatorial disk by
interpolating on horizontal rays, fixing points of radius at least
\(R/4\). Extend this base map on vertical fibers by increasing
piecewise linear maps taking the two endpoints of the ball to the new
endpoints, zero to zero, and the two symmetric cap heights to those
of the round lens. These maps and their inverses are continuous also
at the footprint boundary, where the two cap heights collapse to
zero. This gives the claimed homeomorphism of labeled balls. The
\(AB\) face in the ball is an annulus from the triple curve out to
one transverse circle on the sphere. Transversality follows as well
from regular \(C^1\) convergence there.

## 4. No topology can appear between lens and tube

First, at all radii \(Rr_j\le s\le s_0\) for sufficiently large fixed
\(R\) and small fixed \(s_0\), **both** bulk labels occupy at least
\(c s^3\) in \(B_s(x_j)\). To prove this use \(W(s)=|A_j\cap B_s(x_j)|\).
Reassign that part of \(A_j\) to \(B_j\), leaving \(E_j\) unchanged.
Exactly the interior \(AB\) area is saved, and the cut costs at most
\(W'(s)\). Formula (3) with unchanged small volume and the bound
\(P(E_j)\le Cr_j^2\) give
\[
      c' W^{2/3}\le 2W'+C W+C r_j^2
\]
by isoperimetry on \(A_j\cap B_s\). At \(s=Rr_j\) we have
\(W\ge c_2 R^3r_j^3\) by convergence to the lens, with \(c_2>0\)
independent of the large fixed \(R\) since each bulk label fills
asymptotically half of large balls in that limit. Hence by monotonicity
of \(W\), the last term can be absorbed throughout by choosing \(R\)
large. Absorb \(CW\) by taking \(s_0\) small. Integration proves the
bound; the same holds for \(B_j\). Increase \(R\) in §3 if needed.
In particular, after extraction \(x_j\to x_0\in\partial U\):
at every fixed small radius both labels persist in the limiting ball.

We will use ordinary two-phase regular convergence away from the
small chamber. More explicitly, on each open patch without the small
label the large labels are complements and are perimeter almost
minimizers with fixed local constants by (3). At scales tending to
zero the penalty constant in rescaled units even tends to zero.
On compact subpatches where the limiting interface is smooth, the
interfaces converge as single \(C^1\) graphs. For clarity, local
\(L^1\) convergence here gives convergence of perimeter measures:
inside an almost-everywhere good ball insert the limit, cut on a
sphere of vanishing trace discrepancy as in §2, and use the bounded
penalty times the vanishing \(L^1\) change for the upper bound;
lower semicontinuity gives the other bound. This works on a dense
set of good radii after extraction, hence gives weak convergence.
The two-sided density bound excludes remote boundary points. At a
limiting boundary point choose a small cylinder with axis the limiting
normal. The oriented excess is small by smoothness, and remains small
about converging boundary points by the weak convergence of both
perimeter and indicator derivatives, using cylinders charging no
limiting perimeter on their sides or ends. Apply [CLM, Theorem 4.1],
the small-excess criterion for **sets** in arbitrary dimension, and
compactness of the resulting \(C^{1,\alpha}\) graphs on smaller
patches. This proves the regular convergence used below; in particular
it applies away from \(x_0\) to the limiting tube.

Now take any intermediate sequence of scales
\[
                    s_j\to0,\qquad s_j/r_j\to\infty .
\]
In balls about \(x_j\) dilated by \(1/s_j\), every subsequential
limit after local BV extraction is two half-spaces separated by a
plane **through the origin**. Indeed the small volume and its perimeter
vanish on this scale. Local area bounds follow by filling a ball of
radius \(Ls_j\) with one large label: the cut costs \(O_L(s_j^2)\)
and the profile change is at most \(O_L(s_j^3+r_j^2)\) by (1), since
one may remove up to the whole small chamber. Use a regular radius
between \(Ls_j\) and \(2Ls_j\). For any compactly supported two-label
comparison in the limit, the same patching argument as for (5)
costs \(o(1)\) in rescaled units, since
\((s_j^3+r_j^2)/s_j^2\to0\). Thus the limit minimizes ordinary
perimeter under every compact perturbation in all of \(\mathbb R^3\).
The density just proved excludes constant labels and forces the origin
onto its boundary. The classical Bernstein theorem for entire
perimeter-minimizing sets in dimension three gives a half-space
(see also [BN, Remark 2.10]). On annuli bounded away from the origin
we have regular two-phase \(C^1\) convergence, since the small chamber
is absent there eventually by §2.

Choose a sufficiently small fixed \(s_0\) so \(\partial U\) near \(x_0\)
is a single graph of small slope over its tangent plane and intersects
all centered spheres of radii at most \(2s_0\) transversely in one
circle. For all large \(j\), at **every** radius in
\([Rr_j,s_0]\) the sphere centered at \(x_j\) meets the interface
transversely in exactly one circle. Otherwise extract bad radii \(s_j\).
If their limit is positive, use regular convergence to the tube.
If \(s_j/r_j\) stays bounded, pass to a finite limit of that ratio
and use regular lens convergence outside the lens. The remaining
case is the intermediate plane convergence just proved. In each
case, after normalization the curves are \(C^1\)-small perturbations
of a single transverse intersection with no extra sheets.

## 5. Assembling the labeled partition

The intervening spherical shell is a product of a sphere divided
by one circle with an interval. To see this in elementary terms,
identify each level sphere with the unit sphere. Near any fixed
radius, transversality, compactness and the \(C^1\) interface give
the nearby circles as single graphs over the reference circle in
a collar, depending continuously on the radius. One can take a
collar by a smooth transverse field along the \(C^1\) curve.
Interpolate monotonically along collar fibers, fixing their endpoints,
to carry the reference circle to each nearby one. This gives local
product identifications respecting the two labels. Subdivide the
compact interval of radii finitely and match the identifications
at successive ends by a fixed homeomorphism of the divided sphere.
Thus between these radii the interface is an annulus and the shell
introduces no other topology. Together with §3, the partition in
\(B_{s_0}(x_j)\) is homeomorphic to a round ball divided by a disk
with one round lens inserted across it.

For the outside of this ball, use regular convergence to \(\partial U\)
on compact sets away from \(x_0\). There is a single small \(C^1\)
normal graph over the tube there. More precisely, on the portion
outside \(B_{s_0/3}(x_0)\) the local graphs agree by uniqueness of
normal projection in a tubular neighborhood and local single-sheet
convergence, and there are no extra boundary points. Multiply the
graph function by a cutoff zero near \(B_{s_0/3}(x_0)\) and one
outside \(B_{s_0/2}(x_0)\) to give a full \(C^1\)-small graph on
\(\partial U\). The resulting two-chamber partition agrees with the
original one outside \(B_{s_0}(x_j)\), including labels by convergence.
It is ambiently homeomorphic to the round tube partition: interpolate
on the normal fibers fixing the ends of a fixed tubular neighborhood.
Inside \(B_{s_0}(x_j)\) this extended surface divides the ball by a
single disk in a graph of small slope over the tangent plane at
\(x_0\). Indeed take \(s_0\) small first, then use \(C^1\) convergence
of the extended graphs and \(x_j\to x_0\). Subtracting graph height
and restoring the round sphere by rays as in §3 identifies the
divided ball with one cut by a flat equatorial disk; here the graph
height divided by \(s_0\) and its Lipschitz constant are arbitrarily
small by those choices.

We can now insert a centered lens in the latter chart and match
the actual interior homeomorphism to the exterior identification.
There is no ambiguity from the boundary parametrization: every
homeomorphism of the outer sphere preserving the two labeled hemispheres
extends to a homeomorphism of the centered lens model preserving
all labels. Map the rays according to the sphere homeomorphism, and
on each ray use increasing piecewise linear interpolation fixing
the origin and outer radius and matching the radial extent of the
lens on the two rays. This is continuous in both directions since the
centered round lens is convex with the origin in its interior.
Consequently the two identifications glue to the claimed ambient
homeomorphism.

In the model the two faces of the small ball are disks, the remaining
interface is a once-punctured torus, and the two bulk sides are still
connected (locally the lens only indents each side of the disk).
Since every sequence of middle minimizers with \(v\to0\) has a
subsequence with this description eventually, it holds for all
sufficiently small \(v\). Connectedness of all three chambers in
the two outer regimes of [P] follows directly from their standard
and slab-lens descriptions. This completes the proof.

## Sources and scope

* [P] [Two switches along the small-volume edge of the cubic three-torus](https://github.com/blakestone-x/math/blob/47ce69c60d1189ea7c580b58bce25ffcd34c0f0b/Square-Partitions/cubic-small-volume-edge-two-switches-3391/theorem.md).
* [T] [The unique onset of the slab lens and the tube–slab transition layer](https://github.com/blakestone-x/math/blob/18b8c91d7aa20c3927e8998bb305bd35645ddfa2/Square-Partitions/cubic-tube-slab-onset-3387/theorem.md).
* [S] [The slab lens for one small chamber on the cubic three-torus](https://github.com/blakestone-x/math/blob/7a209c53fa87f82d79380a39346fa6d1b8b3869f/Square-Partitions/cubic-three-torus-slab-lens-3382/theorem.md).
* [O] OpenAI, [The Isoperimetric Conjecture for the Cubic Flat Three-Torus](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/article.pdf), Theorem 1.1.
* [BN] L. Bronsard and M. Novack, [An Infinite Double Bubble Theorem](https://arxiv.org/pdf/2401.08063),
  Definition 2.5, Theorem 2.9 and Remark 2.10 (preprint numbering).
* [CLM] M. Cicalese, G. P. Leonardi and F. Maggi,
  [Improved convergence theorems for bubble clusters. I. The planar case](https://arxiv.org/pdf/1409.6652),
  §4, in particular Theorem 4.1 in arbitrary ambient dimension.
* [LM] G. P. Leonardi and F. Maggi,
  [Improved convergence theorems for bubble clusters. II. The three-dimensional case](https://arxiv.org/pdf/1505.06709),
  definition (1.1), assumption (3.1) and Theorems 3.1–3.2.
* [A] M. Carrión-Álvarez, J. Corneli, G. Walsh and S. Beheshti,
  [Double Bubbles in the Three-Torus](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf),
  cylinder-lens description on p. 81, Figure 2 and Conjecture 3.2.

A literature screen on December 17, 2026 covered cylinder lenses,
small chambers in torus clusters, infinite double bubbles and improved
convergence. The infinite lens classification and local convergence
theorems are inputs, not claimed here. No historical priority, formal
verification or external peer review is asserted. This does not
classify the full two-volume diagram away from a sufficiently small
edge neighborhood.
