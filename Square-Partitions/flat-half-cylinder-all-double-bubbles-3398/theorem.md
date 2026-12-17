# Double bubbles on the flat half-cylinder with a free circular wall

## Result

Let
\[
          Y=(\mathbb R/\mathbb Z)_s\times[0,\infty)_u .
\]
The wall \(u=0\) has length 1. Prescribe areas \(0<a\le b<\infty\)
and let the third label \(X\) be the infinite exterior. Minimize among
measurable partitions up to null sets. Count each interior interface
once, equivalently half the sum of the three relative BV perimeters in
\(u>0\); no part of the wall carries a cost. Denote the minimum by
\(I_Y(a,b)\).

Let \(F\) be the standard planar double-bubble perimeter and \(C\)
the symmetric chain score of [3380, §2], with its full chord range
\(0<x<1\) and value \(+\infty\) if the parameters do not exist. Set
\[
 c=\sqrt{8\pi/3-2\sqrt3},\qquad \alpha=2a,\quad\beta=2b.
\]

**Theorem.** The minimum is
\[
   \boxed{\displaystyle
   I_Y(a,b)=\min\left\{\tfrac12F(\alpha,\beta),\
               \tfrac12 C(\alpha,\beta),\ 1+c\sqrt a,\ 2\right\}.}     \tag{1}
\]
Every score attaining the minimum contributes the indicated type, and
these are all the minimizers:

1. Half a standard planar double bubble of areas \(\alpha,\beta\), cut
   along the line of centers and placed with that line on the wall.
2. Half the unit-period symmetric pair of [3380], with the wall as
   its longitudinal reflection axis. The two separators have their
   midpoint on the wall.
3. A lens of area \(a\) inserted in the interface of the wall band
   \(0\le u<b+a/2\) and the exterior, leaving area \(b\) in the band.
   Center the lens on the original interface; its shape is
   \[
       r[B_1(e_u/2)\cap B_1(-e_u/2)],\qquad r=2\sqrt a/c ,
   \]
   where \(B_1(w)\) is the unit disk about \(w\).
4. Two successive bands in either order, measured from the wall,
   of widths equal to their areas.

Include all angular translations and reflections and permutations of
equal areas. For circumference \(h\) apply (1) to \(a/h^2,b/h^2\)
and rescale lengths by \(h\).

This surface is not the infinite strip of [C, Corollary 6.5]. Its wall
is a single circle. In particular reflecting a minimizer across that
wall need not give an unrestricted minimizer on the full cylinder.
Our proof instead uses comparison at a pair of areas maximizing a gap,
as in [3390], and analyzes the doubled network with its symmetry
retained.

## 1. A benchmark with an auxiliary straight-separator trial

We use doubled areas and costs. Write \(T=\alpha+\beta\) and
\[
 \lambda=\pi/6,\qquad m=\pi/3-\sqrt3/2,\qquad h_0=\pi/3+\sqrt3/2 ,
\]
\[
 L=2+\sqrt2\,c\sqrt\alpha,\qquad Q=h_0+2T,\qquad
 J=\min\{F(\alpha,\beta),C(\alpha,\beta),L,4,Q\}.
\]
We prove \(2I_Y\le J\), including the fit of any tying shape. The
extra score \(Q\) is only a convenience to control planar diameter.

**Straight-separator trial.** If \(T\le m\), comparison with two disks
gives \(F\le2\sqrt{2\pi T}<Q\), the last inequality being closest at
\(T=m\) on this interval. Otherwise take \(1/2\le y<1,\ z=1-y\),
\[
        x=T-m(y^2+z^2)>0,\qquad
        \alpha=xz+m z^2,\qquad \beta=xy+m y^2 .
\]
The smaller-area expression varies continuously from \(T/2\) to zero,
so such parameters exist. Draw a chain with two straight transverse
separators of length \(x\) at angular positions 0 and \(y\), centered
on \(u=0\), and outer arcs of half-angle \(\lambda\) on both sides
over the intervals of lengths \(y,z\). The arcs are graphs outside
the endpoint columns. Circular segments give the displayed areas.
Keep the upper half. The doubled cost is
\[
                2\pi/3+2x=Q-m(y-z)^2\le Q.                        \tag{2}
\]
This trial is not assumed stationary.

