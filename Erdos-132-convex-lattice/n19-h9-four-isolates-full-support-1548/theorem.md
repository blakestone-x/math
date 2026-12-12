# Four isolates force full support and exactly twenty second-length pairs

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose there are nine strict hull vertices
and six second-length spoke centers, with a single diameter between
centers. Then all ten nonvertices have spokes, and the second length
occurs on exactly twenty pairs. The number e of second-length hull
pairs and number j of occupied center junctions must satisfy
```
              (e,j) = (6,4) or (7,3).
```
For diameter D, second length one and minimum m we also have
D²−1≤m²+sqrt(3)m. Of the 152 labels of
[1543](../n19-h9-four-isolates-consecutive-centers-1543/theorem.md),
114 remain, 84 and 30 in the two cases respectively.

## Setup

Use [1536](../n19-h9-six-centers-four-isolates-strict-gap-1536/theorem.md)
and [1541](../n19-h9-four-isolates-low-flank-saturation-1541/theorem.md).
Write H for the strict hull, A for its diameter-active vertices,
Z=H−A, C for the centers, V=H−C, and F for the four centers with
no center diameter partner. Write S(i) for the diameter partners
of i and N(i)=S(i)∩C. The other ten sites are I, all distances
touching them at most one, and all pairs within I low (below
one). Unit H-pairs are marks; unit H-to-I pairs are spokes.
Let Y be the sites in I with spokes, J=Y∪Z, t=|I−Y|.
There are 10−t+j spokes, so t≤b=e+j−10. Recall D≤2/sqrt(3).

A pivot here is a noncenter with two center diameter partners.
Their pair is the flank. If a pivot has a low flank with an
occupied junction, then 1541 gives t≥2 and we have the strict gap
```
           p=D²−1 > m²+sqrt(3)m,      m<.18.
```
Recall also the increasing function
```
           w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4)
```
for a flank of length x. It bounds below every distance from the
pivot to I∪Z by containment in the two unit disks, and is attained
at the occupied junction when present.

The checker repeats 1543's filters. All remaining labels without
an occupied low flank have b=0 with (e,j) as in the theorem. The
other 38 labels all have b=2 and thus t=2. We now exclude those.

## Opposite angular cells

In 1536, M₀ is the set of hull sides with identical singleton
diameter neighborhoods, E the possible exceptional members of F
with a minimum to Y. Recall k=|M₀|+|E|+|Z|≤3 and |Z|≤1.
With the strict gap the minimum count there is
```
 20 ≤ |M₀| + |J| + (|A|−4) + |E| + |Z| + 3t + t(t−1)/2
    = 15+k+2t+t(t−1)/2.
```
In order these bounds count minima within A, within J, from A−F
to I∪Z, from F to Y, from F to Z, from I−Y to F∪J, and within
I−Y. In particular, every actual minimum within A belongs to M₀.

**The last two terms together are at most six when t=2.**
Let U,W be the two unsupported sites. By 1536 each has at most
three minimum neighbors in F∪J, with at most one in F. Suppose
they have three each and UW=m.

At U consider the four unit rays to those three neighbors and W.
For each of the three neighbors choose a vector:

* for a site in Y with supporting center R, use U−R;
* for f in F with diameter partner P, use U−P;
* for z in Z use a unit normal n exposing z on H.

Each vector belongs in the closed angular cell of the corresponding
ray, bounded by the two midpoints to the neighboring rays. Indeed
its dot product with that ray is maximal among the four. For Y
use that the other neighbors and W lie within one of R, including
any f by its isolation in C. For f use that no distance exceeds D;
for z use exposure. Do the same at W with U as the fourth neighbor.

