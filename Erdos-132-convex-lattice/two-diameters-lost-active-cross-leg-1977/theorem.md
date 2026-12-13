# Two independent diameters: one lost active leg across an empty cut gap

Let n distinct planar sites have largest distinct distances D>1 and one.
Suppose the entire diameter graph consists of exactly two disjoint
edges and isolated vertices. Let A be their four endpoints, F the
other sites, and cuts the unit pairs within F. Use the
[component notation](../unit-cut-diameter-component-ledger-1960/theorem.md).

**Theorem.** Suppose n≥19, there is a cut, the cut graph has one nonsingleton
component, all four outer active-to-cut contacts are present, and
exactly one of the two available unit legs within A is absent
(q=g=1, k_A=1, k_C=0). Suppose some site outside A has no unit
neighbor. If μ(1)>n then the third-largest distinct length d exists
and μ(d)≤n.

Thus D and at least one other length occur on at most n pairs each.
This theorem does not address a missing active-to-cut contact.

## The two selected junctions

As in the [fully marked case](../two-disjoint-diameters-fully-marked-cuts-1965/theorem.md),
write H for the strict polygon on A and the cut endpoints. In cyclic
order it is

    P X₁ … X_s R Q Y₁ … Y_t T,

where s,t≥1, PQ=RT=D and, writing pair names for lengths,

    QT=1,  PR=z<1,  PT=x<1,  RQ=y<1,
    QX₁=TX_s=PY₁=RY_t=1.

These are all the outer contacts; the X–Y cut cells form a connected
monotone staircase. Existence of d follows at once. Write c=s+t, I
for the sites outside H having no unit neighbor anywhere, and E for the remaining
sites outside H. These last sites have one or two active unit
neighbors; let S,j be the respective counts. The component ledger
gives

    μ(1)−n=j−|I|,      j≤2.

Thus |I|=1, j=2, n=c+S+7. Both active unit neighbors of a double
in E lie in the same block {P,T} or {R,Q}, since any cut separates
the blocks and strictly crosses every disjoint unit pair. Only the
unit-circle intersection toward the opposite block is feasible
for each pair. For example, at T we have

    ∠PTQ=acos((x²−p)/(2x)) > acos(x/2),       p=D²−1.

The intersection on the other side of PT would have its T-ray at
an angle from TQ given, up to reversal around the circle, by the sum
of these two angles. That sum is between 2π/3 and 3π/2, so the
intersection is farther than one from Q. The reflected statement
holds at Q. Consequently the doubles are the two actual sites
J (supported by P,T) and K (by R,Q).

Write δ=1−d². Subtracting the squared cross lengths from the
squared diameters gives

    2p+δ ≤ 2D²−1−z² ≤ 2xy,

by the scalar product of the vectors along PT and RQ. At T, the
angle between TJ and TQ is

    acos((x²−p)/(2x))−acos(x/2) ≤ p/(√3 x),

since both arguments lie in [−1/2,1/2]. The chord JQ is at
most that angle, and likewise KT≤p/(√3 y). Also at T,

    cos ∠PTR=(x²+D²−z²)/(2xD)>x/2,

so TJ lies strictly between TR and TQ. Hence JR<QR=y, since
TJ=TQ=1. Similarly KP<x. In particular all four distances
JQ,JR,KT,KP are strictly below d. For every B in F we also have

    BJ<max(BR,BQ),     BK<max(BP,BT).                         (1)

Indeed at T all the rays in question are in the open semicircle
about TR since R is the diameter mate. The unit step on the
intermediate TJ ray is strictly closer to B than the farther unit
step on TR,TQ. Extending the TR step out to R cannot decrease the
distance since TB≤1. Reflect at Q for the other comparison.

## The d-disk at the unsupported site

Projecting J,K on the line from T to Q and using TJ=QK=TQ=1,

    d≥JK≥1−(JQ²+KT²)/2 ≥ 1−(3d²−1)²/(12d²).

Here p/x,p/y≤d−δ/(2d)=(3d²−1)/(2d) by x,y≤d and
the scalar product bound. In particular d>.84: we have 3d²>1,
the last expression decreases there, and at .84 it exceeds .85.

We claim that in the d-disk centered at the unique site W in I,
all tight targets in H have pairwise angular separation at most
π/2. Only PQ, RT can violate this, and only if D²>2d². In that
case p>2d²−1, so

    x,y > (3d²−1)/(2d) > .66,
    z² ≥ 1+2p−2xy > 2d²−1 > .64².

For diameter PQ the other two active vertices have angles

    cos ∠PRQ = (z²+y²−D²)/(2zy)
              ≥ (p−x²)/(2zy) > −.36,
    cos ∠PTQ = (x²−p)/(2x) > −1/2.

The first bound follows from z²≥1+2p−2xy and
p−x²>d²−1>−.2944. For RT interchange x,y and the corresponding
vertices (P with R, Q with T). Both remaining angles are therefore
strictly less than 120 degrees at either diameter.

But D²=1+p<1+d²<3d². If both ends of PQ were tight, their
angular separation at W would be less than 120 degrees. The active
vertex on the opposite side of PQ from W would lie in the short
circular cap cut off by PQ. It would see PQ under an angle at
least 180 degrees minus half the central angle, greater than 120
degrees. This follows by the inscribed angle theorem on the minor
arc, extending the segment from P through that vertex to the arc
for an interior point (the angle at the interior point is larger).
This contradiction proves the claim.