**Plane.** We claim that \(F\le L,4,Q\) implies \(F<\pi\).
Otherwise set \(P=F\in[\pi,4]\),
\[
                  T_0=(P-h_0)/2,\quad t=(P-2)/(\sqrt2 c).
\]
We have \(T\ge T_0,\ \sqrt\alpha\ge t\), and \(t^2<T_0/2\)
throughout this interval by concavity of \(T_0/2-t^2\) and the two
endpoint checks. Planar isoperimetry for the two labels and their
union gives
\[
       P\ge\sqrt\pi(\sqrt T+\sqrt\alpha+\sqrt{T-\alpha})
         \ge\sqrt\pi(\sqrt{T_0}+t+\sqrt{T_0-t^2})>P .
\]
For the second inequality use \(\alpha\le T/2\), then monotonicity
in \(T\) at fixed \(t\). For the last, the difference from \(P\) is
concave on the interval and exceeds \(1/10\) at both endpoints.
Thus a winning planar bubble has diameter less than one by
[C, Proposition 5.1.1]. Its indicated half fits on \(Y\).

**Chain.** A finite score \(C\) is feasible by the construction of
[3380, §2] with the transverse coordinate \(u\) and axial coordinate
\(s\bmod1\), cut along its reflection axis \(u=0\). In particular the
two separators bow symmetrically across this axis; they are not
generally straight.

**Lens and bands.** Two successive bands always cost 2. If \(L\le4\),
the lens span \(\sqrt3 r\le2\sqrt3/c^2<1\). If also \(L\le F\)
its center height \(b+a/2\) exceeds its half-width \(r/2\). Indeed
otherwise \(b\le t/c-t^2/2\) for \(t=\sqrt a\le2/(3c)\), since
\(b\ge a\). Comparison with disks gives
\[
 F/2-(1+ct)\le \sqrt{2\pi}\big(t+\sqrt{t/c-t^2/2}\big)-1-ct<0 .
\]
The last expression is increasing on this interval and its value at
the right endpoint is \((4\sqrt{2\pi}/c-5)/3<0\).
Replacing the chord of the lens by its two arcs adds \(c\sqrt a\)
to length 1 and removes area \(a/2\) from the original band.

This proves \(2I_Y\le J\). All elementary strict constant comparisons
here and below follow for example from \(3.14159<\pi<3.14160\) and
\(1.73205<\sqrt3<1.73206\).

### The benchmark is continuous and nondecreasing

View \(J\) as a symmetric function of both positive areas, sorting
before evaluation. It is continuous and nondecreasing in each. The
planar score is increasing [F, Corollary 2.10]. For the chain the
inverse chart in [3380, §2] is nonsingular and the area derivatives
are positive by [3390, §2.2, (4)] at fixed period. These statements
include smooth one-sided continuation to the diagonal. It remains
to rule out a winning chain approaching a missing chart endpoint at
a limiting positive area pair.

Write
\[
 j(\theta)=\theta/\sin\theta,\quad
 M(\theta)=(\theta-\sin\theta\cos\theta)/(2\sin^2\theta),\qquad
                     j(0)=1,\quad M(0)=0.
\]
In [3380] the parameters are \(0<x<1,\ y+z=1,\ 1/2\le y<1\),
\[
 \delta=\arctan\frac{y-z}{\sqrt3+2yz/x},\qquad v_\pm=\lambda\pm\delta,
\]
\[
 \begin{aligned}
 \alpha&=xz+z^2 M(v_-)+x^2 M(\delta),\\
 \beta&=xy+y^2 M(v_+)-x^2 M(\delta),\\
 C&=2[xj(\delta)+yj(v_+)+zj(v_-)].
 \end{aligned}                                                     \tag{3}
\]
At \(x\to1\) the limiting score exceeds 4 since \(y\ge1/2\) and
\(j(v_+)\ge j(\lambda)>1\). At \(x\to0,y\to1\) the smaller mass
vanishes. At \(x\to0\) with limiting \(y<1\) the masses tend to
\(m(z^2,y^2)\), so the planar score at the limit is at most
\(2\sqrt{\pi m}<2j(\lambda)\), the limiting chain score. At
\(y\to1\) with limiting \(x>0\), the smaller mass tends to \(x^2m\),
and
\[
               2+\sqrt2\,c x\sqrt m
                           <2[j(2\lambda)+xj(\lambda)].
\]
Thus the lens score beats that limiting chain. These exclusions allow
us locally to take the minimum of the continuous nondecreasing
branches that are available, giving the assertion.