All six directions lie on one arc of width below 120°. The vectors
other than exposing normals have lengths at least 1−m>.82, and
pairwise differences in norm at most D+m<1.34 (that is,
|v−v'|<1.34). The cosine rule gives angles below 120° since
1.34²<3(.82)². If there is an exposing normal, take the same one
at either base where needed. Its dot product with any of the other
vectors is greater than −2m by exposure and the distance at most
2m from z to either base; 2m<.36<.82/2. Pairwise angles below
120° imply the common arc by lifting about one direction: a span
below 240° cannot wrap to give an angle below 120° unless already
below 120°.

Yet the four rays at U are separated by at least 60°. Measure
angles counterclockwise from UW, and call the other three rays
1,2,3 in that order. Any arc of width below 120° meeting all
three cells must contain the **whole** middle cell 2. Indeed a
traversal through the three chosen directions in order 2,3,1
or 3,1,2 would include two whole cells, each at least 60° wide.
Ties at a shared boundary can be ordered cyclically. The middle
cell lies entirely in [90°,270°]: the three ray angles are at
least 60°,120°,180° and at most 180°,240°,300° respectively.
At W the analogous middle cell lies in the opposite semicircle
because WU reverses UW. Thus the common arc contains two intervals
of width at least 60° with disjoint interiors, impossible.

It follows that the minimum count for t=2 is at most 19+k.
This excludes the 22 labels with k=0. With k=1 all the first
five bounds above must be attained.

## Four labels with k=1

Two have M₀ nonempty. In each there is an occupied flank in M₀
and another occupied flank outside it. The former has length m
and the latter has length greater than m. Each pivot, belonging
to A−F, has a minimum to I∪Z by saturation. Both w values must
therefore be m, contrary to strict increase.

The other two have E of size one, with all three noncenters pivots
having distinct occupied flanks. Again these have a common length
x by equality of the w values. The exceptional f in E must have
a minimum to Y, and its unique partner is a pivot. By the support
test in 1536, a center supporting that Y-site is the other center
diameter partner of this pivot. Thus x≥1−m. All three flanks and
the center diameter are sides of the six-center polygon. Its
perimeter is at least
```
             D+3(1−m)+2m = D+3−m > πD,
```
using m<.18, D<1.16 and π<22/7. This violates the perimeter bound
for a convex polygon of diameter D (integrate its widths from
0 to π, or integrate the sum of the absolute edge projections,
twice the width in each direction).

## Twelve labels with k=3

Here Z={z}, E is empty and M₀ consists of two occupied flanks.
There is no minimum from F to Z. Indeed for each f in F there
is a partner P and a hull vertex R distinct from P,f with
zR=1, PR≤1, fR≤1, as verified in the census. If fz=m this
contradicts the disk-margin calculation of
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md),
Partner and support tests. The calculation uses Pz≤1, fP=D,
zR=1 and those two upper bounds, not that R supports an I-site.

This loses a further unit, so at most one more loss is possible
from the upper count 19+k. Both M₀ flanks must have length m:
if just one did, both pivots would have to attain their minima
to I∪Z, contradicting strict increase of w as before. If neither
did, two more units would be lost. At least one pivot still has
its minimum to I∪Z. Thus
```
       w(m)=m,   d=sqrt(1−m²/4),   p=m²+2md,   m<1/6
```
as in 1541.

### The two-flank chart

Select the two pivots and their four center partners in
counterclockwise order, relabeling this selection 0 through 5.
The diameters are 02,03,14,15. The flanks 23,45 both have length
m. Junctions 23,34,45 are all occupied. Among the six sites the
only marks are both of 04,13 (mode 0), or exactly one of them
(mode 1). By reflection and reversal i↦1−i modulo six, assume
04 is marked in either case.

Put
```
 P₀=(0,0),  P₁=(r,0),   x=(r²−p)/(2r),    h=sqrt(1−x²),
 P₄=(x,h).
```
In mode 0 take P₃=(r−x,h) by reflection. In mode 1 take
P₃=(a,sqrt(D²−a²)) with r−x≤a≤D by 13≤1. These signs follow
from hull order. Put
```
       c=1−m²/(2D²),    s=m(d+m)/D².
```
These are the cosine and sine of the minor angle subtending
length m at radius D, since sqrt(D²−m²/4)=d+m. With R a positive
quarter-turn, the flanks give
```
 P₂=cP₃−sRP₃,      P₅=P₁+c(P₄−P₁)+sR(P₄−P₁).
```
Use slots 6,7,8 for the three occupied junctions in order. By
the nearer-intersection formula, slots 6 and 8 are
```
 P₆=(P₂+P₃)m/(2(d+m)),
 P₈=P₁+(P₄+P₅−2P₁)m/(2(d+m)).
```
On 34 take the left unit intersection in center order as in 1543,
adding the left unit normal times sqrt(1−34²/4) to the midpoint.

### Replay

All distances from the junctions to nonincident selected hull
sites, and all their mutual distances, are low. Test their
squares and the low hull squares, using m² once for the known
minima. Clip low squares to [m²,1] using the lower endpoint of
m². As in 1543, begin at the least of the upper endpoints of
m² and the listed squares. Six times take the least of one, four
times the current bound and each listed upper endpoint whose
interval starts above that bound. This bounds successive squared
ranks. Require the final bound to reach 1/4 and every listed lower
endpoint.

Use dyadic step 2^(−34), signed 128-bit products, positive
divisors and integer-corrected square roots on the nonnegative
part. Clip low baselines to [m,1] or their squared range, unit
components to [−1,1] and require p≤1/3. Bisect m in [1/128,1/6],
r in [1/128,1] and in mode 1 also a in [0,1.2], simultaneously
with closed children through depth 12. The endpoint for 1/6 is
rounded up and that for 1.2 down but still above 2/sqrt(3).
With assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
The charts close 3,052 and 26,363 leaves. This eliminates all
38 witnessed labels. For the remaining 114, b=0 forces t=0 and
e+10−t+j=20. The strict gap would require t≥1 by 1536, giving
the asserted weak inequality.
