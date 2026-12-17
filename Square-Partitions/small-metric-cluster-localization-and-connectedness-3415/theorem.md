# Small clusters with metric surface tensions: a uniform Euclidean comparison and a sharp connectedness criterion

## Abstract

We consider finitely many prescribed volumes on a closed Riemannian
manifold, with a constant surface tension for each pair of labels. The
tensions may be any metric on the labels. We obtain a uniform comparison
with the Euclidean profile with relative error of order the square of the
volume radius, and exact equality on flat manifolds. A sufficient
condition for connected occupied support of every small minimizer is
strictness of just the triangle inequalities **through the exterior**.
It is sharp already on flat manifolds when the volume simplex includes
its faces. In particular there is no lower bound on any ratio of
positive volumes. The proof uses
simultaneous deletion at a common density scale and a second, much smaller
scale at which a stack of layers can accept an additional cluster.

## 1. Results

Let \(M\) be a connected closed smooth Riemannian \(n\)-manifold,
\(n\ge2\), or Euclidean space. Use labels \(0,1,\ldots,m\), \(m\ge1\),
with exterior \(0\). Let \(\sigma\) be a metric on this finite set:
symmetric, zero on the diagonal, strictly positive elsewhere, with all
triangle inequalities, not necessarily strict. Write
\[
 \mu_{\mathcal E}=\sum_{i<j}\sigma_{ij}\,
     \mathcal H^{n-1}\!\llcorner(\partial^*E_i\cap\partial^*E_j)
\]
for the cost measure of a finite-perimeter partition, with the indicated
ambient metric. The cost is its total mass. On Euclidean space the
exterior may have infinite volume. The profile \(I_M(\mathbf v)\)
is the infimum at \(|E_i|=v_i\ge0\) for \(1\le i\le m\). Set
\[
       F=\bigcup_{i=1}^m E_i,\quad
       S=\operatorname{spt}(\mathbf 1_F\,dV_g),\quad
       V=\sum v_i>0,\quad R=V^{1/n},\quad \alpha=(n-1)/n .
\]
We consider partitions modulo null sets; connectedness means connectedness
of the closed occupied support \(S\), **not** of each label. Write
\(I_*=I_{\mathbb R^n}\). Here \(\omega_k\) denotes unit \(k\)-ball volume.
Constants may depend on \(M,n,m,\sigma\);
on Euclidean space they need no scale parameter.

**Theorem A (localization and profile).** The Euclidean infimum is attained.
There exists a Euclidean minimizer in a ball of radius \(CR\) and
every Euclidean minimizer has bounded support. For compact \(M\) and
all sufficiently small \(V\),
\[
           |I_M(\mathbf v)-I_*(\mathbf v)|\le C V^{1+1/n}.        \tag{1}
\]
Equivalently the relative error is \(O(R^2)\). On a flat \(M\),
\(I_M(\mathbf v)=I_*(\mathbf v)\) exactly. Every minimizer on \(M\)
can then be transferred to a Euclidean minimizer by moving finitely
many separated pieces isometrically.

In both settings \(S\) has finitely many connected components. For
each component of occupied volume \(u\), its diameter is at most
\(C u^{1/n}\). More strongly, for any subcollection of components
with total volume \(u>0\), their union can be covered by finitely
many balls of **sum of radii** at most \(C u^{1/n}\). These conclusions
hold for all volumes in Euclidean space and all sufficiently small
total volumes on \(M\).

**Theorem B (connectedness).** Suppose
\[
       \sigma_{ij}<\sigma_{i0}+\sigma_{j0}
           \quad(1\le i<j\le m).                                \tag{2}
\]
Then every Euclidean minimizer and every minimizer of sufficiently
small total volume on \(M\) has connected occupied support. Thus
\(\operatorname{diam} S\le CR\). On flat \(M\), every such
minimizer is the image of a single Euclidean minimizing cluster
in an injectivity chart and conversely. If (2) fails, the
connectedness assertion for **all** nonnegative volume vectors
fails on Euclidean space and on every compact flat manifold.

The distinction in (2) matters: for example \(\sigma_{i0}\) can
equal \(\sigma_{ij}+\sigma_{j0}\), so a thin layer of \(j\) can
intervene between \(i\) and exterior with no leading area penalty.
We do not presuppose convergence of separate interface measures in
this situation.