## 2. Existence and regularity at the free wall

Here \(P\) denotes the actual, not doubled, cost. We record the
compactness and reflection details because a free wall is not the
same as a second end.

For a finite-cost competitor let \(D\) be the union of the two finite
labels. Its relative perimeter is at most \(P\). The set of heights
where \(D\) occupies positive length on the horizontal circle has
measure at most
\[
                          a+b+P/2 .                               \tag{4}
\]
Full levels use area density 1 and each mixed level costs at least
two angular jumps. In particular there are arbitrarily high empty
levels where the slice agrees with both traces and the circle carries
no perimeter, by BV slicing [BV]. Cutting there and filling above by
\(X\) adds no perimeter.

For a minimizing sequence we may compress the heights to a common
bounded interval, allowing vanishing area errors. Here are details.
Cut at a typical empty height \(H\) with discarded area below
\(\epsilon\). On \([0,H]\) let \(Z\) be the measurable set of good
empty levels and choose an open neighborhood of \(Z\) of excess
length at most \(\epsilon\), by outer regularity. In its disjoint
intervals choose finitely many pairs of levels of \(Z\) cutting out
all but at most \(\epsilon\) of the length of \(Z\): retain enough
intervals and in each use points near the infimum and supremum of
\(Z\) there, ignoring zero-measure intersections. Delete the intervals
between each pair and translate the remaining strips together.
The matching empty traces add no perimeter, and the extra area lost
is at most \(\epsilon\). The remaining height is bounded by (4) plus
\(\epsilon\), since all but a null set of unoccupied levels were
good. This gives a bounded minimizing sequence with areas converging
to their targets. BV compactness and lower semicontinuity give an
actual minimizer. The same argument gives lower semicontinuity of
\(I_Y\) for varying positive target areas.

Every minimizer has bounded occupied support. Two smooth vector fields
compactly supported in the open cylinder give independent first
variations of the two finite areas. Otherwise a nonzero linear
combination of those indicators would be distributionally constant,
impossible since all three labels occur. Their flows thus restore
small area errors at cost at most a constant times the errors, by
the inverse function theorem and smooth distortion bounds. If a
tail beyond an arbitrarily high typical empty cut has positive area
\(\eta\to0\), removing it saves at least
\(\min(2,2\sqrt{\pi\eta})\): extend that tail union by zero to the
whole cylinder. Either it occupies almost every angular coordinate
and axial slicing costs at least 2, or cut at an empty typical angular
coordinate and use planar isoperimetry. The \(O(\eta)\) cost of
restoring its areas below the cut is smaller, a contradiction.

Reflect across \(u=0\) to the full cylinder
\(Z_1=(\mathbb R/\mathbb Z)\times\mathbb R\), retaining the names
of the labels. The doubled partition has area pair \(\alpha,\beta\)
and cost \(2P\), since the two traces agree. It is locally a
\((\Lambda,r_0)\)-minimizing cluster in flat charts, with constants
allowed to depend on the neighborhood. Indeed the two correcting
flows just described can be chosen away from any given point: the
punctured open cylinder is still connected. For a sufficiently small
local change of labels, restoring the area errors outside the patch
costs at most \(\Lambda\) times the measure relabeled. For a patch
crossing the wall apply this comparison in each half separately,
reflecting the lower half back. The original partition has no seam
cost and any new seam only increases the competitor cost. This proves
the asserted local inequality.

