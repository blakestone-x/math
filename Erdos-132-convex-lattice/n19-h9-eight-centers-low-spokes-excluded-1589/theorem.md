# Eight centers at nine hull vertices require at most five marks

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, suppose there
are nine strict hull vertices and eight centers. Then
there are at least twelve spokes. In fact **at most five
marks and at least fifteen spokes** are necessary.

The new argument excludes eleven or fewer spokes. For
the stronger conclusion, if there were at least six
marks, [1566](../n19-h9-eight-centers-thirteen-spokes-excluded-1566/theorem.md)
and [1587](../n19-h9-eight-centers-twelve-spokes-excluded-1587/theorem.md)
would give at most eleven spokes. We do not exclude
the smaller mark counts here.

## Reduction to 23 hull labels

Normalize the second length to one. Write D for diameter,
e for the number of marks (unit hull pairs), s for the
number of spokes (unit pairs between hull and nonvertices).
As in [1570](../n19-h9-eight-centers-weak-gap-one-junction-1570/theorem.md),
the ten nonvertices are pairwise low (below one), and
the seven low lengths are at least 1/128 with successive
ratios at most two, including the step to one. Every
nondiameter distance occurs at least twenty times.
In particular e+s≥20.

Suppose s≤11. By
[1573](../n19-h9-eight-centers-inactive-noncenter-1573/theorem.md),
which applies at **all** s≤12, the sole hull noncenter
T is inactive in the diameter graph G. Use cyclic hull
labels 0,…,8 with T=8, and let C be the eight centers
0,…,7. The marks U have 9≤e≤10. Indeed the lower bound
is by richness, the upper by the radial rule of 1573:
at most two end marks per vertex and at most two
intermediate incidences (only the marked neighbor T
can be intermediate, and T has at most two marks).
Thus s=10 or 11.

Let K be the intersection of the unit disks centered
at C. It contains T and all ten nonvertices. Its positive
short arcs are in center order, and points with two
supports occupy junctions of successive arcs. T is low
to every nonvertex. When T has two marks it is itself
a junction, low to the other six centers. At e=9 the
eleven spokes on ten nonvertices give at least one
**nonvertex** junction. There is no assumption of full
support, a minimum-edge matching, or either gap regime.

Generate all diameter graphs on C with all centers
active, degree at most two and disjoint edges crossing.
Use the mark rules of 1573: for a disjoint noncrossing
diameter and mark both diagonals must be diameters;
for two such marks at least one must be. Impose the
radial rule above on each list of diameter and mark
neighbors. When T has two marks require consecutive
centers. The scan finds 65 graphs before marks and
23 labels afterward. T's mark neighbors are 3 or 4
or both. Group center data up to rotations and
reflections; in the table only center pairs are shown,
in digit pairs. In the P8 row index by path order,
else by cyclic order. Write

    G₀ = 04 15 26 37,      U₀ = 03 05 14 16 25 27 47.

| Row | Diameters | Center marks | e=9 | e=10 |
|---|---|---|---:|---:|
| P8 | successive path edges | all third and sixth path steps | 2 | 0 |
| P6 | 03 04 14 15 26 37 | 05 13 16 25 27 36 47 | 4 | 0 |
| chain0 | G₀ | U₀ | 8 | 0 |
| chain1 | G₀ | U₀ and 36 | 2 | 1 |
| chain2 | G₀ and 36 | U₀ | 6 | 0 |

## P8: the lens cannot protrude

The alternating-turn argument of
[1553](../n19-h9-eight-centers-thirteen-spokes-three-unsupported-one-noncenter-mark-1553/theorem.md)
uses only the indicated path chords: consecutive pivot
angles alternate by equality of third steps, then the
sixth steps make the angles equal and their common
value is π/9. Thus C consists of eight vertices of
a regular nonagon of radius ρ=1/sqrt(3).

In fact K lies inside the convex hull of C. For any
side of this hull take the outward normal from the
nonagon center, and put u=cos(π/9), v=cos(2π/9).
An ordinary side has support value ρu. If the opposite
nonagon vertex is present, its unit disk has support
1−ρ<ρu. Otherwise the two vertices adjacent to the
missing one have projection −ρv with perpendicular
coordinates ±ρ sqrt(1−v²). Their two disks together
bound the support of K by

    −ρv + sqrt(1−ρ²(1−v²)) < ρu.