## 2. Preliminaries and two restorations of volume

We use standard finite-perimeter results: compactness, reduced-boundary
structure for finite partitions, traces and cutting at almost every
slice, the area formula, relative isoperimetry and BV Poincaré
[Maggi, AFP]. In particular almost all interface area is two-phase
and the two normals are opposite. Local Euclidean estimates hold
uniformly in sufficiently small balls on \(M\) by normal coordinates.
Write \(\sigma_-,\sigma_+\) for the smallest and largest off-diagonal
costs.

For clarity, lower semicontinuity of the weighted cost on open sets
follows by testing with compactly supported smooth fields \(X_i\)
satisfying \(|X_i-X_j|\le\sigma_{ij}\). The supremum of
\(\sum_i\int_{E_i}\operatorname{div} X_i\) is exactly the cost
on the open set. The upper bound follows by Gauss–Green. For
the reverse, take disjoint compact subsets of the pair interfaces
exhausting their area up to arbitrarily small error. In disjoint
neighborhoods of the sets for \(ij\) use
\(X_k=\sigma_{kj}Y\), with \(|Y|\le1\) smoothly approximating the
exterior normal of \(i\) in surface \(L^1\) there. Such fields follow
by continuous approximation on compact sets and smooth approximation
with an arbitrarily small rescaling. The constraints hold by the
triangle inequality, and the remaining area costs arbitrarily
little. One may first restrict to finite total area. This also
proves the localized bound on limits of cost measures. Since cost
bounds the sum of perimeters by a constant factor, the direct method
gives compact-manifold minimizers.

**Joint restoration.** Suppose amounts \(d_i\ge0\) of the finite
labels have been removed, with \(\delta=\sum d_i>0\). They can be
restored at additional cost at most \(C\delta^\alpha\), as long as
the original total volume is sufficiently small on \(M\); there is
no restriction in Euclidean space. Indeed, find a ball of radius
at most \(C\delta^{1/n}\) containing **exactly** \(\delta\)
volume of the current exterior. For existence take radius
\(s=C\delta^{1/n}\) and average the exterior content over centers
on \(M\). By Fubini it is on average at least \(c s^n\), since
the exterior occupies at least half the manifold. Take \(C\)
large, then the total-volume threshold small. In Euclidean space
use a ball far out since the occupied volume is finite. Shrink the
radius by continuity. Refill the ball with parallel coordinate
slabs of volumes
\[
              |E_i^{\rm current}\cap B|+d_i,\qquad 1\le i\le m.
\]
These nonnegative numbers add to the ball volume. Coordinates can
be geodesic normal coordinates; slice volumes are continuous as a
function of the cutting parameter. At most \(m-1\) cuts and the
whole sphere seam cost \(C\delta^\alpha\). Any old interfaces
inside the ball are discarded. This needs neither a vacant ball nor
disjointness from the deleted pieces.

**Linear restoration near a fixed partition.** In a connected open
region containing positive volume of each active label and of the
exterior, the derivatives of the active volumes under compactly
supported smooth flows have full rank. An annihilator would give
a scalar function constant on each phase, equal to zero on the
exterior, with zero distributional gradient, hence zero throughout.
Take finitely many fields giving an invertible matrix. Their
composed flow restores small signed errors at cost at most a
constant times their sum in absolute value. This holds uniformly for
partitions sufficiently close in \(L^1\) with bounded cost and the
same active labels: volume derivatives are integrals of smooth
Jacobian derivatives, so the inverse function theorem applies with
uniform bounds, and area Jacobians change by \(O(\text{flow time})\).
For a local application only the labels and cost in the region
matter. Constants here can depend on the fixed partition. In
particular they need not be uniform as a label vanishes.

## 3. The scale packing bound

Let \(\mathcal E\) be a minimizer. The proof in this section on
\(\mathbb R^n\) applies whenever a minimizer is given. The occupied
set can be restricted to a part \(G\) separated by positive distance
from the remaining occupied part, or \(G=F\). Keep the original
labels on \(G\), using exterior elsewhere when viewing this part
alone. Cost measures of separated parts add, by locality. Write
\(u=|G|>0\).