Consequently [CLM, Definition 5.1 and Theorem 5.2] give a locally
finite network of \(C^{1,1}\) arcs with only triple junctions of
\(120^\circ\). The network is finite by bounded support. Three distinct
labels meet at every junction, since all three intervening sectors are
pairwise adjacent. No junction is on the wall: reflection fixing a
junction would have to preserve three distinct sectors individually.
A wall contact is therefore a regular edge point. Its tangent is
perpendicular to the wall since a tangent parallel to the wall would
interchange its two labels under reflection.

In the interior use the independent area corrections as Lagrange
multipliers: the first variation of cost is \(p_1\,da+p_2\,db\)
for constants \(p_1,p_2\), called the finite pressures, with exterior
pressure 0. This follows by correcting a first-order area-preserving
variation to an exact one without changing its first derivative.
The curvature of a directed edge is the pressure of its left label
minus that of its right label, with positive sign for a positively
oriented circle. This follows by local normal variation and holds
also on the doubled arcs by reflection. They are circular or straight,
continuing smoothly through the wall. We will use this regularity
also for any equal-cost competitor. We do **not** assert global
minimality of the doubled cluster among unrestricted cylinder clusters.

## 3. Two direct reductions

Say that a region wraps if it contains an ambient-essential loop.
We use the regular open representatives and, for a union obtained
by filling shared interfaces, its compact closure. Loops can be
pushed into the interior of the relevant surface with boundary.
Every wrapping open region contains a simple essential loop: split
a generic loop at a crossing, retaining a noncontractible loop, then
smooth and repeat. On a cylinder such a simple loop is primitive and
separates the two ends, by the Jordan curve theorem after adding the
ends as two points.

### 3.1. A finite label wraps

A wrapping finite label in the double also wraps in the original:
fold the loop to \(u\ge0\), preserving angular winding, and push
slightly off the wall in the same label. Cut along a simple essential
loop inside this finite label in \(u>0\), calling that label \(D\)
and the other finite label \(B\). Fill the opposite side by \(D\)
in each piece, with the lower piece extended to \(Y\) and the upper
piece to \(Z_1\) by extending below the wall as well. The cut has
a collar in \(D\), so the costs add without a new interface.
Write \(v_-,v_+\) for the respective areas of \(B\). Then
\(v_-+v_+\ge a\).

On the lower piece the single-label relative perimeter of \(B\)
gives a lower bound
\[
                       \min(1,\sqrt{2\pi v_-}).
\]
Indeed reflect and apply the cylinder estimate of §2. At cost 1 for
\(v_->1/(2\pi)\), equality of this single-set bound forces a wall
band: all cost of its double is already spent in axial variation,
so there is no angular variation and the line profile has just two
jumps.

On the upper piece the two ends are pure \(D,X\), respectively,
and \(B\) is bounded. The lower bound there is
\[
                          1+\min(1,c\sqrt{v_+}).                  \tag{5}
\]
This is the two-ended argument of [3376, §3], here with circumference
one. For clarity give \(D,B,X\) the constant fields
\(-e_u/2,0,e_u/2\). Total end flux is 1. On a \(D,X\) interface
the compensating flux is at most its length, and at \(B\) it is at
most \(|\nu_u|/2\) per unit length. The cost is therefore at least
\[
            1+\int_{\partial^*B}(1-|\nu_u|/2)\,d\mathcal H^1 .
\]
If almost every angle is occupied by \(B\), this integral is at
least 1 by axial slicing. Otherwise unwrap at a typical empty angle.
The integrand dominates the support function of
\(W_0=B_1(e_u/2)\cap B_1(-e_u/2)\), by the two unit disk inequalities.
The planar Wulff inequality gives at least
\(2\sqrt{|W_0|v_+}=c\sqrt{v_+}\), as in [3376].

