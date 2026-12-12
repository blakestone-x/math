# Six matched centers cannot have two nonopposite missing marks

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132. Suppose there are nine
strict hull vertices, precisely six are second-length spoke
centers, and the diameter graph induced by those six is
exactly three disjoint edges. Label the centers cyclically
modulo six and put e_i={i,i+2}. If four center pairs have
the second length, the other two step-two pairs must be
opposite, e_i and e_(i+3). This proof excludes missing
marks of cyclic separation one and two, with no support or
spoke-count hypothesis. It does not test separation three.

## Two junctions and a separated single

Normalize the second length to one. Write H for the hull
vertices, C for the six centers, V=H−C and I for the
remaining ten points outside H. Here H is a vertex set,
not the closed convex hull. A unit pair in H is a mark;
a unit pair meeting I is a spoke. Write D for diameter,
p=D²−1, e for the number of marks. The seven low lengths
(below one) and one each occur on at least twenty pairs.
By the [rich-gap bound](../rich-planar-distance-sharp-gap-1319/theorem.md)
all low lengths are at least 1/128 and successive lengths
through one increase by at most a factor two.

Use the opening geometry of
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md).
All pairs touching I are at most unit, within I low. The
intersection K of closed unit disks centered at C has
positive short boundary arcs in cyclic center order, with
exactly two contacts at each junction. Let j count junctions
occupied by I and n count singles (I-sites with just one
unit contact). There are n+2j spokes. By that result and
[1457](../n19-h9-six-centers-five-junctions-pivot-required-1457/theorem.md),
j≤4. An inactive hull vertex (no diameter partner) lies in
K and two marks to centers put it at a junction. Write q
for the number of these inactive doubles; call the d=j+q
distinct junctions occupied in these two ways effective.

We have **e≤8+q** by the following finite test in `masks.py`:

* Label H cyclically from 0 to 8 and take V={0,u,v} with
  u≤v−u≤9−v after dihedral symmetry (permuting the three
  spacings). Enumerate diameter sets with disjoint edges
  crossing. Require all centers active and not intermediate
  in a diameter fan by [1198](../n19-h6-diameter-fan-1198/theorem.md).
  Require diameters on C precisely 03,14,25 in C labels,
  the unique matching by crossing.
* A disjoint noncrossing diameter and mark require both
  diagonals to be diameters by strict diagonal sum; two
  such marks require at least one. Consecutive center pairs
  cannot be marked (test 01 against 25). Enumerate mark
  sets with exactly four center marks and missing step
  separation one or two.
* Exclude e≥9 with fewer than two inactive vertices by
  [1592](../n19-h9-nine-marks-at-most-seven-diameter-endpoints-1592/theorem.md).
  This affects six labels. All others satisfy e≤8+q.

Hence e+n+2j≥20 gives n+j+d≥12. Since n+j≤10 and j≤4,
we obtain
```
                          d≥2,    n+d≥8.
```
Each open ball of radius 1/256 about a junction contains
at most one site. The six balls cannot cover the n+d
boundary sites just counted. Thus some single Z is at
least 1/256 from **all** junctions, occupied or not.

## A common four-center frame

Use clockwise C labels, abbreviating |C_i−C_j| to ij.
We can take the missing marks to be

1. 13 and 24, or
2. 13 and 15.

In both cases 02=35=1. Set a=05 and b=23, both low. Put
C₀=(0,0) and C₅=(a,0). Then C₂,C₃ are above the axis.
Distances 02=35 and 03=25=D make them reflections about
the perpendicular bisector, with C₂ abscissa (a²−p)/(2a)
and C₃ to its right by p/a. Hence p=ab and
```
    s=(a−b)/2,  t=(a+b)/2,   c=sqrt(1−s²),
    C₂=(s,c),   C₃=(t,c).
```
Write α=arcsin s, −30°<α<30°. The point at unit distance
from both C₀,C₂ on the C₄ side of 02 is
```
    W=(B*,Q*)=((s+sqrt(3)c)/2,(c−sqrt(3)s)/2),
```
by rotating C₂ through −60°. Its reflection Y=(a−B*,Q*)
is the corresponding equilateral point on the C₁ side
of 35. Write M=|Y−W|=sqrt(3)c−t>0. In **both** cases
we will show D<M. Since
```
  M²−D²=2c(c−sqrt(3)t),
```
this is equivalent to
```
                       a²+ab+b²<1.                         (1)
```