For the unique side spanning the deleted vertex
the support value is ρv and the two opposite vertices
give the same bound with u and v exchanged. Both
strict inequalities follow from 2uv+v²>2, using
u>.939 and v>.765 (e.g. the degree-six lower cosine
polynomial with π<22/7). This proves containment,
contradicting that T in K is a strict hull vertex.

## P6: one junction suffices

Use chart 0 of
[1581](../n19-h9-eight-centers-twelve-spokes-two-marks-1581/theorem.md)
with a new replay. Require **only one** junction and
do not impose a positive lower bound on D−1. Divide
lengths by D for this chart. The squared second length
A=1/D² satisfies 3/4<A<1: the even-order direction
bound of [1544](../n19-h9-eight-centers-thirteen-spokes-no-one-unsupported-1544/theorem.md)
gives D<1.144 from the four matched diameters with
at most three connectors, without any minimum-edge
hypothesis. Low lengths are at least 1/256.

Label centers counterclockwise. With J denoting
counterclockwise quarter-turn, set

    l(x)=sqrt(1−x²/4),   R(v,x)=(1−x²/2)v+x l(x) Jv.

Along 7,3,0,4,1,5 take the first two points (0,0),(1,0).
Each pivot turns the previous ray counterclockwise
through an angle in (0,π/3) to the next. The three
marked third steps imply alternation as in P8:
3−2 cos a−2 cos b+2 cos(a+b) is symmetric and strictly
decreasing in either pivot angle on this range.
Thus apply R to the previous ray at each pivot with
chords h,g,h,g; both parameters lie in [1/256,1].
Take A as the squared norm of center 4. Construct
2 and 6 at squared distance A from both 7,5 and
both 3,1 respectively, using the right-hand intersection
in each case by the clockwise triples 752,316. For
a directed pair u,v at squared distance q this is

    (u+v)/2 − sqrt(A/q−1/4) J(v−u).

Check 26 has length one; use all fifteen low squared
center distances. From depth seven test both signs
of this intersection formula on each consecutive
center pair for a junction, requiring coordinates in
[−1,1] and its six nonsupport lows compatible with
the same low bounds and seven-length palette. At least
one must pass by e=9. No identification of T is needed.

## Three full trapezoids

Return to second-length units. Name cyclic centers
B,P,K₀,Y,F,Q,R,A in **clockwise** order after reflection;
write K₀ as K in the formulas below, distinct from the
disk intersection. The three chain rows differ only
in YR, respectively low, unit or diameter.

Write p=D²−1. In chain0 and chain1, p<.172. In chain2,
p<.21. Indeed the four matched diameter directions
modulo π have consecutive gaps at least 2 acos(1/D)
except possibly one with a connecting diameter where
the gap is at least 2 acos((D+1)/(2D)). This follows
by orienting vectors at the smaller angle and regrouping
their sum as the sum of two cross-pair vectors, as in
1544. In the matching case D≤sec(π/8), giving the
first bound. For D≥1.1, three gaps exceed .85 and
the last exceeds .60 radians by cos x≥1−x²/2 at
the corresponding half angles. Their sum exceeds π.

On any four cyclic points with equal diagonals D
and both nonbase edges one, the opposite bases of
lengths x,y are parallel with xy=p and separation
l(x−y). Indeed place the first base at (0,0),(x,0).
The opposite points have horizontal coordinates
(x+p/x)/2 and (x−p/x)/2 by subtracting squared
distances, and equal heights on the same side.

Set a=BP, b=FQ, c=PK, h=QR. The first two such
trapezoids give p=ab=ch. Use a,b,c in [1/128,1],
set h=p/c and require the same bounds. The coordinates
are

    B=(0,0), P=(a,0), F=((a+b)/2,−l(a−b)),
    Q=((a−b)/2,−l(a−b)),
    v=((c+h)(Q−P)/2 + l(c−h) J(Q−P))/(1+p),
    K=P+c v,    R=Q−h v.