At equality in (5) the same flux signs determine the rest of the
partition. In the full-projection case, \(|\nu_u|=1\) on the boundary
of \(B\) almost everywhere and \(B\) already accounts for both units
of cost, giving consecutive strips \(D,B,X\). Otherwise for \(v_+>0\)
the Wulff equality case gives one translated dilate of \(W_0\);
its span is less than 1 since \(c\sqrt{v_+}\le1\). The lower and
upper lens arcs must border \(D\) and \(X\), respectively, and the
\(D,X\) interfaces have normal \(e_u\) out of \(D\). Thus the
indicator of \(X\) is nondecreasing in \(u\), and its angular
distributional derivative equals that of the region above the upper
lens graph, extended by the chord height outside the lens projection.
The difference of indicators depends only on \(u\) and vanishes along
almost every axial line through the lens by monotonicity. Thus \(X\)
is precisely this upper region, giving the stated lens construction.
For \(v_+=0\) equality gives a single straight separating circle
by the same flux.

Combining the bounds gives at least
\(\min(2,1+c\sqrt a)\ge J/2\). If both \(v_-,v_+>0\),
the first comparison is strict: either a cap at 1 is reached and
there is an additional positive term, or use
\(\sqrt{2\pi}>c\) and strict subadditivity of the square root.
When \(v_-=0\) equality requires that the lower piece be pure \(D\),
and the upper gives ordered bands or a lens with \(v_+=a\).
When \(v_+=0\) equality is possible only at total cost 2, with
\(v_-\ge a\ge1/c^2>1/(2\pi)\). The lower \(B\) is a wall band
and the upper \(X\) starts at a single horizontal circle. There can
be no other interfaces in the lower piece: its full cost is the
boundary of that band, and it has a \(D\)-collar at the cut. Thus
these too are the stated ordered bands.

### 3.2. The doubled finite union does not wrap

Write \(U\) for the doubled finite union with its shared interfaces
filled, taking the closure. By regularity this is a compact surface
with boundary, possibly disconnected. If no component wraps, each
component lifts to the plane, embedded since projection back gives
the original inclusion. Place the finitely many lifts disjointly.
This yields a planar competitor of areas \(\alpha,\beta\) and cost
\(2P\ge F\ge J\). Equality requires the planar standard double bubble
[F, QM], in particular a connected filled union. Reflection in the
wall acts on its lift by a reflection of the form
\((s,u)\mapsto(s+n,-u)\); its square preserves the compact lift,
so \(n=0\). The only reflection line preserving the two planar
labels individually is their line of centers, giving type 1.

## 4. A maximum-gap argument for the remaining topology

Keep the circumference fixed and put
\[
                      G(a,b)=J-2I_Y(a,b)\ge0 .
\]
This is upper semicontinuous by §§1–2. In any case not covered
by §3, each doubled finite component develops into the plane:
the inclusion of its closure has trivial fundamental group image
since loops push into the interior, and the lifting criterion applies.
The closure is a compact embedded surface with boundary and corners,
since at each boundary point its label has just one sector.
Planar isoperimetry thus gives lower bounds
\(2\sqrt{\pi\alpha},2\sqrt{\pi\beta}\) for the two doubled label
perimeters, including disconnected labels. The doubled exterior
perimeter is at least 2: a simple essential loop in \(U\) separates
the ends, and each end component of \(X\) has an essential boundary
circle. Equivalently each axial line meets the interior of \(U\)
because of the loop, so slicing costs at least two jumps of the union.
Thus
\[
                  2I_Y\ge1+\sqrt\pi(\sqrt\alpha+\sqrt\beta).       \tag{6}
\]
If the supremum of \(G\) is positive, take a sequence approaching
that supremum. It eventually avoids §3, since those cases give
\(G=0\). By (6) and \(J\le4\), the larger mass stays bounded.
Also \(J\le\min(2\sqrt\pi(\sqrt\alpha+\sqrt\beta),L)\), so (6)
implies \(G=O(\sqrt\alpha)\) as \(\alpha\to0\): average those
two upper bounds. Hence the smaller mass stays bounded away from
zero. A positive maximum is attained at a positive pair. If instead
the supremum is zero, every positive pair is maximizing.

It therefore suffices to prove the asserted list and \(G=0\) in
the remaining case at a maximizing pair. This will first rule out a
positive supremum, then classify all ties. Fix such a pair and a
minimizer with wrapping \(U\) but no wrapping finite label.