## Case 1: adjacent missing indices

Now 04=15=1. Write
```
 C₁=(a−A,P),   C₄=(B,Q),
 A=cos ψ,  P=sin ψ,  B=cos θ,  Q=sin θ.
```
The angles are in (0,90°) by the upper half-plane and
01,45<1, giving A,B>a/2. Reflecting and relabeling i→5−i
we take ψ≤θ. At C₀ the angular order gives
θ<arg C₃<arg C₁. At C₅, the smaller angle from the
negative horizontal to C₁ is ψ, less than the analogous
angle to C₃, which is 90°−α. As 13<1, the difference
is below 60°. Thus ψ>30°−α, so A<B*.

Reducing θ to ψ on the unit circle about C₀ cannot
decrease distance to C₁: the central angle increases
and stays below 180°. At ψ that distance is 2A−a.
Hence D≤2A−a<M, proving (1).

We also need B>t. Otherwise t−B<b/2 and
```
 p < 14²−13² = −p+2(a−A)(t−B)+2P(c−Q).
```
But the middle term is at most ab/2. If c>Q, then
c²−Q²=B²−s²≤t²−s²=p and P≤Q, so the last term is at
most p; if c≤Q it is nonpositive. This is impossible.

The comparisons used by the checker are
```
 01≤45,    34≤12,    24≤13;
 b<01,     b<24,     12<13,      34<24.
```
In the top row all are strict for ψ<θ, ties for ψ=θ.
For 01≤45 use A≥B. For the other two, let H′=(θ+ψ)/2,
K′=(θ−ψ)/2. Subtracting squares gives
```
 12²−34²=4 sin K′(c cos H′−t sin H′),
 13²−24²=4 sin K′(c cos H′−s sin H′),
```
with positive parentheses as H′≤θ<arg C₃. Next
```
 01²−b²=1+a²−b²−2aA
       >1+a²−b²−2aB*=(c−sqrt(3)t)(c−sqrt(3)s)>0.
```
For b<24 use B>t=s+b. Finally 13²−12²=b(2A−a)
and 24²−34²=b(2B−a), both positive.

For the third parameter take x=sin K′. Put
w=sqrt(1−x²), v=cos H′ and h=sin H′. From
D²=(2vw−a)²+(2vx)²,
```
 v=(a w+sqrt(1+p−a²x²))/2,     h=sqrt(1−v²),
 A=vw+hx,  B=vw−hx,  P=hw−vx,  Q=hw+vx.
```
The other root for v is negative since D>a. We have
2x²≤1 and x≤h.

## Case 2: missing indices two apart

Here C₄=W, while C₁ in the unit lens of C₃,C₅ is on the
opposite side of 35 from W and strictly inside both disks.
The farthest point of that half-lens from W is Y. Indeed
the boundary consists of 35 and two arcs ending at Y.
On either arc the distance from W increases from its base
endpoint toward Y: at its circle center, the ray to W is
below the base (taking Y above), within 90° of the other
base endpoint's direction by the two low distances from W.
The variable ray moves above the base through at most 60°.
Hence the included angle increases through values below 180°.
On the base segment the maximum is at an endpoint, and an
interior point cannot maximize distance. Thus D=14<M,
again proving (1).

By reflecting with i→2−i take a≤b. The two relevant sides
satisfy
```
 34²=1−bM,    45²=1−aM,
 34²−a²=(c−sqrt(3)t)(c+sqrt(3)s)>0,
 45²−b²=(c−sqrt(3)t)(c−sqrt(3)s)>0
```
by substitution and (1). Thus a<34, b<45, and 34≤45 with
equality exactly when a=b.

Rotate the frame so C₂=(1,0); the rotation sends
(1,0) to U=(s,−c) and (s,c) to (1,0).
Then
```
 C₀=(0,0),   C₂=(1,0),   C₃=C₂+bU,    C₅=aU,
 C₄=(1/2,−sqrt(3)/2),
 C₁=(x,z),   z=sqrt(1+p−(x−1/2)²)−sqrt(3)/2.
```
Indeed C₁ lies above 02 and 01,12<1, so 0<x<1, 0<z<1.
Since s≤0, we have 15>01 and 15>a by subtracting
squares in these coordinates. Also
```
 13²−12²=b²+2b((1−x)s+cz)≥b²+2bs=ab>0.
```

