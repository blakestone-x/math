# Six matched centers cannot carry the complete step-two mark cycle

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, let H consist of
nine strict hull vertices. Suppose the diameter graph induced
by the six second-length spoke centers C consists of exactly
three disjoint edges. Then **at most five center pairs** are
at the second length. There is no full-support, gap-size or
spoke-count assumption. Other mark counts are not excluded here.

## A contact budget including inactive hull vertices

Normalize the second length to one. Call a unit pair in H a
mark, a unit pair between H and the remaining ten sites I
a spoke, and lengths below one low. There are seven low lengths;
each and also one must occur at least twenty times. Use the
setup of [1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md):
all distances touching I are at most one, I-pairs are low,
and the intersection K of the six closed unit disks at C has
six positive short boundary arcs in cyclic center order.
Its junctions are exactly the boundary points with two contacts,
between consecutive centers. No I-site off those arcs has any
spoke. Let a count I-sites with exactly one contact (singles),
j those with two, and e the marks. Thus
```
               a+j ≤ 10,          e+a+2j ≥ 20.
```

Number C cyclically modulo six. Crossing gives diameters
03,14,25. The only possible center marks are the six step-two
pairs. For example 01 against diameter 25 would require
two diameter diagonals by strict diagonal sum, impossible.
Suppose all six step-two pairs are marked.

Write V=H−C. A hull vertex is inactive if incident to no
diameter. An **effective junction** is a junction realized by
a site of I or by an inactive hull vertex. An inactive hull
vertex is in K, so two center marks give just such a junction.
Let q count those inactive doubles and d=j+q. They are
distinct sites on distinct junctions. The graph test below gives
```
        e ≤ 9+q,     no two inactive hull vertices are marked.
```
Thus all pairs of effective junctions are low: a site of V
has no spoke. Likewise every effective junction has low
distance to every I single. Counting unit pairs gives
```
                       a+j+d ≥ 11.                         (1)
```
In particular d≥1, even if j=0.

The graph test also shows that if every vertex in V has a
diameter partner in C, then their respective partner sets are
the three alternate sides of the center hexagon (two partners
each). Here are the precise checks in `masks.py`:

* Label H by 0 through 8 in cyclic order, V={0,u,v} with
  u≤v−u≤9−v by dihedral symmetry (all permutations of three
  cyclic spacings). Enumerate all diameter edge subsets in
  increasing order with disjoint edges crossing, and require
  the prescribed induced matching. Exclude a center intermediate
  in a diameter fan by the
  [fan lemma](../n19-h6-diameter-fan-1198/theorem.md).
* Against each disjoint noncrossing diameter a candidate
  mark must have two diameter diagonals by strict diagonal
  sum. Retain the graphs with six center candidates. There
  are 36 labels; for the all-partner test above the checker
  obtains V={0,3,6} with partners {4,5}, {7,8}, {1,2}
  respectively, in H labels.
* Enumerate mark subsets containing the six center marks;
  any two disjoint noncrossing marks require at least one
  diameter diagonal. Verify the e bound and inactive-pair
  assertion on all these labels. No singles are assumed here.

## Geometry of the two rings

As in the exceptional cycle of
[1422](../n19-h9-six-centers-sixteen-spokes-excluded-1422/theorem.md),
C consists of concentric equilateral triangles of radius
r=1/sqrt(3). Indeed the direct isometry matching the triangles
cannot be a translation by crossing, and equal displacements
under a rotation give equal radii. With the origin at the
common center, choose angles in degrees
```
       C₀,C₁: −x,x,     C_(i+2) = rotation by 120° of C_i,
       0<x≤30°,   y=60°−x,   D=cos x + r sin x.
```
Here D is the diameter. Write X_i for the junction at C_i,C_(i+1),
whether realized or not. These junctions form two rings:
```
      w(θ)=sqrt(1−r² sin²θ)−r cos θ,     u=w(x), v=w(y),
      X₀=(−u,0),    X₁=(−v/2,−sqrt(3)v/2),
      X_(i+2) = rotation by 120° of X_i.
```
These are the circle intersections opposite the side midpoints
as in 1422. Indeed on the outward midpoint ray the other
intersection is beyond one from some center on the opposite
side (its radius is r cos θ+sqrt(1−r² sin²θ)>1).
The origin is interior to K.

We need **D²<1.33** without assuming any junctions occupied.
Suppose not. Then sin x>.45, since D increases up to x=30°
and at sin x=.45 its square is below 1.33 by substitution.
For θ=x,y we have
```
            .45<sin θ<.55,          .835<cos θ<.894
```
using sin y=(sqrt(3)cos x−sin x)/2. K is strictly inside
the center hexagon: in the outward normal of a side the
support of K is at most w of the opposite side's half-angle,
by the two opposite disks (the maximum is on their symmetry
axis). This is below .47, whereas each side has support
r cos θ>.48. Indeed w increases with sin θ on this range,
by rationalizing its numerator to 1−r² over the sum of the
two terms, and at sin θ=.55 it is below .47.