**No bounded exterior component.** In the original half-cylinder
one could fill any bounded component of \(X\) by a neighboring finite
label sharing an arc of its boundary. The perimeter drops strictly
and that finite area increases. By the monotonicity in §1 this
strictly increases \(G\), impossible. Thus the original exterior is
connected, since it contains all sufficiently high levels. In the
double the two ends are separated by a loop in \(U\), so the exterior
cannot meet the wall. In fact its closure misses the wall: if it
touched there, §2 would give an open interval of the wall on the
exterior side of the transverse interface. Thus the wall is in the
interior of \(U\), and the doubled exterior consists precisely of
two annular ends, possibly with compact obstacles at this stage.

**Connected union and disk cells.** The component of \(U\) containing
the wall is essential. No disjoint component can contain another
essential loop, since there would then be an exterior component
confined between the two components (consider a collar facing the
wall on the near essential boundary of the second component).
Any other component in \(u>0\) can be translated toward the wall
until first contact with a stationary component, moving its reflection
as well. It must meet an obstacle before reaching the wall, which has
a whole collar in the main component. Areas and perimeter do not
change before contact.

Here and below such first contact contradicts minimality and regularity,
as in [3380, Appendix A, §2]. The moved regions converge in measure
at first contact, preserving areas. An overlap of positive length
lowers the perimeter since the coincident interfaces can count at
most once; otherwise the meeting leaves at least four incident
half-arcs, including in tangential contact, impossible by §2.
The arcs are circular or straight, so distinct germs persist as
genuine interfaces up to isolated contact unless an overlap has
already occurred. Thus \(U\) is connected. It is an annulus: cap
the two cylinder ends by points to obtain a sphere, where the two
complementary components of a connected compact subsurface are
disks, here one at each end.

The planar lift of each finite cell (a connected component of a finite
label) is a disk possibly with holes. Each inner Jordan disk projects
injectively: its boundary lifts are disjoint and proper nesting of
translates is impossible by equal area. To remove a hole, slide the
disk and all its contents horizontally inside the outer lifted disk
of its surrounding cell, filling behind it with the surrounding label.
Move the reflected disk with it. If the hole meets the wall it is
reflection invariant and the horizontal motion respects that symmetry;
otherwise the two disks stay in opposite open halves. Indeed a
reflection-invariant finite cell meeting the wall has a lift fixed
by wall reflection by the compactness argument of §3.2, so its
inner disks are fixed or occur in disjoint pairs. If a cell is
disjoint from the wall, its lifted outer disk stays in the same
half as its boundary. The horizontal slide reaches a first contact
in finite time because the enclosing lifted disk is bounded. The
same contact argument excludes this, so every finite cell is a disk.

## 5. The symmetric annulus

Each component of the outer boundary of \(U\) has vertices. Otherwise
its collar on the finite side would wrap in one finite label.
No vertex-free finite separator circle is possible either: its
two disk cells would form a sphere. The two other labels alternate
around each disk. Make a graph with a vertex for each finite disk
and an edge for each separator between finite labels. The gluing
intervals on each disk are disjoint including their endpoints, since
the exterior edges intervene. Thus the graph is connected and
unicyclic by the annulus Euler characteristic. Equivalently the
annulus retracts to a spine of these disks joined along the intervals.

**No leaves.** A leaf \(D\) would be a digon with one edge against
a finite neighbor \(B\) and one against the exterior. The disk
cannot meet the wall: it would be fixed by reflection, so its
exterior edge would be invariant and would meet the wall.
The whole digon and the two neighboring exterior arcs of \(B\)
are thus on one side of the wall; their reflections lie on the
other side. The two neighboring arcs are distinct since \(B\)
cannot itself be a leaf of a connected unicyclic graph.