Here v is a unit vector with projection (c+h)/2
onto Q−P in the dot-product sense, and K is left
of PQ by order. For a directed pair u,v at distance
z define

    j(u,v)=(u+v)/2−l(z) J(v−u)/z.

Since AK=AF=1 and KFA is clockwise, A=j(K,F).
The **third** full trapezoid ABYF now gives directly

    Y=F+(B−A) p/|B−A|².

Indeed the diagonals AY,BF have length D and the
legs BY,AF have length one. Y−F is parallel and
codirected with B−A, and AB·YF=p. This completes
all eight centers without solving for another angle.

Start the squared low list with a²,b²,c²,h², then
BK²,FR²,BR²,KF², respectively

    a²+c²+2ac v_x,   b²+h²+2bh v_x,
    1−p−2ah v_x,     1−p−2bc v_x.

Append the four lows from A to B,P,Q,R and those
from Y to P,K,F,Q. Finally add YR² as low in chain0;
otherwise require it compatible with 1 or 1+p as
specified. From depth seven apply the following tests.

**Chain0 and chain2.** T has two marks at original
centers 3 and 4. Thus T is a junction X, and in the
original hull lies strictly beyond side 70 of the
center polygon. After relabeling, whenever the supports
are i,i+1, this opposite side is i+4,i+5 modulo eight,
verified in the scan. Try all i. For clockwise order
X=j(i,i+1) by the clockwise turn of the outward unit
normals from the two centers. Require X to the left of
the directed opposite side, testing the sign by the
dot product with its counterclockwise quarter-turn.
Add X's six nonsupport lows. Since e=9, require a
different junction Z on any other consecutive center
pair, with six nonsupport lows and XZ low. The test
keeps a box if **any** ordered pair passes.

**Chain1.** Every pair of opposite center sides gives
a full trapezoid. For one side of length x and its
opposite of length y, the unit disks at the first
two endpoints reach toward the opposite side by at
most l(x), by adding their two disk inequalities.
If y≤2x then l(x)≤l(x−y), so T cannot be beyond
that opposite side. Since T is exterior to the center
polygon, some directed choice must have y>2x.
Also require at least one junction, trying every
consecutive pair with its six nonsupport lows. At
e=9 this follows from eleven spokes, and at e=10
T itself is a junction. Neither test assumes T has
two marks in the nine-mark labels.

## Reproduction

With Python 3.10+, GCC C++20 and assertions enabled:

    g++ -O3 -std=c++20 p6.cpp -o p6
    g++ -O3 -std=c++20 chain.cpp -o chain
    (python3 -B scan.py && ./p6 && ./chain) | diff -u receipt.txt -

Use --ledger on scan.py for all 23 labels, printing G,
U and the original centers in path or local chart order.
Both charts bisect every axis into closed halves through
depth 18. Integer intervals use units 2^−34, signed
128-bit products, floor and ceiling shifts, positive
denominator enclosures and roots corrected by integer
squares. Low denominator lengths may be clipped to
[1/256,1] for P6, [1/128,1] for chain. Coordinate
clips to [−1,1] for P6 or [−2,2] for chain are valid
since each origin is a center. Use closed low bounds
as a relaxation, up to A on squared lengths for P6
or one for chain.

P6 rejects eight strictly separated squared low
intervals by greedy selection in increasing order
of right endpoint. Chain records all strict comparisons
from disjoint intervals. A directed walk on eight
terms contradicts seven lengths. Also propagate rank
lower bounds starting at zero, the minimum rank. A
strict comparison costs at least one rank, increased
to k if the larger squared length strictly exceeds
4^(k−1) times the smaller. Reject if a rank reaches
seven, or if even multiplying the upper squared
endpoint of a rank-at-least-j value by 4^(7−j)
fails to reach one. This uses the factor-two property.
Slots are fixed in each list; new junction choices
work on copies of the common data. No parent box's
comparison graph is inherited by a subdivision.

Receipt columns after P6 are open, initial bounds,
intersection denominator, completion, low miss, palette,
junction failure. For each chain mode they are open,
bounds, comparison walk, rank, high miss and exterior
or junction failure. All open counts are zero. This
excludes s≤11 in the stated setting.