As in §2 of the [sparse staircase proof](../two-diameters-sparse-staircase-contacts-1967/theorem.md),
every H vertex has an enclosing unit witness among the cut endpoints
by the four retained outer contacts. The contact rays at W lie in
one arc of width at most π/2 by the claim. If there were three,
the witness at the middle one would be strictly farther than d
from both extremes by the dot product comparison there, hence at
one from all three. Two circles cannot meet three times. Thus
there are at most two W–H contacts at d.

## The supporting arcs without the missing active leg

At P, the ray PJ lies strictly between PR and PQ. Indeed

    cos ∠TPR=(x²+z²−D²)/(2xz)<x/2,
    cos ∠TPQ=(x²+D²−1)/(2xD)>x/2.

Together with the earlier T comparison and their counterparts at
R,Q, this gives the same strict order at every center as in (6)
of the fully marked case. For example at P the rays to

    X₁, R, J, Q, Y₁, T

are in this order in an open semicircle. Every P-single B lies
strictly on the unit arc from J to Y₁. Indeed X₁Y₁=TJ=1, so
the two corresponding disk cuts bound the arc at those two
ends. In particular for any site N≠P,

    BN < max(JN,Y₁N).

Both endpoints are sites without any unit contact to W or to a
distinct member of E. Thus no single has a d-pair with W or
another site of E. Formula (1) excludes WJ,WK as well. Within
E only JK remains.

Formula (1) and the strict opposite-active bounds leave only
JX₁,JY_t,KX_s,KY₁ as possible junction-to-H pairs at d.
For the P-single B the arc comparison leaves only T and the
unit neighbors of Y₁ other than P. Among those neighbors only
X₁ is possible. Indeed in order after P they are X₁,…,X_m,
and possibly R if t=1. Viewed from Y₁ they lie on the unit
circle, at strictly increasing angles from Y₁P on the same
side, all at most π/3 since their distances to P are at most
one. But ∠PY₁B=acos(BY₁/2) is strictly between π/3 and π/2.
The ray Y₁B is on that same side since BX₁<1=BP; on the other
side its angle to Y₁X₁ would be greater than its angle to
Y₁P and below π. Thus the distances to B strictly decrease
along this list. This argument applies to all four supports,
including the reading in which the final active neighbor on
the list is exactly one from the first active vertex.

## The count

At each H vertex, the block of other H vertices at distances
above d is consecutive. For example at P it is (Q,Y₁), at R
it is (Y_t,T), and at X_l its cut interval extended by Q if
l=1 and T if l=s. Use the [acute scan](../exposed-targets-pinned-distance-degree-1899/theorem.md)
from the diameter ray or a cut ray as in §3 of the fully marked
case: all H targets are visible, the deviations are acute, and
only mutual immediate flanks can have length d.

For c≥3 the between-list and end candidates cost at most c−1.
Indeed the c−2 steps give at most c−3 turns, each with one
vacant corner; at an end the first step allows at most one
of PY₂,QX₂, and likewise for RY_(t−1),TX_(s−1) at the last
step. This is exactly the staircase test of the fully marked
case, independent of PR. The base pairs PT,RQ require both
s=t=1. For c=2 the staircase count is thus at most two instead.
The remaining H candidates are

    PR, QY_t, TY₁.

Here the loss of PR as a unit leg makes PR itself a flank at
both ends, removing the old candidates PX_s and RX₁. The
other two candidates occupy the slots R toward Q and P toward T
respectively in the notation of §5 of the fully marked case.

The latter two and all E–H candidates cost at most 4+S.
Indeed P's slot toward T covers a P-single with T or Y₁ with T;
its slot toward X₁ covers a P-single with X₁ or J with X₁.
Each slot costs at most one by strict angular monotonicity on
the displayed arc. Use the reflected slots at the other centers,
omitting removed candidates. Single charges toward the cuts
cost at most S. The four remaining slots toward active vertices
are debited for actual junction-to-cut charges as follows:

    JX₁ → Q toward R,     JY_t → R toward Q,
    KX_s → T toward P,    KY₁ → P toward T.

For example, if JX₁=d then no Q-single can exist: writing
b=QT and w=QJ, we have

    cos ∠TQJ=(b²+w²−1)/(2bw)<b/2≤cos ∠TQX₁

since w<1 and b≤1, QX₁=1 and TX₁≤1. The rays QJ,QX₁
are both beyond QP from QT by the established position of PJ
and polygon order. A Q-single is strictly between QT and QX₁
on the unit circle about Q, so would lie farther than d from J,
impossible. If RX₁ were a candidate it too would be excluded:
when PR=1, the order X₁,R,J at P gives RX₁<JX₁; when PR<1
this candidate is already removed. This proves all four
cancellations by relabeling: the cosine comparison holds
also when b<1, and the opposite leg is then unit. The four
target slots are distinct.

Finally count PR separately at cost one, JK at cost one, and
W–H at cost two. For c≥3,

    μ(d) ≤ (c−1) + (4+S) + 1 + 1 + 2 = n.

When c=2 the same expression with staircase cost two exceeds
n by one. In this case the eight slots give the additional
bound of eight on their total, so for S≥5 (in particular
when n≥19) the estimate still gives μ(d)≤n.