For detail, develop this local configuration on the plane as in
[3380, Appendix A, §5]. Let \(p_D,p_B\) be the pressures relative to
the exterior. They are nonnegative: increasing either area alone by
\(\epsilon\) using the flows of §2, maximality of \(G\) gives
\[
      0\le J(\text{new})-J
             \le2(I_Y(\text{new})-I_Y)\le2p_i\epsilon+o(\epsilon).
\]
Gauss–Bonnet on the digon gives \(p_D>0\). At a junction \(q\)
let \(n_D,n_B\) point inward to the respective cells normally to
their exterior arcs and \(n\) point into \(D\) normally to the
shared arc. The \(120^\circ\) condition gives \(n_D-n_B=n\).
Consequently
\[
           p_B q+n_B=(p_D q+n_D)-((p_D-p_B)q+n)
\]
has the same value at both endpoints by the curvature law.

If \(p_B>0\), the two neighboring exterior arcs of \(B\) therefore
belong to the same circle. Rotate the digon about its center,
shortening one adjacent arc and extending the other along that
circle. Their total length is constant because they have the same
orientation around the center when \(B\) lies to the left.
The digon area is unchanged, and so is the total finite area:
the exterior digon edge has zero net normal flux since its endpoints
are equally distant from the rotation center (integrate the derivative
of half the squared distance along that edge). If \(p_B=0\), the two
adjacent arcs are straight. The two digon edges have equal radii
\(1/p_D\); the vector \(n_B\) is \(p_D\) times the difference of
their centers and is perpendicular to the common chord. Thus the
adjacent arcs are on one line. Translate the digon along that line
instead. Again equal lengths are gained and lost and the exterior
edge has zero net normal flux because the translation is parallel
to its chord.

Do the reflected motion simultaneously. The adjusted exterior arcs
do not cross the wall, and the moving digons and all other edges
remain disjoint except for their intended incidences up to first
contact. Such an event occurs at latest when the shortening arc is
exhausted. A collision with the wall also produces a contact in the
double. As in §4, overlap lowers cost, and isolated contact violates
regularity; in particular collapse of an adjacent edge between two
junctions leaves four incident arms unless an overlap has occurred.
This rules out a leaf.

**The cycle and its axis.** The unicyclic graph is now a cycle of
\(2n\) alternating quadrilateral disks, allowing two distinct edges
for a cycle of length two. Each separator joins the two boundary
loops of the annulus: cutting it leaves a connected path of disks,
whereas an arc in an annulus from one boundary circle back to itself
separates. Each disk thus has one exterior edge on each side.
Both finite pressures are positive, since otherwise a disk of least
pressure would have nonpositive smooth turning, but four corners
leave \(2\pi/3\) of positive turning.

Reflection acts on the cycle preserving its cyclic orientation:
the map from its first homology to cylinder homology is an isomorphism
by primitive annular winding and is equivariant. For instance realize
the cycle by crossing the separator intervals successively inside
the disks; the path class is independent of those choices. Reflection
has a fixed disk, since a generic point on the wall is in a finite
cell. Thus every disk and every separator is fixed. Lifting a fixed
separator to the plane gives a reflection across the lifted wall
preserving the compact arc (no added angular translation, since
squaring would preserve the arc by a translation). Its endpoints
are mirror images. Hence all separator chords are perpendicular
to the wall with the same direction when oriented from the lower
to the upper boundary.

Apply [3380, Appendix B, §2] to this **stationary** annulus. In its
notation the vector
\[
      [p_1 l_j-2\cos(\lambda-d_j)]\,u_j
\]
is constant across all separators, where \(p_1\) is the higher
pressure, \(l_j,u_j\) are chord length and direction, and \(d_j\)
is separator half-turn. The signed coefficient is strictly increasing
in \(l_j\). Since the directions coincide, all lengths and half-turns
are equal, **even if the vector vanishes**. The two exterior turns
of each cell agree by reflection. As in the rectangle calculation
there, the vertices form rectangles; on the higher-pressure cell
the outer half-angle is \(\lambda-d_j>0\), and on the other it is
\(\lambda+d_j\). The exterior chords are parallel to the wall.
Their orientations along a chosen boundary agree by the junction
angles, and primitive winding gives exactly \(n\) repeats of one
symmetric pair with period \(1/n\).