For each density-one point \(x\) of \(G\) take the **largest** radius
\(s=s(x)\) such that
\[
                        |G\cap B_s(x)|\ge\varepsilon s^n .
\]
Here \(\varepsilon>0\) is a fixed small geometric constant.
The radius exists by density and continuity, is at most
\((u/\varepsilon)^{1/n}\), and gives equality. All balls up to
twice that radius are in the uniform local regime by reducing
the total-volume threshold. By relative isoperimetry the weighted
area attributable to this part in \(B_s\) is at least
\(c\varepsilon^\alpha s^{n-1}\), just using its boundary against
the exterior. By coarea there is a good radius \(s'\in(s,2s)\)
where the occupied cut belonging to \(G\) has area at most
\(C\varepsilon s^{n-1}\): the mass in \(B_{2s}\) is at most
\(2^n\varepsilon s^n\). Erasing \(G\) in \(B_{s'}\) to exterior
therefore saves at least
\[
                         c_1\varepsilon^\alpha s^{n-1},          \tag{3}
\]
before volume restoration, with \(\varepsilon\) chosen sufficiently
small once and for all. No other separated part need be erased,
even if it intersects the same ball.

First, these radii have a positive lower bound for the given
minimizer and part. Otherwise the change from a single deletion
tends to zero in \(L^1\) and has bounded cost, so linear restoration
costs \(O_{\mathcal E}(s^n)\), contradicting (3).
Next, for \(N\) disjoint balls \(B_{2s(x)}(x)\) with
\(h/2<s(x)\le h\), delete simultaneously. Joint restoration costs
\(C(N\varepsilon h^n)^\alpha\) or less, while the saving is at
least \(c_2 N\varepsilon^\alpha h^{n-1}\). Hence \(N^{1-\alpha}\)
is uniformly bounded. Applying this in each dyadic class starting
at \(h=(u/\varepsilon)^{1/n}\) and taking maximal disjoint
subfamilies within that class covers all the centers by closed
balls of radius \(4h\). There are finitely many nonempty classes
for the given minimizer, and the total radii sum to \(O(u^{1/n})\).
The finite closed cover contains the support as well, since it
contains every density-one point. This proves in particular
boundedness on Euclidean space.

The compact support has only finitely many connected components.
Otherwise recursively splitting disconnected compact parts into
two disjoint nonempty compact sets gives arbitrarily many separated
parts, each with positive occupied volume since these are relatively
open in the support. Some separated parts then have volumes
\(u\downarrow0\). Erasing each such part entirely saves at least
\(c u^\alpha\) by isoperimetry at small volume, and linear restoration
for the original fixed minimizer costs \(O_{\mathcal E}(u)\), a
contradiction. Thus the cover applies to every subcollection of
components. A connected subset of a finite union of closed balls
lies in one connected component of this union; by a chain of
intersecting balls its diameter is bounded by twice their total
radii. This proves the stated diameter estimate.

## 4. Packing and the quantitative profile

For a separated part of volume \(u\), use the connected components
of the finite closed ball cover just obtained. These are compact
and separated from one another. Restricting the part accordingly
creates no artificial interface, since the support has a gap
between pieces. Each piece fits strictly inside a ball whose radius
is, for example, four times the sum of covering radii in its group.
Thus the new radii \(s_j\) satisfy \(\sum_j s_j\le C u^{1/n}\).
In flat charts the pieces can be moved isometrically to Euclidean
balls with disjoint closures on a line, all in a ball of radius
\(C' u^{1/n}\). Conversely any such Euclidean packing fits in one
flat chart for small \(u\).

Here is a short existence argument that also makes the Euclidean
packing constant uniform in the volume proportions. Fix \(\mathbf v\)
and take minimizing partitions on flat cubical tori of side tending
to infinity. The preceding argument applies with uniform packing
constant by rescaling to the unit torus. Their costs have lower
bound \(I_*(\mathbf v)\) by packing. For the reverse limit bound,
any finite-cost Euclidean competitor can be approximated at its
exact volumes by bounded ones. Cut by large spheres where occupied
slice area tends to zero by coarea, erase the tail, and restore
the lost volumes by disjoint balls far away at cost tending to zero.
Any one bounded competitor fits isometrically on all sufficiently
large tori. Thus the torus costs tend to \(I_*(\mathbf v)\).
The packed partitions are supported in a common Euclidean ball
of radius \(CR\); compactness and lower semicontinuity now give the
desired Euclidean minimizer. The previous section consequently
applies to every Euclidean minimizer.

We will use continuity of \(I_*\) on the closed volume simplex
\(\sum v_i=1\), including its faces. For the lower bound use
compactness of the packed Euclidean minimizers. For the upper
bound start with a packed minimizer at the limiting vector, use
linear restoration for its positive labels, and add balls far
away for the new labels, at vanishing cost. Also
\(cV^\alpha\le I_*(\mathbf v)\le CV^\alpha\) by ordinary
isoperimetry on \(F\) and disjoint ball competitors, and
\(I_*(\mathbf v)=V^\alpha I_*(\mathbf v/V)\) by dilation.

On a curved manifold use normal coordinates \(x\) centered at each
packing-ball center, followed by the Euclidean coordinate change
\[
      y'=x',\qquad y_n=\int_0^{x_n}
                   \sqrt{\det g(x',z)}\,dz .                    \tag{4}
\]
On a ball of small radius \(s\) this is injective and exactly
volume preserving from the Riemannian chart to Euclidean space,
and its differential is \(I+O(s^2)\) since \(g=I+O(s^2)\),
\(Dg=O(s)\). Its image contains a concentric ball of half the
radius; the inverse has the same distortion estimate. Thus areas
change by factors \(1+O(s^2)\) in either direction. Apply this to
each separated packing piece with its own radius, and then translate
the pieces apart. In particular the cost on a separated part of
volume \(u\) and vector \(\mathbf w\) in a minimizer satisfies
\[
                  \mu(\text{part})
                  \ \ge\ (1-Cu^{2/n}) I_*(\mathbf w).           \tag{5}
\]
Apply (5) to the whole cluster for the lower bound in (1). For
the upper bound transfer a packed Euclidean minimizer by the inverse
of (4), on a ball of sufficiently large fixed multiple of \(R\).
All distortions vanish on flat manifolds. This proves Theorem A.

A useful consequence is that as \(V\to0\), packing any minimizing
cluster into Euclidean space by these charts and dividing lengths
by \(R\) yields, along a subsequence with converging proportions,
a Euclidean minimizing limit. Indeed the costs converge by (1)
and continuity. The cost measures then converge weakly to the
cost measure of this limit by localized lower semicontinuity and
equality of total masses. This conclusion uses only aggregate
weighted area.

## 5. Exposed contact in Euclidean space

Assume (2). We give the contact argument without assuming smooth
exposed points, or convergence of individual interface measures.
Write \(d=n-1\).

### An exposed half-space limit

Consider a Euclidean minimizer. At any point of \(S\) it has,
for sufficiently small \(s\), the estimates
\[
             \mu(B_s)\le C s^d,\qquad |F\cap B_s|\ge c s^n.       \tag{6}
\]
Constants or the scale cutoff here may depend on the minimizer.
For the first estimate erase the ball at a good radius between
\(s\) and \(2s\), pay at most its sphere area times \(\sigma_+\)
and use joint restoration. For the second let \(w(s)=|F\cap B_s|\).
Erasing at almost every \(s\) and using linear restoration gives
\(\mu(B_s)\le Cw'(s)+C_{\mathcal E}w(s)\). Isoperimetry on
\(F\cap B_s\) implies \(cw^\alpha\le C w'+C_{\mathcal E} w\).
Absorb the last term for small \(s\), then integrate the resulting
bound on \((w^{1/n})'\), using \(w(s)>0\) at support points.

For every compactly supported \(C^1\) field \(X\), first variation
gives
\[
        \left|\int\operatorname{div}_{\tau}X\,d\mu\right|
                     \le C_{\mathcal E}\int|X|\,d\mu.            \tag{7}
\]
Indeed the cost variation vanishes on the kernel of the volume
derivatives by the full-rank flow correction of §2. Hence it is a
linear combination of the volume variations, each bounded by the
integral of \(|X|\) over the corresponding phase boundary. Here
\(\operatorname{div}_{\tau}\) is the divergence on the interface
tangent plane.

Suppose \(0\in S\) and locally \(S\subset\{x\cdot e\le0\}\)
for a unit vector \(e\). Along some scales \(s\downarrow0\), in
\(B_2\) after division by \(s\) the partition converges in measure
to one finite label on the lower half-ball and exterior above.
This can be arranged simultaneously for finitely many such points
and rotated half-spaces. Here are details. Use
\(\phi(t)=(4-t^2)_+^2\), \(t=|x|/s\),
\(\widehat x=x/|x|\), and
\[
 H(s)=s^{-d}\int\phi(t)\,d\mu,\qquad
 D(s)=s^{-d}\int(-t\phi'(t))(\widehat x\cdot\nu)^2\,d\mu,
\]
where either choice of normal is allowed. By (6), \(H\) stays
bounded and the point \(x=0\) carries no mass. Testing (7) with
\(X=x\phi(t)\) gives \(H'(s)=D(s)/s+O(1)\) since
\(\operatorname{div}_{\tau} X=d\phi+t\phi'(1-(\widehat x\cdot\nu)^2)\).
Thus \(D(s)\ge0\) is integrable near zero against \(ds/s\), so
one sequence makes all the finitely many defects tend to zero.
Testing with \(X=e\phi(t)\) now gives
\[
 s^{-d}\int(-\phi'(t))(-\widehat x\cdot e)\,d\mu
                                   =O(s)+O(\sqrt{D(s)}).
\]
Indeed the projected-normal term is bounded by Cauchy–Schwarz,
using bounded \(-\phi'(t)/t\) and (6). The integrand is nonnegative
and strictly positive off the supporting plane in the occupied
open half-ball. The scaled perimeter therefore goes to zero on
compact subsets of that half-ball. BV compactness and (6) give
the asserted limit: there is a constant label below the plane by
connectedness of the open half-ball, and it is not exterior.

### Gluing two pieces, or one piece to a plane

If a Euclidean minimizer had two separated nonempty parts, choose
opposite extremal points, translate the parts to lie in opposite
closed half-spaces touching at those points, and put the contact at
zero. This preserves all volumes. If the finite traces overlap on
positive area of the plane, gluing saves cost immediately: a pair
of traces \(i,j\ne0\) replaces \(\sigma_{i0}+\sigma_{j0}\) by
\(\sigma_{ij}\), strictly smaller also when \(i=j\).
Otherwise the costs add exactly.

In the latter case take the simultaneous scales just proved, using
the original separated neighborhoods. In a ball of radius
\(\ell s\), \(1<\ell<3/2\), replace the touching parts by the
two limiting finite half-spaces \(i,j\). Pass to a further subsequence
and choose one such \(\ell\) with trace mismatch \(o(s^d)\) by
coarea and convergence in measure. Throughout, this slicing argument
means first selecting a subsequence with summable scaled volume
mismatches, then taking almost every radius, so the slices are good
for both traces and perimeter measures. By local lower semicontinuity
**on the two parts separately** the old cost divided by \(s^d\)
has liminf at least
\((\sigma_{i0}+\sigma_{j0})\omega_d\ell^d\). Here \(\omega_d\)
is the unit \(d\)-ball volume. The new interior cost in these units
is \(\sigma_{ij}\omega_d\ell^d\). The volume errors are \(O(s^n)\)
and linear restoration about the fixed translated partition costs
only \(O(s^n)\). This contradiction proves Euclidean connectedness.

We need a local version of the same construction. Let \(\mathcal T\)
be a bounded Euclidean minimizer with finite volumes \(\mathbf p\)
of sum one. Put it in \(z\ge0\) touching the origin at a bottom
support point. Put label \(i\ne0\) throughout an immediately
adjacent lower layer \(-h<z<0\), \(h>0\), with exterior above the
plane before the addition. Then the cluster can be added and modified
at cost **strictly less** than \(I_*(\mathbf p)\) over the old
flat-layer cost, with exactly the volume increments \(\mathbf p\).
The operation has bounded support and leaves the lower layer
unchanged. Indeed use the same alternative of positive-area contact
or the exposed half-space limit for \(\mathcal T\), keeping the
lower half-ball fixed and taking \(\ell s<h\). Restore the resulting
volume errors for the upper labels by fields compactly supported
in the open upper half-space: it is connected, contains all active
upper labels and the exterior in positive volume, and the fields
can be chosen before taking \(s\) small. The gain of order \(s^d\)
dominates the \(O(s^n)\) repair. The operation fits within a bounded
box depending only on a bound for the diameter of the original
cluster, with fixed extra room: use the rank argument in a connected
upper half-box containing the cluster up to the plane, with spare
exterior. The size of the gain need not be uniform in \(h\) or
\(\mathcal T\); once these are fixed it is positive.

## 6. Finding a place to attach an arbitrarily small cluster

Here we prove the needed scale-selection statement. Suppose Euclidean
partitions \(\mathcal G_j\), supported in a common bounded set,
converge in measure to \(\mathcal G\) with positive occupied volume,
and their weighted area measures converge weakly to its area
measure. Let \(\theta_j\downarrow0\) and fix any \(L>1\). There
are centers in a bounded set such that, in translated and rotated
coordinates divided by \(\theta_j\), a subsequence converges in
measure on \((-2L,2L)^n\) to the following configuration:
exterior above \(z=0\), only finite labels below, and a **single**
finite label in \(-h<z<0\) for some \(h>0\). More generally the
lower region consists of horizontal layers. The centers can be
taken tending to a chosen typical exterior interface point.
No relationship between the convergence rate and \(\theta_j\)
is needed.

Choose a typical reduced-boundary point between a finite label \(i\)
and exterior; such points exist by isoperimetry of the occupied
union. Translate and rotate it to zero with \(i\) below. Set
\(p_a=\sigma_{a0}\) for every label (including \(p_0=0\)) and form
the nonnegative measure
\[
 \mathcal D_j=\mu_{\mathcal G_j}
                   +D_z\left(\sum_a p_a\chi_{G_{j,a}}\right).
                                                                    \tag{8}
\]
On the \(a,b\) interface with normal from \(a\) to \(b\), its density
is \(\sigma_{ab}-(p_a-p_b)\nu_z\ge\sigma_-(1-|\nu_z|)\).
The measures in (8) converge weakly to their analogue for
\(\mathcal G\): the derivative term converges distributionally and
is locally bounded in variation. At the chosen point this limit has
zero \(d\)-density by the orientation and rectifiability of the
pair interface, and the limit cost has finite \(d\)-density.

By taking a slowly decreasing sequence \(b_j\downarrow0\) with
\(\theta_j/b_j\to0\), we can arrange on the cubes
\(Q_j=(-b_j,b_j)^n\) that
\[
 \mathcal D_j(Q_j)=o(b_j^d),\qquad
 \mu_{\mathcal G_j}(Q_j)=O(b_j^d),\qquad
 |\mathcal G_j\triangle\mathcal H|(Q_j)=o(b_j^n),               \tag{9}
\]
where \(\mathcal H\) denotes the two limiting half-spaces and
the last expression denotes volume of label mismatch. Indeed take
fixed radii decreasing to zero with cost-null boundaries and pass
the convergence estimates for each before decreasing the radius.
For the horizontal variation of the occupied set \(F_j\) it follows
by Cauchy–Schwarz and \(|\nu'|^2\le2(1-|\nu_z|)\) that
\[
                        |D'\chi_{F_j}|(Q_j)=o(b_j^d).           \tag{10}
\]

Consider vertical lines over \((-b_j,b_j)^d\). Apart from a base
set of measure \(o(b_j^d)\), the occupied part on the vertical
interval is a lower interval with upper endpoint \(h_j(y)\)
satisfying \(|h_j(y)|<b_j/2\). In fact on an exterior-to-finite
jump going up, the density in (8) is
\(\sigma_{a0}(1+|\nu_z|)\) with \(a\) the entered label. Hence the
integral of the number of such jumps over the base is bounded by
\(\mathcal D_j(Q_j)/\sigma_-\) by BV slicing (projection factor
\(|\nu_z|\)). With no such jumps the occupied fiber is a lower
interval or is empty or full, up to null sets. The mismatch in (9)
excludes the empty, full and displaced cases except on another
\(o(b_j^d)\) set. Define on the entire base
\[
          h_j(y)=\int_{-b_j}^{b_j}\chi_{F_j}(y,z)\,dz-b_j .
\]
It gives the stated endpoint on good lines, and
\(|Dh_j|((-b_j,b_j)^d)\le |D'\chi_{F_j}|(Q_j)\) by testing
horizontal derivatives and approximating the vertical cutoff.

Tile the central base \((-b_j/2,b_j/2)^d\) by disjoint cubes of
side \(8L\theta_j\), discarding an outer strip of negligible
relative volume. By (9)–(10) there is a cube \(B_j\) where the
bad base measure, variation of \(h_j\), and defect (8) in
\(B_j\times(-b_j,b_j)\) are **each** \(o(\theta_j^d)\):
minimize the sum of the three nonnegative quantities. Poincaré
gives
\[
              \int_{B_j}|h_j-\overline h_j|=o(\theta_j^n),
\]
where \(\overline h_j\) is its average. This average has magnitude
less than \(3b_j/4\) eventually, since the bad fraction goes to
zero and \(|h_j|\le b_j\). Recenter horizontally at the cube center
and vertically at \(\overline h_j\), and divide by \(\theta_j\).
On \((-3L,3L)^n\) the occupied sets converge in measure to the
lower half-space. Indeed on good fibers use the last integral and
on bad fibers count only the window height \(6L\theta_j\).

The scaled defect tends to zero there. Scaled perimeters are
locally bounded: integrate (8) against a compact nonnegative cutoff
equal to one on the smaller box and transfer the vertical derivative
to the cutoff, using the bounded \(p_a\). Compactness gives convergence
on the smaller box. As in (10) the horizontal variations of **all**
labels vanish in the limit, so the limit depends only on \(z\).
Its one-dimensional finite partition has finitely many jumps on
compact subintervals by the perimeter bound. In particular the
finite phase immediately below zero is constant on a nonempty
layer. This proves the scale-selection statement. It allows
coatings of finite labels; only upward re-entry of occupied material
from exterior had to be excluded on typical lines.

## 7. Connectedness on the manifold

Assume (2) and suppose along \(V_j\downarrow0\) that minimizing
supports are disconnected. If their components can be grouped
into two parts carrying fractions bounded away from zero, pack
the groups separately by §4 at a fixed positive distance in units
of \(R_j=V_j^{1/n}\), in a common bounded box in those units.
The resulting Euclidean minimizing limit would be disconnected,
contrary to §5. Thus one component has fraction tending to one.
Indeed if the largest fraction stays below \(1-\delta\), either
it is at least \(\delta/2\) or one can add components until first
reaching \(\delta/2\), with \(\delta\) decreased below \(1/2\).

Keep this large component and denote the remaining **entire**
tail volume by \(u_j=o(V_j)\), positive. Pass to a subsequence
where the tail volume fractions converge to \(\mathbf p\) of
sum one. By (5), the tail cost divided by \(u_j^\alpha\) has
liminf at least \(I_*(\mathbf p)\). On removing the tail the
remaining cluster is unchanged except for replacing the separated
tail by exterior. Put the large component into one chart (4) with
ample room, divide by \(R_j\), and call the resulting Euclidean
partitions \(\mathcal G_j\). Their costs converge to the Euclidean
minimum at the limiting total proportions: their upper bound
follows by discarding the nonnegative tail cost and (1), the lower
by compactness and lower semicontinuity. Thus their costs also
converge as measures after extraction, as at the end of §4.

Take a packed Euclidean minimizer \(\mathcal T\) for \(\mathbf p\).
Choose \(L\) large enough to contain \(\mathcal T\) placed above
the origin as in §5, the upper repair box, and extra exterior
room, all strictly inside \((-L,L)^n\) except for the deliberate
contact with \(z=0\). Use §6 for
\(\theta_j=u_j^{1/n}/R_j\) and this fixed \(L\). In the resulting
coordinates lengths have been divided by \(u_j^{1/n}\) and volumes
by \(u_j\), **exactly** for volumes by (4); area distortion
relative to the Euclidean expression after scaling is
\(1+O(R_j^2)\) throughout the box. The chart can be taken large
enough at the outset: the large component has bounded diameter in
the first scaled coordinates and the new centers converge to its
limiting interface.

Write \(\mathcal P\) for the limiting layered partition. By slicing
after further extraction take one box \(Q=(-\ell,\ell)^n\),
\(L<\ell<2L\), where trace mismatch between the scaled large
component and \(\mathcal P\) tends to zero in surface measure.
This follows by integrating mismatch in \(\ell\), as in §5.
The old cost of the large component in this box, divided by
\(u_j^\alpha\) in the original units, has liminf at least
\(\mu_{\mathcal P}(Q)\). The old tail cost is counted separately
in full even if some of it was geographically inside this box,
since the supports were separated.

Now insert the fixed template of §5 atop the top finite layer of
\(\mathcal P\). This modifies only the interior of \(Q\), has
volume increments \(\mathbf p\), and gives a partition with cost
at most
\[
                  \mu_{\mathcal P}(Q)+I_*(\mathbf p)-\eta
                         \quad\text{for some fixed }\eta>0.     \tag{11}
\]
The desired finite volumes in the box are those of the actual
scaled large component there plus the **actual** tail fractions.
They converge to the template volumes. Apply linear restoration
inside \(Q\) for all labels positive in the template and add
tiny disjoint balls for labels absent there. This costs \(o(1)\):
there is spare open exterior above the template, and the volume
fields can avoid a small reserved ball there by the rank argument
on the connected remainder of the box (\(n\ge2\)). The changes
stay away from the box boundary. In particular no estimate on
the cost of a signed volume correction for a disappearing label
is being used.

Transfer back, retaining the large component outside the box and
discarding the original tail everywhere. Volumes now match exactly.
The seam costs \(o(1)\) in the second scaled units by the good
trace choice. Distortion of the replacement costs \(o(1)\)
in those same units, **not** an error times the area of the entire
large component. The two old lower bounds contradict (11).
This proves connectedness for all sufficiently small total volumes.

Finally, if \(\sigma_{ij}=\sigma_{i0}+\sigma_{j0}\), prescribe
only \(i,j\) with positive volumes. Cost is the sum of their
individually weighted perimeters. In Euclidean space separate balls
minimize. By the exact flat case of Theorem A applied to a single
label, on any compact flat manifold disjoint embedded balls likewise
minimize for sufficiently small volumes. This proves sharpness
uniformly over the closed volume simplex, not necessity on each
individual curved manifold or for vectors with every label positive.

## 8. Context and limits

* [NP] S. Nardulli and A. Pratelli,
  [Connectedness properties of small minimal clusters in Riemannian or Finsler manifolds](https://arxiv.org/pdf/2504.20587v2),
  Theorems A, B, 1.1 and 2.1, Corollary 2.2. In the ordinary
  Riemannian cluster case their results already give small-volume
  connectedness and diameter control without a ratio restriction,
  and profile ratio tending to one. They also use isovolumetric
  charts. Here we work with **pair-dependent metric costs**,
  obtain the uniform comparison (1) even at triangle ties, and
  isolate the exterior condition (2). In the ordinary flat case
  the reduction is also a consequence of prior small-diameter
  results, not a new resolution of that case.
* [ACNPR] J. H. Andrade, J. Conrado, S. Nardulli, P. Piccione and
  R. Resende, [Multiplicity of solutions to the multiphasic Allen–Cahn–Hilliard system with a small volume constraint on closed parallelizable manifolds](https://arxiv.org/pdf/2203.05034v2),
  especially Lemma 3.24 and Corollary 3.28 in the preprint.
  These discuss Euclidean connectedness for immiscible weights
  and a small-volume profile equivalence. We give the contact
  and localization arguments here, including the possible
  intermediate layers at non-strict triangle inequalities.
* [CCWB] M. Carrión-Álvarez, J. Corneli, G. Walsh and S. Beheshti,
  [Double bubbles in the 3-torus](https://arxiv.org/pdf/math/0208120),
  Theorem 4.1, treats the standard double bubble for a fixed
  volume ratio in flat dimensions three and four under a compact
  isometry quotient hypothesis. Our compact flat comparison
  transfers minimizers to the Euclidean variational problem; it
  does not by itself classify the Euclidean shapes.
* [Maggi] F. Maggi, [Sets of Finite Perimeter and Geometric Variational Problems](https://www.cambridge.org/core/books/sets-of-finite-perimeter-and-geometric-variational-problems/F8D0DABFFFB0D444C5AD5D37B3E3DBC1),
  especially the chapters on the direct method, reduced boundary,
  comparison sets, slicing and clusters.
* [AFP] L. Ambrosio, N. Fusco and D. Pallara,
  *Functions of Bounded Variation and Free Discontinuity Problems*,
  Oxford, 2000, Chapters 3–4.

Literature screen December 17, 2026: small-volume clusters, connected
immiscible minimizers, metric surface tensions, flat double bubbles
and weighted multi-isoperimetric profiles. No claim of historical
priority, external peer review or formal verification. We allow
constant pair tensions multiplying ordinary area, not anisotropy
in the interface direction, and do not assert a common positive
threshold as a strict exterior gap tends to zero.
