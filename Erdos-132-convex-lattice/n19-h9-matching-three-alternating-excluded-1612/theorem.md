# A triple of center marks forming a triangle is impossible

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull
vertices and six second-length spoke centers. Suppose the
diameter graph induced on these centers consists of exactly
three disjoint edges. Then the second-length graph induced
on the centers cannot consist of a triangle and three
isolates. No full-support hypothesis is used. Among the six
step-two indices i of pairs {i,i+2} modulo six, this
is exactly the cyclic-gap type (2,2,2). The other two
three-subset types up to dihedral symmetry, (1,1,4) and
(1,2,3), are not tested; nor are smaller mark sets. These
three types exhaust the positive partitions of six into
three spacings; all spacing permutations are dihedral.

## Three junctions and a separated single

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

We have **e≤7+q** by the finite test in `masks.py`:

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
  sets with exactly three center marks forming a triangle,
  i.e., missing step-two indices with all cyclic gaps two.
  All such labels satisfy the bound.

Hence e+n+2j≥20 gives n+j+d≥13. Since n+j≤10 and j≤4,
```
                          d≥3,    n+d≥9.
```
Each open ball of radius 1/256 around a junction contains
at most one site. The six balls cannot cover all n+d
boundary sites, so some single Z is at least 1/256 from
**all** junctions, occupied or not.

## The center chart

Abbreviate |C_i−C_j| to ij. Use clockwise C labels with
02=24=40=1 and 03=14=25=D. We have p≤1/3 by the
three-direction argument of
[1420](../n19-h9-four-second-pairs-six-center-matching-excluded-1420/theorem.md):
for two matched diameters directed at the smaller angle,
the norm of their vector sum is at most two by the two
cross-distances. Among three directions modulo 180° a pair
makes an angle at most 60°, so D≤2/sqrt(3).

Set g=sqrt(3)/2. In the frame
```
 C₀=(0,0),   C₂=(1,0),   C₄=(1/2,−g),
```
the vertex C₁ lies above 02 and 01,12<1. Thus for some
u₀ in (0,1) we have by 14=D
```
 C₁=(u₀,h(u₀)),    h(u)=sqrt(1+p−(u−1/2)²)−g>0.
```
Use parameters u₁,u₂ in the corresponding frames based
on 24,40, respectively. That is, to get C_(2i+1) add
to C_(2i) the vector (u_i,h(u_i)) rotated by −120°i.

### The side ranks

The squared lengths of the successive pairs of sides
are F(u_i), F(1−u_i), where F(u)=u²+h(u)². This
function is strictly increasing on [0,1], since
```
 F′(u)=(2gu+h(u))/(g+h(u))>0.
```
Let x≥y≥z≥0 be the sorted magnitudes |u_i−1/2|.
After cyclic permutation and reflection take u₀=1/2+x:
reversing the order of the equilateral base replaces
each u by 1−u in the new frame. Thus 01 is a longest
side. Each distinct positive magnitude gives exactly
two distinct side lengths; zero, if present, gives one.
The smaller lengths come in descending order of the
corresponding magnitudes (largest magnitude gives
smallest length), then the larger ones in reverse.

One further low, 15, is strictly above 01. Indeed write
r=1−u₂ and H′=h(u₂). Then
```
 C₅=((r−sqrt(3)H′)/2,−(sqrt(3)r+H′)/2),
 15²−01²=r²+H′²+u₀(sqrt(3)H′−r)+h(u₀)(sqrt(3)r+H′).
```
If the u₀ coefficient is negative, replacing u₀ by one
gives a lower bound strictly above
r²+H′²+sqrt(3)H′−r=p; otherwise positivity is immediate.
Consequently the distinct side lengths and 15 form a
list of provably distinct **anchors**, even on the
equality strata. No distinctness of 13 and 35 from
these anchors is assumed.

## Exact certificate