Normalize one pair to unit period by multiplying lengths by \(n\).
Its total area is \(nT\) and its perimeter is precisely \(2I_Y\).
The area and length formulas give, as in [3380, Appendix B, §6],
\[
                          2I_Y>2nT+\pi/2 .
\]
Indeed for \(0<d<1,\ 0\le\theta\le\pi/2\),
\[
          d j(\theta)-d^2 M(\theta)
                       \ge\int_0^d\sqrt{1-t^2}\,dt ,
\]
by differentiation, with minimum at \(\arcsin d\). Apply this for
the two complementary axial chords in (3); strict concavity of the
integral as a function of \(d\) gives sum greater than \(\pi/4\),
and the separator contribution to half-perimeter minus area is
nonnegative. For \(n\ge2\) this gives
\[
         2I_Y>4T+\pi/2\ge2\sqrt{2\pi T}\ge F\ge J ,
\]
impossible. With \(n=1\), the perimeter bound \(2I_Y\le4\) forces
\(x<1\) by (3). The curvature balance and mass order then give
exactly the chart of [3380, §2], with midline the wall. Thus
\(2I_Y=C(\alpha,\beta)\ge J\), giving the stated half-chain.

## 6. Conclusion

The maximum-gap argument now gives \(2I_Y=J\) at every positive area
pair. Every minimizer has one of the four asserted forms by §§3–5.
If \(Q\) ties, (2) must be an equality, so \(y=z=1/2\), and the
trial is precisely the symmetric chain with straight separators:
\(x=T-m/2>0\) and \(Q\le4\) forces \(x<1\). Hence dropping \(Q\)
changes nothing. The fit checks of §1 realize all four types at
their scores whenever they tie the minimum, proving (1).

For example \(a=b=1\) gives ordered bands alone: the planar and
lens scores exceed 2 and \(T=4\) is beyond (3), since
\(x<1,\ M(v_\pm)\le M(\pi/3)<1\). The doubled configuration
costs 4, whereas three parallel interfaces on the full unit cylinder
cost 3. This illustrates why reflection alone is not a proof of the
result.

## References and scope

* [C] J. Corneli et al., [The Double Bubble Problem on the Flat Two-Torus](https://arxiv.org/pdf/math/0308262),
  especially Proposition 5.1.1, §§5.2 and 7.2, Corollaries 6.3 and 6.5.
* [F] J. Foisy et al., [The standard double soap bubble in R² uniquely minimizes perimeter](https://msp.org/pjm/1993/159-1/pjm-v159-n1-p03-p.pdf).
* [QM] M. Cicalese, G. P. Leonardi and F. Maggi,
  [Sharp stability inequalities for planar double bubbles](https://arxiv.org/pdf/1211.3698), §1.
* [CLM] M. Cicalese, G. P. Leonardi and F. Maggi,
  [Improved convergence theorems for bubble clusters. I. The planar case](https://arxiv.org/pdf/1409.6652),
  Definition 5.1 and Theorem 5.2.
* [BV] L. Ambrosio, N. Fusco and D. Pallara, *Functions of Bounded Variation and Free Discontinuity Problems*, Oxford, 2000.
* [3376] [Double bubbles on the infinite flat Möbius strip: a sharp band threshold and the two outer regimes](https://github.com/blakestone-x/math/blob/5939a4f3303acb9f6304015e9968c2cbcd2015de/Square-Partitions/mobius-double-bubble-band-threshold-3376/theorem.md), especially §3 and its Wulff reference.
* [3380] [The double-bubble problem on the infinite flat Möbius strip](https://github.com/blakestone-x/math/blob/2da281b572d1ff821f6cacc63ed1f1974ffeaf7b/Square-Partitions/flat-mobius-double-bubble-classification-3380/theorem.md),
  including Appendix A (contact and leaf arguments) and Appendix B
  (stationary annular chain geometry).
* [3390] [The double-bubble problem on every flat Klein bottle](https://github.com/blakestone-x/math/blob/8db01241b02540ecb101ed4e474271d47cb45830/Square-Partitions/flat-klein-bottle-all-double-bubbles-3390/theorem.md),
  especially §2.2 and the maximum-gap method of §6.

The formula concerns a single free circular wall, not a finite-height
cylinder with two free walls. No priority, external peer review or
formal verification is asserted.
