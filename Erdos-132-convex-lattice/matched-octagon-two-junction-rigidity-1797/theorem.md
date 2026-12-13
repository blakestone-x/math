# Two double contacts force a regular octagon or a punctured regular decagon

**Theorem.** In a finite planar set with diameter D>1, suppose
all smaller distances are at most one. Let eight sites induce
exactly four disjoint diameter edges, and suppose at least six
unit pairs, called marks, occur among them. Let two other
distinct sites each be at unit distance from exactly two
of the eight, below one from the other six, and below one
from each other. Suppose the distances below one among these
ten sites belong to a common palette
```
         0<λ₁<⋯<λ₇<λ₈=1,       λ_{i+1}≤2λ_i.
```
Not every palette entry must be realized. Then the eight
diameter endpoints have one of precisely two shapes:

* a regular octagon, with eight marks;
* a regular decagon with two opposite vertices deleted,
  with six marks.

Both are attained in this local model. There is no
seven-mark possibility. The theorem classifies the
octagon, not all placements of the two further sites;
it does not claim a nineteen-point configuration.

## Six charts

Use the disk and angle arguments of
[1794](../matched-octagon-three-junction-mark-cap-1794/theorem.md)
through its section “Internal marks and junctions”.
These arguments only need **one** of the assumed additional
sites to ensure interior in the disk intersection. They give
a strict octagon, opposite diameter partners, marks only at
step three, p=D²−1≤3−2√2<.172, and both further sites
at distinct right-hand unit intersections of successive
endpoints in clockwise order. None of the three-junction
interval conclusions is used.

Use the same clockwise letters B,P,K,Y,F,Q,R,A (indices
0 through 7). The checker enumerates the step-three subsets
up to rotation and reflection:
```
      chart      internal marks         labeled subsets
        0         030514162527                 8
        1         030514162536                 8
        2         030514162547                 4
        3         030514162736                 8
        4         03051416252747               8
        5         0305141625273647             1
```
For 0–4 use the coordinates and low slots in 1794, derived
in [1756](../n19-h9-eight-endpoints-at-most-seven-marks-1756/theorem.md)
from precisely the stated internal diameters and marks and
strict cyclic order. Chart 5 uses the same three trapezoids
BPFQ, PKQR, ABYF as chart 2: write a=BP, b=FQ, g=PK,
h=QR, z=BA, with p=ab=gh=z·YF. Compared to 2 we now
require KA and YR both unit, intersecting their squared
intervals with the singleton one and omitting both from
the low list. These are the only changes of internal
status in chart 5. All unordered pairs of the eight
junction indices are tried in each chart.

## Certificates of equality

For each choice write down outward squared-distance intervals
for all internal lows, the twelve nonsupport lows and the
mutual low of the two additional sites. Besides the
seven-rank feasibility test we use the following rule.

Suppose a group of squared low distances lies in an interval
I. If k pairwise disjoint intervals of measured squared
low distances are disjoint also from I, then the group
takes at most 7−k distinct values. Indeed the k intervals
require k different ranks, none available to the group.
In particular k=6 proves **exact equality**, not closeness.

Take I to be the interval hull of all group members.
To find the k witnesses, among intervals strictly outside I
take the one with least upper endpoint; repeat on those
starting strictly above the previously chosen upper endpoint.
The check is used only when k witnesses are actually found.

Here are all the accepting conditions of this kind, together
with their geometric implications. Other terminal choices
are rejected as infeasible.

**Equal sides and equal step-two lengths (charts 0–4).**
Apply k=6 to the sides and separately k=6 to the step-two
lengths. This gives a regular octagon: each interior angle
is the same by the cosine law and strict convexity.
Impossible here, as all eight step-three lengths would be
equal and at least one, but not all, is marked.

**Six short sides and an extra equality (chart 2).**
Apply k=6 to a,b,g,h,z,p/z in squared form, and separately
to KY and KB. The first result makes all three full
trapezoids rectangles: in each, the opposite parallel
bases have equal lengths, and its diagonals have length D.
Thus the four diameters share their midpoint, since adjoining
rectangles share a diagonal. All eight vertices lie on
the circle of radius D/2. The six equal sides subtend
a common angle α, and the gap at KY has angle γ. On
the half-circle from B to F we have 3α+γ=π. The chord
KB subtends 2α, so KY=KB implies γ=2α. The other
gap at RA is antipodal to KY. Hence α=π/5 and this
is exactly the indicated decagon with an antipodal pair
omitted.