Each V-site must therefore have a diameter partner in C,
otherwise it lies in K despite being globally exposed. By
the graph test they are the three pivots on alternate sides.
For any such pair of partners the pivot is opposite the
side midpoint at radius
```
               R=sqrt(D²−r² sin²θ)−r cos θ.
```
The other intersection has radius greater than D and
would exceed diameter distance from a center in the opposite
half-plane. The three sides have the same θ, so the pivots
differ by third-turns. But .59<R<.65 using the bounds above,
1.33≤D²≤4/3 and .577<r<.578. Thus their mutual distances
sqrt(3)R lie strictly between one and D, impossible.

If each ring contains at least two effective junctions,
the 229-leaf exceptional-cycle certificate of 1422 now
applies. To justify the transfer, both center side lengths
are low. On each ring we can measure a pair distance and
all nonincident center distances used there. Across rings
some opposite pair occurs by pigeonhole, and also some pair
with angular separation 60°. These distances are low by
the effective-junction facts. This supplies all ten low
squares in 1422, including (u+v)² and u²+v²−uv; D²<1.33
and its rich-length bounds hold. No other occupancy is
needed in that certificate. Hence one ring has at most one
effective junction, giving **d≤4**.

## Two singles and a strict rank split

Choose any two different I singles Y,Z, if available.
By third-turns and reflection in the horizontal axis the
contact of Y can be normalized to C₁. Write C_i for the
contact of Z and let X_k be any effective junction.
The checker `ranks.cpp` excludes the following modes:
```
               i in {0,1}    with any k,     or
               k in {0,3}    with any i.                   (2)
```

Here is the exact chart. The open arc at C₁ goes from X₀
to X₁ counterclockwise; the origin is interior to K and
the polar angle of Y lies strictly between 180° and 240°.
Indeed rays from the interior origin meet the boundary
once in cyclic order. At C₁ itself the radius turns positively
through less than 180° by the short arc geometry. With
s=sin x and h the chord from X₀ to Y, rotate X₀−C₁ at C₁
by the positive turn with cosine 1−h²/2 and sine
h sqrt(1−h²/4). For Z use an independent chord on the
same arc, then reflect horizontally (across the horizontal
axis) if i is even, followed in either case by floor(i/2)
third-turns. Both chords lie between zero and |X₀−X₁|≤1:
indeed u,v≤1/sqrt(3) by the formula, and their ray angle
is 60°. We allow zero in the enclosures even when the
endpoint is unrealized; we do not count the auxiliary
chords as measured lengths.

Take as low squares the squares of both center side lengths,
the distances from Y,Z to all their noncontact centers, from
X_k to its four noncontact centers, and all three pairs
within Y,Z,X_k. In addition, among Y's distances to the
five noncontact centers the following pairs of labels
**cannot tie**:
```
                      25, 34, 03, 45.
```
The first two pairs are reflections across the line at 0°,
the other two across the line at 60°. Neither line contains
Y by its strict polar angles. Thus for each such pair, even
if the two squared intervals overlap near an endpoint, their
combined interval contains at least two distinct low squares.

For the replay use the rich doubling bound of
[1454](../n19-h9-six-matched-centers-fifteen-spokes-excluded-1454/theorem.md):
successive low lengths through one increase by at most a
factor two, so the minimum is at least 1/128. Since the
short center side is 2rs, s≥1/256. Bisect the three
parameters simultaneously from [1/256,1/2] and two [0,1]
intervals to depth fifteen, keeping closed endpoints.
Reject D² certified above 1.33, a chord certified too
long, or an empty intersection with [1/16384,1] for any
low square. The remaining tests are:

* `ranktest` upper-bounds the first low square by the least
  measured upper endpoint. From an upper bound U on rank b,
  rank b+1 is at most 4U and at most the upper endpoint of
  every interval starting strictly above U. After rank seven
  check all lows against that bound and one against four
  times the bound.
* `split` forms intervals of weight one for the individual
  lows and weight two for the four combined intervals above.
  For each attainable weight it keeps the least final upper
  endpoint of a strictly separated sequence. Append when
  the new lower endpoint exceeds that bound. Reaching weight
  eight (or appending a singleton to seven) is impossible.
  In particular a weight-two interval appended to weight
  seven could also be replaced by a singleton for rejection.

Integer interval endpoints are in units 2^−34. Products
round outward with signed 128-bit intermediates and C++20
arithmetic shift, reciprocals have positive input, and
square-root seeds are corrected by exact integer comparisons.
Bounds are checked before narrowing; all endpoint additions
and subtractions of values below 2^61 in absolute value fit
signed 64 bits.

## Conclusion and replay

As d≥1, the first restriction in (2) allows at most one
I single supported by each pair 01,23,45, whence a≤3.
By (1) and j≤d we need d≥4. Therefore d=4, a=3, j=4.
One ring has all three junctions effective, the other one.
Choose two singles and normalize again. The full ring is
either the even or the odd ring and thus supplies X₀ or
X₃, respectively. The second restriction of (2) gives
the contradiction.

Run with assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
The twenty modes close with 216,901 terminal boxes and
none unresolved. The earlier one-variable ring test is
independently replayable in 1422.