## Interval certificate for the two cases

In `ranks.cpp` use interval endpoints in integer units of
2^−34. Outward products and reciprocals of positive
intervals use signed 128-bit intermediates, with C++20
signed right shift rounding down. Square-root seeds are
corrected by integer comparisons, enclosing the square
root of the nonnegative part. Narrowing is checked below
2^61 in magnitude; endpoint sums and differences fit
signed 64 bits.

Use the six side lengths 01,12,23,34,45,50, followed by
the missing lengths (13,24) or (13,15), in that order.
These are all low. The following tests apply to the
squares in this list and its extensions below:

* Clip measured low squares to [1/16384,1]. In `ranktest`
  the first low square has upper bound given by the least
  listed upper endpoint. From bound R the next is at most
  4R and at most each upper endpoint of an interval
  starting strictly above R. Require the seventh bound to
  cover all lows, and four times that bound to cover one.
* In `split` start lower rank bounds at one. Advance by
  one along strictly separated intervals or the proved
  strict comparisons. For the indicated ties propagate in
  the displayed direction with increment zero. Reject on
  reaching eight; incomplete propagation is harmless.

Try each pair of distinct effective junction indices. For
a directed side from A′=C_i to B′=C_(i+1) with unit
direction E and length L, the junction is
```
       X_i=(A′+B′)/2 − rot(E) sqrt(1−L²/4)
```
where rot is positive quarter-turn. It lies on the right:
in clockwise arc order the outward normals turn clockwise
through less than 180° at the junction. The directions
for 23 and 50 are (1,0) and (−1,0) in Case 1, U and −U
in Case 2. For other sides divide by the length. Clip
unit-vector components to [−1,1].

For chosen junctions X,Y add the four low squares from
each to its noncontact centers. Require |X−Y|² to meet
[1/16384,1], but include it as low only if its upper
endpoint is below one: two inactive vertices might be
marked together. Test the extended list.

Try the separated single Z on every C_l arc by rotating
X_l−C_l counterclockwise toward X_(l−1)−C_l, the short
turn of chord H″ in [0,2]. Use cosine 1−H″²/2 and sine
H″ sqrt(1−H″²/4). Require
```
 H″≤|X_l−X_(l−1)|,     |Z−X_i|≥1/256 for all i.
```
The chord itself need not be measured. Add Z's five
squared distances to noncontact centers and the squares
of its distances to X,Y, all low (a nonvertex pair is
low, and an inactive vertex has no spokes). Apply both
tests again.

### Parameter coverage

Start a,b in [1/128,1], x in [0,1]. Impose (1) and the
indicated coordinate bounds: Case 1 uses 2x²≤1, v in
[0,1], x≤h, A,B in [t,1], P,Q in [0,1]; Case 2 uses
z in [0,1]. Bisect the free parameters simultaneously
through depth eighteen. Closed intervals include all
endpoints, even where strict inequalities are required
of actual configurations. Use these modes:

* Case 1: ψ<θ (`sym=0`), then ψ=θ (`sym=1`, x=0).
  At equality the center reflection i→5−i takes junction
  i to 4−i mod 6. Keep the lexicographically first sorted
  junction pair in each orbit, nine instead of fifteen.
  This relabels all sites and does not require the others
  to be symmetric.
* Case 2: a<b (`sym=0`), then a=b (`sym=1`, use b for
  both). Test all fifteen pairs in each.

At primary depth r starting from eleven in Case 1 and
nine in Case 2, apply the single extension test with
binary chord subdivision through depth r. A surviving
extension permits further subdivision of the primary
box. Exclusion by extension requires all choices to fail.

## Replay

With assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
Case 1 closes all 24 modes in 2,557,120 terminal primary
boxes and 13,680,379 chord visits. Case 2 closes all 30
modes in 397,301 terminal primary boxes and 190,194 chord
visits. No unresolved boxes remain, proving the theorem.
