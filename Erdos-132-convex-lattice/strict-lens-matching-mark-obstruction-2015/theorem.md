# A strict lens cover and the cost of an unsupported contact

Let a finite planar set have largest three distinct lengths
D>1, 1 and d<1. Suppose its diameter graph consists of f≥4
disjoint edges and isolated vertices. Write A for the 2f active
endpoints in cyclic order and K_r for the intersection of the
closed radius-r disks centered there. As in the
[matching barrier](../diameter-matching-circumradius-barrier-1926/theorem.md),
d exists, d≥D/√2, and each active vertex has its mate f
steps away. All active sides have length ≤d. The boundary
of K=K_1 has positive closed unit arcs C_T centered at T,
meeting consecutively at junctions J(P,T). The radial step
R_T at unit distance from T toward its mate is interior to C_T.
Use pair names for lengths.

Fix consecutive P,T and their mates P′,U respectively,
so the cyclic order is

    … P T … P′ U …,       PP′=TU=D.

A T-single X means an actual site on the open arc C_T.
Here we consider sites between R_T and J(P,T), with both
ends excluded. Reflection treats the other half, and R_T
itself is strictly within d of every Y in K_d by convexity
on TU.

**Theorem.** If a T-single X on this half-arc has XY≥d
for even one Y in K_d, then

    UP<d,       XP² > UP² + UX²(1−UP/d),       TP′<1.       (1)

In particular XP>UP. Furthermore,

    X J(P′,U) > d,            Y J(P,T) > d.                (2)

The junctions in (2) need not be selected. In particular
if Y is an actual unsupported site (no diameter or unit
partner), then J(P,T) is not selected. If the opposite
junction J(P′,U) is selected, it must form a unit pair of
isolates with X. In the absence of such unit pairs, the
whole jump has zero selected junctions.

In fact the obstruction to (1) covers a larger region:
whenever X lies strictly outside the side P′U and
XP²≤UP²+UX²(1−UP/d), the entire closed radius-d
lens at U,P′ lies strictly inside the open d-disk at X.

No inequality between 1−d² and D²−1 is assumed.

## Which side and which corner?

Suppose XY≥d with Y in K_d. Then X is outside conv A:
any point of this convex hull other than a vertex is a
nontrivial convex combination in the d-disk at Y, hence
strictly within d. The side across which X lies is P′U.
Indeed the arc from R_T toward J(P,T) lies strictly on
the P′ side of TU after the initial step, by the
junction sign and short-arc order of the
[one-empty proof, §2](../one-double-missing-diameter-jump-1972/theorem.md).
Here the sign and arc order require only that each leg
is at most one, not that other jumps are full. The step
is inside conv A. Every open active side not meeting U
lies strictly inside the unit disk at T by strict convexity,
and of the sides meeting U only P′U lies on the indicated
side of TU. The arc cannot pass through an active vertex,
since K contains none.

First exclude TP′=1, since in that case the
[one-leg junction comparison](../one-missing-cross-leg-1932/theorem.md)
already gives Y J(P,T)<d. Indeed at least one of TP′,UP
is unit, and Y is within d of P′ and U. On C_T the
d-disk at Y contains R_T strictly and would then contain
the entire shorter arc to J(P,T) strictly. This rules
out TP′=1 before the exit test. With TP′<1 there is
exactly one crossing of P′U, so X lies in the open
exterior half-plane, as claimed.

For any T-single X in that exterior half-plane the
[exterior comparison, 1963 (1)](../matching-junction-locality-1963/theorem.md)
at P′,U with witnesses P,T gives

    XP′, XU < P′U.

Indeed P′P=UT=D, the two cross legs and PT are ≤1,
and XP,XT≤1. Thus X projects strictly between U and P′.

Put U=(0,0), P′=(b,0), b=P′U≤d, with T,P above the
axis. For the radius-d lens of U,P′ the unique farthest
point from X is the upper corner

    C=(b/2, √(d²−b²/4)).

A maximum must be on the boundary. A smooth maximum on
the U-circle would have to be its point antipodal to the
direction UX; its first coordinate would be negative,
making its squared distance to P′ strictly larger than
d². On the P′-circle the corresponding first coordinate
would exceed b, giving the same contradiction at U.
The upper corner is strictly farther from X than the lower
one since X lies strictly below the axis.

## The strict comparison

At U, from the positive horizontal ray toward the interior
of the polygon, the rays occur in order

    UP′, UT, UP.

Write their angular coordinates as 0,θ,ψ. This is strict
convex order and 0<θ<ψ<π. Write −κ for the coordinate of
UX, where 0<κ<π/2 by the exterior location and projection.
Both θ and ψ−θ are acute: use TP′≤1<D and TP≤d<D
in the cosine laws at U. Moreover θ+κ<π/2, since
θ+κ<π and the cosine is positive by TX=1<D. Thus
ψ+κ<π. These are oriented statements; there is no
ambiguity from angular wrap.

Write r=UP and w=UX. The ray UC makes angle
φ=acos(b/(2d))<π/2. We have ψ>φ: if ψ≤φ, then
from the cosine law,

    PP′² = b²+r²−2br cos ψ ≤ b²+r²−b²r/d ≤ 1,

since on 0≤r≤1 the convex quadratic has endpoint values
b² and 1+b²(1−1/d), both ≤1. This contradicts PP′=D.
Thus 0<φ+κ<ψ+κ<π. If

    XP² ≤ r²+w²(1−r/d),

then

    cos(φ+κ) > cos(ψ+κ) = (r²+w²−XP²)/(2rw) ≥ w/(2d).

Therefore XC²=d²+w²−2dw cos(φ+κ)<d². The farthest-point
description proves the strict lens cover, including equality
in the hypothesis.

Returning to XY≥d, the lens cover forces the reverse strict
inequality in (1). As X is a single, XP≤d and w≤d. For
r≥d we have

    r²+w²(1−r/d)−d² = (r−d)(r+d−w²/d) ≥ 0,

impossible. This proves (1).

## The two junctions

Since Y belongs to the lens, XC≥XY≥d. The junction J(P′,U)
is its unit-radius analogue on the upper side. To see the
side directly, the U-arc is strictly between the rays to
T's two neighbors and contains the radial step, so lies
in the open interior half-plane above P′U. Hence the
junction lies farther up the perpendicular bisector than C.
X is below the line, giving X J(P′,U)>XC≥d.

On the T-circle the d-disk at Y contains R_T strictly,
and its intersection with the circle is a short closed
arc: Y≠T and d<1 give the cosine threshold
(1+TY²−d²)/(2TY)>0. If J(P,T) were within d, the
shorter arc from R_T to this junction would have every
intermediate position strictly within d, contradicting
XY≥d. This proves the other assertion of (2).

When Y is an actual unsupported site, all its distances
are at most d, excluding J(P,T). If J(P′,U) is selected,
its distance from X is above d but cannot be D since
neither is active, so must be one. These are necessary
conditions only; no converse or unrestricted rarity claim
is intended.