**At most two side lengths (chart 5).** Here k=5 on the
sides suffices. Let the vertices be V_i with indices
modulo eight, the sides s_i, their unit directions n_i
in this same order, and W_i=V_{i+4}−V_i. Each successive
pair of diameters forms a full trapezoid, so
```
   n_{i+4}=−n_i,   s_i s_{i+4}=p,
   W_i−W_{i+1}=(s_i+s_{i+4}) n_i.
```
If there are two different lengths, each opposite pair
must contain both: an equal opposite pair x,x would
force p=x², impossible for the other length. Hence in
either case the last vector has constant length.

The W_i are eight distinct points on a circle of radius
D. In fact a diameter direction uniquely exposes each
of its endpoints by projection. Consecutive W_i have
constant chord, so rotations from one to the next have
constant magnitude and cannot switch sign (that would
repeat a point). The antipodal-step case likewise would
repeat a point. Thus n_i, proportional to successive
differences, turn by this same fixed signed angle.
Strict convexity and total turn give magnitude π/4.

If the two side lengths were distinct, summing the
eight side vectors and dividing by the difference of
the lengths gives
```
                 ∑_{i=0}^3 ε_i n_i=0,      ε_i∈{−1,1}.
```
Projection to n₀ yields ε₀+(ε₁−ε₃)/√2=0, impossible.
Thus there is just one side length, proving regularity.

## Exhaustiveness and replay

As in 1794, start a,b,g in [1/128,1], z in [0,1],
since λ₁≥1/128. In chart 1 take the larger of PK and
QR as the third parameter, trying both assignments.
In chart 3 the symmetry i to 1−i modulo eight permits
g≥h; all junction pairs are tried regardless. Use the
same coordinate clamps and clockwise tests as in 1794,
and closed bisection in all four parameters through
depth 16, omitting z in chart 1 and g in chart 3 for
the first two splits. From depth three check the
junction choices. Starting at depth ten use the exact
rank-exclusion rules above.

Clip squared lows to [1/16384,1]. The smallest upper
endpoint bounds λ₁². Six times take the least of one,
four times the previous bound and all upper endpoints
of intervals starting above that bound: such intervals
require later ranks. The result must reach every lower
endpoint and four times it must reach one. Arithmetic
uses closed dyadic intervals at scale 2^34 with widened
integer products, outward reciprocals and corrected
integer square-root floors. A box stops only if every
choice is rejected or has the stated rigid conclusion.
No optional entry or witness list is inherited by
children. All six sweeps close with 36,349,054 primary
leaves and none unresolved.

## Constructions

Let k=4 or 5. Start with the regular 2k-gon of radius
r=1/(2 cos x) where x=π/(2k), indexed from 0. When
k=5 delete vertices 3 and 8. The diameter is 2r>1,
step k−1 has length one, and there are precisely
four disjoint diameters and eight or six marks,
respectively. Consecutive original vertices have
distance a=tan x.

On the line from the center through the midpoint of
vertices 0 and 1 place two opposite points at radius
```
                   q=√(1−a²/4)−1/2.
```
The one opposite that midpoint is at distance one
from vertices 0 and 1: the midpoint radius is 1/2.
The other's contacts are their respective antipodes
k and k+1. The remaining distances from each of these
sites to the vertices have squares
```
       q²+r²−2qr t,        t=cos x, cos(3x), −cos(3x).
```
Indeed the omitted two vertices when k=5 are exactly
those with zero cosine in this frame. Other lows are
2q, a, 2 sin x, and for k=5 also sin(3x)/cos x.
For k=4 add the unused entry 3/10 to the palette.
The elementary radical checks in examples.py verify
strict order below one and all consecutive ratio bounds
(including the final step to one) by outward integer
intervals at scale 10^15, using sin(π/8)=√(2−√2)/2
and sin(π/10)=(√5−1)/4. Thus these ten-point examples
satisfy exactly the local hypotheses.

With assertions enabled, Python 3 and GCC C++20:
```sh
g++ -std=c++20 -O3 rigid.cpp -o rigid
(python3 -B marks.py && ./rigid && python3 -B examples.py) | diff -u replay.txt -
```