In `ranks.cpp` use interval endpoints in integer units of
2^−34. Outward products and reciprocals of positive
intervals use signed 128-bit intermediates, with C++20
signed right shift rounding down. Square-root seeds are
corrected by integer comparisons, enclosing the square
root of the nonnegative part. Narrowing is checked below
2^61 in magnitude; endpoint sums and differences fit
signed 64 bits.

Start with the six side squares in order 01,12,23,34,45,50,
then the squares for 13,35,51. These are all low. Apply
two tests to this list and its extensions:

* Clip measured low squares to [1/16384,1]. In `ranktest`
  the first low square has upper bound given by the least
  listed upper endpoint. From bound R the next is at most
  4R and at most each upper endpoint of an interval
  starting strictly above R. Require the seventh bound to
  cover all lows, and four times that bound to cover one.
* In `excess` retain the intervals disjoint from **all**
  anchor intervals. Select one with least upper endpoint,
  then continue among those starting strictly beyond it.
  This gives pairwise disjoint intervals. Reject if their
  count plus the number of anchors exceeds seven. This
  works even if the anchor intervals overlap, since their
  actual lengths are distinct by the analytic proof.

Try every triple of distinct effective junction indices.
For a directed side from A′=C_i to B′=C_(i+1) with unit
direction E and length L, the junction is
```
       X_i=(A′+B′)/2 − rot(E) sqrt(1−L²/4)
```
where rot is positive quarter-turn. It lies on the right:
in clockwise arc order the outward normals turn clockwise
through less than 180° at the junction.
For the unit directions divide the sides by their lengths
and clip both components to [−1,1].

Test each junction individually by adding its four low
squares to noncontact centers. Among those passing the
individual test try all triples, adding their twelve
noncontact squares simultaneously. For each pair of
junctions in the triple require the squared distance
to meet [1/16384,1] but include it as low only if
its upper endpoint is below one, since two inactive
hull vertices might be marked together. Test this list.

Try the separated single Z on every C_l arc by rotating
X_l−C_l counterclockwise toward X_(l−1)−C_l, the short
turn of chord H″ in [0,2]. Use cosine 1−H″²/2 and sine
H″ sqrt(1−H″²/4). Require
```
 H″≤|X_l−X_(l−1)|,     |Z−X_i|≥1/256 for all i.
```
The chord itself need not be measured. Add Z's five
squared distances to noncontact centers and the squares
of its distances to the three junctions, all low (a nonvertex pair is
low, and an inactive vertex has no spokes). Apply both
tests again.

### Parameter coverage

Start p in [0,ceil(2³⁴/3)/2³⁴]. The three bits of
`ac`, least significant first, specify
```
                x>y,     y>z,     z>0,
```
with equality for each unset bit. For each distinct
positive magnitude use a parameter starting in [0,1/2],
represented by its first occurrence from the left;
all other magnitudes are copied or zero. In particular
x is free if ac≠0, y is free if the first bit is set
and ac≠1, and z is free if ac≥6. Unused intervals in
`go` are overwritten in `possible` before use.

The top bit of `mode` (value 4) interchanges y,z before
assigning them to u₁,u₂; this is omitted if y=z. Bits
1 and 2 (values 1 and 2) select the negative signs on
the respective displacements. All four sign choices
are retained even with zero magnitudes. For the anchor
list choose the shorter side of each distinct magnitude
in x,y,z order (swapping the indices back when needed),
then the opposite side in each such two-side group in
reverse, omitting the duplicate at zero. Append 51.

Simultaneously bisect p and all free magnitudes through
depth sixteen, keeping closed intervals even on strict
strata. From primary depth r≥9 try Z by chord bisection
from [0,2] through depth r. A surviving extension permits
further subdivision of the primary box. Rejection by
extension requires exhaustion of every triple and arc.

## Replay

With assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
All 48 modes close in 666,472 terminal primary boxes
and 1,836,011 chord visits. No unresolved boxes remain.
