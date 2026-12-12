# Three isolates, two slack: the flank at the minimum is too small

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, take nine strict
hull vertices and six second-length spoke centers. Suppose
the center diameter graph is a three-vertex path plus three
isolates. Assume the occupied low flank witness of
[1563](../n19-h9-three-isolates-p3-narrow-chain-1563/theorem.md)
and b=e+j−10=2, where e counts second-length hull pairs and
j counts occupied junctions. Normalize the second length to
one. With D the diameter and m the minimum,
```
          D²−1 < m²+2m sqrt(1−m²/4).
```
This makes the upper bound in 1563 strict. Its 70 witnessed
labels at b=2 split as 30 below only, 26 equality only and 14
allowing both branches. Excluding all **40 equality branches**
discards **26 labels**, so 44 witnessed labels at b=2 remain
and the overall count goes from 459 to 433.

## Equality forces a minimum path

Use the notation of 1563. H denotes the strict hull, C the
six centers, F the three isolated centers, A the active hull
vertices and Z=H−A. Among the ten nonvertices I there are
two unsupported sites and eight supported sites Y. A spoke is
a unit H-to-I pair. Put J=Y∪Z. The sides of H with identical
singleton diameter neighborhoods form M₀, with k=|M₀|+|Z|.
Call a minimum from A−F to I∪Z a mixed pair.

Suppose equality holds. Write
```
       d=sqrt(1−m²/4),  p=D²−1=m²+2md,
       w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4),    w(m)=m.
```
Then m<1/6 as in
[1561](../n19-h9-three-isolates-p3-no-witnessed-one-slack-1561/theorem.md).
Use case 3 of the two-site loss test in 1563 and its set B of
vertices excluded from having mixed pairs. The checker repeats
that selection and finds throughout the remaining equality branch
```
          k = |Z|+|B|+1,        |B ∪ (C−F)| > |B|+1.
```
The minimum count therefore loses exactly |Z| for the missing
F-to-Z pairs, |B| for missing mixed pairs and one side of J.
Indeed a minimum cycle in J would cost at least |B ∪ (C−F)|
missing mixed pairs by 1563. Thus every M₀ side has length m,
and deleting the unique longer side of J leaves a path of
minimum sides. Every vertex of A−F outside B has a mixed pair.

## Twenty-six labels at k=1

The checker finds Z and B empty. The path hub P has exactly
two diameter partners L,R, both leaves even on H. Their flank
is in M₀ and occupied. The three noncenters each have one
diameter partner, these being the three distinct members of F.
We have j≥4.

Place
```
          P=(0,0),   L=(−m/2,d+m),   R=(m/2,d+m).
```
The occupied junction X of L,R is (0,m), since the other
intersection is farther than one from P. The leaves have
minimum neighbors in I; these are distinct because the two
unit rays at a shared neighbor toward L,R would both be
within 30° of the direction from P to that neighbor by the
strict gap, contradicting their 60° separation.

Both neighbors lie in the unit disk at P at height at least
d. This cap lies on rays spanning the angle between
```
                 U=(−m/2,d),         V=(m/2,d).
```
Its diameter m is attained only by U,V: for example the cap
is the convex hull of the short unit arc, whose endpoints
alone realize m by the chord formula. Hence the two neighbors
are U,V respectively. They are each supported only by P.
Indeed for a supported minimum at a leaf, any further
support must be a diameter partner of P by the disk-margin
test of [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md).
Neither L nor R is possible since their distances to U,V are
at most sqrt(2)m.

On the eight-site minimum path in J=Y the distances XU and
XV are at least 1−m>5m by the triangle inequality at P.
Thus U and V must both be at least six steps from X, forcing
X at one end and U,V at the last two positions. The lost
side joins X to one of U,V.

### Where the three noncenters could project

Fix a noncenter T with unique diameter partner Q in F.
If its mixed pair is supported, it needs a single contact
site supported by Q: any different support would have to
be a center at diameter from Q by the same disk-margin test,
impossible. If its mixed pair is unsupported, project T onto
the intersection K of all hull unit disks. By 1434, Proofs
of 1 and 2, this point is on the open Q arc and is strictly
between consecutive Y-sites in boundary order whose chord
is longer than m, hence on the boundary portion corresponding
to the unique lost side. Here only the leaf projection formula from Proof of 2
is used, not the global chain assumption. The projection is
at unit distance from Q on QT and strictly inside every other
hull disk, since the other distances from T are at most one.

Neither endpoint of that boundary portion has contact with
Q, since X has supports L,R and U,V have only P. But the Q
contact set on the boundary of K is connected: the unit
directions n there satisfy
```
             n·(S−Q) ≥ |S−Q|²/2
```
for every other hull vertex S, an intersection of arcs of
length below π, hence connected when nonempty. Consequently
the entire Q contact set lies strictly between the endpoints.
That contradicts Q having a spoke, since the endpoints are
consecutive in Y.

Thus three distinct singly supported sites in Y are required
in addition to U,V, whereas at most 8−j≤4 single sites exist.

## Fourteen labels at k=3

The checker chooses six hull vertices in counterclockwise
order after possible reflection. In this numbering the full
diameter list is 02,03,14,15. Both 23 and 45 are in M₀, so
both have length m. Junction 23 is occupied. The exact marks
(unit hull pairs) among the six are 04,13 in mode 0 (six
labels), or 01,25 in mode 1 (eight labels).

Use the ordinary modes 0,1 of 1561 **with only junction 23**
rather than requiring both. For clarity let P_i be the sites,
R denote positive quarter-turn, and take
```
            c=1−m²/(2D²),     s=m(d+m)/D².
```
These are cosine and sine at radius D for chord m since
sqrt(D²−m²/4)=d+m. By cyclic order P₃−P₀ is obtained by
turning P₂−P₀ by this positive angle, and likewise P₅−P₁
from P₄−P₁.

Take P₀=(0,0). In mode 0 use
```
 P₁=(r,0),   x=(r²−p)/(2r),    h=sqrt(1−x²),
 P₄=(x,h),   P₃=(r−x,h)
```
from the swapped lengths, with r in [1/128,1]. In mode 1 use
```
 P₁=(1,0),   P₂=(r,sqrt(D²−r²)),    P₅=(1−a,sqrt(D²−a²))
```
with r,a in [1/2,1.2] by 12,05≤1; require 25=1. The turns
give the other hull positions. Slot 6, the nearer junction,
is (P₂+P₃)m/(2(d+m)).

As in 1561, clip the low squares (length below one) on the
seven sites to the lower endpoint of m² and to one, using
m² once for the known minima. Start at the least upper
endpoint and six times take the least of one, four times the
current bound and each upper endpoint whose interval starts
above that bound. This bounds consecutive squared ranks by
the factor-two length ratios through one. The final bound
must reach 1/4 and every listed lower endpoint.

Use dyadic step 2^(−34), signed 128-bit products, positive
divisors and integer-corrected square roots on the nonnegative
part. Require p≤1/3 and m in [1/128,1/6] by the ratios and
the scale above. Round 1/6 up and 1.2 down, still above D.
Bisect all used parameters simultaneously through depth 14
with closed children. With assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 22,002 leaves close.
