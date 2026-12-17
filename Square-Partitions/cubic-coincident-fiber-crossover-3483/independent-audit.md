# Independent mathematical audit: coincident axial fiber supports

**December 17, 2026. PASS, as scoped.** Reviewed the exact 13,926-byte
manuscript with SHA-256
`2ce87f3f35fbe17f4c11e3191e426b026d5effa86a313a2a296643d56a85623d`.
This is an internal independent reconstruction, not an external referee
report, a formalization, or an unrestricted three-torus classification.

## 1. Slicing and defect

On the reduced boundary of the union, the norm of
\((|\nu_x|,-\nu_y)\) is one. Projection has first component
\(N_E\,dy\) by slicing and remaining components \(Ds\) by
distributional testing. The pushed area thus dominates the norm of
this vector measure, including the full singular variation. The
separate \(A,B\) interface is disjoint from that reduced boundary
up to surface-null sets and contributes at least its projected
count. On mixed fibers the two alternatives are indeed at least
\(1+\sqrt{4+d^2}\) and \(\sqrt{16+d^2}\), \(d=|\nabla s|\).
For each \(p\in[0,1]\) both dominate \(pd+G(p)\); the switch
is exactly \(\sqrt3/2\). On a partial one-label fiber the missing
unit can cost at most one, and on a pure one-label fiber the
missing two transitions cost at most two. Neither changes the
singular measure inequality. This gives the sign and coefficients
of the claimed estimate (A) separately for each axis.

## 2. Weighted coarea, plateaus, and the certified comparison

For bounded nonnegative weights \(p(v)\le1\) the weighted
level-perimeter measure has absolutely continuous density
\(p(s)|\nabla s|\) and singular part dominated by \(|D^s s|\),
by BV coarea and monotone primitives. No differentiability of the
rank map is needed. On interior atoms the gradient vanishes a.e.;
the value \(K(0)=3\) pays the full skipped interval since \(G\le3\).
Off atoms the decreasing rearrangement has the same distribution
and its rank equals the argument a.e., by the two one-sided
distribution values. The omitted pure endpoints use exactly their
separate baseline costs. Affinity therefore gives \(T(\mu)\) even
for a discontinuous distribution or a negative affine witness.

The expression obtained is exactly twice equation (6) of
[the axial half-support comparison](https://github.com/blakestone-x/math/blob/0beb5050bd97c8e516f352088d7caa6c6a42ba57/Square-Partitions/cubic-half-support-crossover-and-separation-3478/theorem.md).
I checked the literal theorem, checker and replay hashes against
those given in the paper, including the same mean interval, range
rectangles, analytic corner, and the factors attached to both
branches. A fresh execution of the cited unmodified checker with
assertions enabled reproduced the published transcript: 1,468 and
1,756 exterior rectangles, four analytic boxes in each list, least
strict gaps 5,591 and 3,120,305 at scale \(10^8\) before doubling.
At \(r=0,R=1\) the interior has full area; \(K(d)>3\) for
\(d>0\) and the singular charge forces constancy at equality.

In the central range the level-dependent offset \(2v\) gives
\(2\mu\) including the core. The perimeter term integrates to
\(2\int_0^1\sqrt{1-v^2/4}\,dv=\pi/3+\sqrt3/2\).
Equality forces actual level perimeter two a.e. since the weight
is positive. On a null set carrying the singular part, the strict
inequality \(p(v)<1\) throughout the open level interval rules
out every nonzero singular variation, including jump variation.
There is no exceptional contribution from the single endpoint
\(v=0\) in coarea.

## 3. Equality and passage from lengths to labels

For \(0<s<1\) in the central equality case the supporting slope
lies strictly above the switch. The first branch then has strict
intercept loss, and the second has equality only at
\(d=8\sqrt{1-s^2/4}/s\). Hence \(N_E=4,N_{AB}=0\) there.
On the core \(N_{AB}=2\), with exact projection, and outside
the support no area survives. No projected singular interface
area can be hidden by cancellation: the norm bound and each
discarded nonnegative measure must all be equalities.

The two pure sets have positive measure. The gradient equation
rules out interior atoms, and the truncation argument rules out
a skipped open interval. Thus almost all intermediate superlevels
are bands in the strict scalar plateau. Nesting fixes their axis.
The resulting absolutely continuous circle profile has a core
and support separated on each side by a monotone tail. Measured
from a zero tip, its tail coordinate at level \(v\) is
\[
 \int_0^v \frac{w\,dw}{8\sqrt{1-w^2/4}}
       =\frac{1-\sqrt{1-v^2/4}}2 .
\]
This gives equal tail widths and prevents sliding of level
centers. The two tails together contain area
\(\pi/6-\sqrt3/4\), yielding the stated core width.

Equality in the vector norm fixes the reduced-boundary direction
on each mixed slice. In particular the passive component vanishes.
Each small label there has two outside endpoints and no mutual
transition, so the signed projected derivative of its length is
\(s'/2\) and the absolute flux is \(|s'|/2\). The length tends
to zero at a tip by domination by \(s\), hence equals \(s/2\).
Local slice Lipschitz continuity away from the tip follows by
integrating the absolute flux. In an overlapping local lift the
two endpoint motions have absolute speed \(|s'|/4\), forcing
their center to be fixed. The possibly unbounded tail derivative
near the tip is integrable, and zero length gives the unique
empty trace. At the core ends no projected singular area remains,
so the traces coincide for each label, not just for their union.
Core separators are fixed by exact projection; the limiting
half-intervals are complementary and aligned with both tails.
In the tail coordinate \(t\), the half-width of one small interval
is \(\sqrt{t(1-t)}\), exactly the radius-\(1/2\) arc asserted.
At the noncentral corner the only equality mechanism is instead
constant thickness and three axial jumps, with zero transverse
derivatives on every interface. The model tie adds no further
case.
