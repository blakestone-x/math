# Seven active hull vertices: at most one high second-distance mask

**Theorem.** Suppose a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 has seven strict hull vertices,
all diameter-active. Write m for its number of diameter pairs,
and e for the number of second-distance pairs on the hull. If
e>=6 then m=4, e=6 and, up to dihedral relabeling, the first
row below is necessary. It is not asserted to be realizable.

## Masks and contacts

Write D>d for the two largest distances, H for the seven vertices
in cyclic order and I for the twelve remaining sites. Diameter
pairs lie on H. Sites of I are at distances at most d to H and
strictly less than d to each other by the farthest-point criterion.
Each has at most two d-neighbors by the
[local degree theorem](../second-distance-local-degree2-1030/README.md).
Call a d-pair from H to I a spoke and a site in I with two spokes
a double. Write J_i when its two supporting centers have labels
i,i+1 modulo seven. We only assume such adjacency after proving
it where needed. The number of spokes is at least 20-e, since
the diameter is rare. Hence at least 8-e doubles are required.
Two hull vertices without spokes must be at distance D or d,
or the other five would contradict the
[cover bound](../n19-nine-core14-unrestricted-1024/README.md).

The [fan bound](../n19-h6-diameter-fan-1198/theorem.md) gives
maximum diameter degree three. By activity and the planar
diameter bound, 4<=m<=7. Enumerate subsets of the 21 pairs.
Disjoint diameters cross; disjoint noncrossing D,d pairs force
both diagonals of the four vertices to equal D; disjoint
noncrossing d,d pairs force at least one diagonal to equal D.
These follow from the strict diagonal-sum inequality. Reduce
diameter sets by dihedral symmetry and then d-sets by their
stabilizer. Among e>=6 the entire list is
```
 m e   diameter edges           d edges
 4 6   03 04 15 26              02 05 14 16 25 36
 5 6   03 04 14 15 26           02 05 13 16 25 36
 6 6   03 04 14 15 25 26        02 05 13 16 24 36
 7 6   03 04 14 15 25 26 36     02 05 13 16 24 35
 7 7   03 04 14 15 25 26 36     02 05 13 16 24 35 46
```
We exclude the last four rows.

## Six and seven diameters: alternating turns

Normalize D=1. For m=6 take the diameter path in order
3,0,4,1,5,2,6. For m=7 use the closed path in that same order,
rotating its starting point if needed. All turns have the same
sign by the cyclic order of every consecutive triple. Reflect if
needed so the turns are positive. Write a turn as pi-alpha:
the two endpoints of the adjacent unit edges are at distance
less than 1, hence 0<alpha<pi/3. For three consecutive edges
with turn supplements alpha,beta, the squared length of their
sum is
```
  3-2 cos(alpha)-2 cos(beta)+2 cos(alpha+beta).
```
This decreases strictly in either argument: for example
sin(alpha+beta)>sin(alpha) since 2 alpha+beta<pi.
Consecutive equal three-edge chords therefore force their
first and third turn supplements to agree.

**Seven diameters.** In the cyclic path at least six consecutive
three-edge chords are d-pairs, since these are precisely step-two
pairs of the original labeling when all seven are taken. The seven
supplements in order are a,b,a,b,a,b,a. Their sum is pi, since
the sum of the turns is a multiple of 2 pi and the supplements
sum to a positive number below 7 pi/3. Thus 4a+3b=pi.

Pair six successive path edges at the three b turns. Their sums
have common length 2 sin(b/2), with directions progressing by
-(a+b) modulo 2 pi. The remaining unit edge closes the chain:
```
   1 = 2 sin(b/2) (1+2 cos((pi+b)/4)).
```
The right side is strictly increasing for 0<b<pi/3: its derivative
is at least sqrt(3)-1/2. The regular heptagon gives a solution
a=b=pi/7; hence it is the only shape. This rules out e=6 here.

In the regular heptagon case e=7 there must be a double. All
doubles are on adjacent pairs: a radius-d disk containing H and
passing through two vertices cuts out a single arc on their
circumcircle, with the other vertices strictly on the contained
arc. The disk cannot be concentric with that circle because d
is the step-two chord, greater than the circumradius. Every
adjacent pair has only its inward intersection available.

There are no single contacts. To see this, mark a double and
suppose a single has center A. Omit a hull vertex M different
from A and its two neighbors, the two centers of the double,
and the vertex opposite their side. At most six vertices are
forbidden. In the labeling of the
[heptagon test](../n19-h6-five-hull-masks-1223/theorem.md)
on the other six vertices the marked double is now ordinary,
neither the pair bracketing M nor the side opposite M. The
ordinary-junction test uses only these six vertices, the double,
the single and the seven-rank budget. It confines the single's
center to a neighbor of M, contrary to our choice.

Thus at least 13 spokes require all seven doubles. With d=1
use the heptagon coordinates of that same test, reinserting M.
The hull side, the five lower radii from J_0 to H and the six
distances from J_0 to the other doubles supply seven distinct
lower values by disjoint intervals. Another site of I must exist
and be unsupported. Try all 7^3 assignments from these seven
representatives to its first three hull radii. Subtracting the
three squared circle equations gives a unique point. None passes
the first circle equation, strict bounds below 1 to H and the
seven doubles, and the seven-rank budget.

**Six diameters.** The four successive three-edge chords are
31,05,42,16, all of length d. Thus the supplements are a,b,a,b,a.
Set
```
  A=2 sin(a/2),  B=2 sin(b/2),  z=cos((a+b)/2),  L=4z^2-1.
```
Here 0<A,B<1 and 1/2<z<1. Pairing adjacent edges at all three a
turns gives the six-edge chord 36 of length A L. Pairing at
the two b turns gives the four-edge chord 02 of length 2 B z.
The three-edge formula above gives
```
   d = A L = 2 B z,     d^2=1-2 A B z.
```
Consequently A=1/(2z sqrt(L)), B=sqrt(L)/(4z^2).
The cosine addition formula gives
4-4z^2-A^2-B^2-2ABz=0. Substitution yields
```
  256 z^8 - 320 z^6 + 96 z^4 - 8 z^2 + 1 = 0.
```
The checker isolates all roots in the stated range, rejects
A or B at least one and builds the path by successive unit steps
and positive turns. For every pair of centers test **both**
radius-d intersections against the other five hull radii and
the seven-rank budget including all nine lower hull pairs.
Only one possible double survives, supported by 4,5. Two
different doubles are necessary.

## Five diameters: a one-parameter family

The triples 0,2,5 and 1,3,6 are equilateral of side d, with
corresponding diameters 03,26,51. As in the
[two-triangle proof](../n19-h6-six-hull-contacts-1202/theorem.md),
the direct isometry matching them cannot be a translation,
since these disjoint diameters cross. The common displacement
on the three vertices of the first triangle puts them on a
circle about the rotation center. The two triangles thus have
the same circumcenter and radius.

**Vertex 4 must have a spoke.** Otherwise the other six centers
must supply at least 14 spokes to I. They form exactly the
alternating two-triangle configuration of the linked proof.
All doubles would then be on adjacent pairs of these six, by
the single-arc observation on their common circle, since
d is sqrt(3) times its radius. The intersection must be the
inward one even after dropping vertex 4: otherwise all six
centers lie in the short circular cap beyond the chord in the
radius-d disk centered at the double. Its diameter is the chord
length (by chord monotonicity and convexity), less than D.
With at most six doubles, 14 spokes require a single, and with
only twelve sites they require a double. The linked proof's
single-contact parameter omission (1,-1) still has squared
distance 9 to U1, exceeding its normalized d²=3. Its exact
search after choosing a marked junction and a single uses
only the two triangles, at most seven lower distances, the
radius constraints, and distances below d between the added
sites. It counts at most twelve spokes even before restricting
the number of added sites. This proves the assertion.

Represent a point (u,v) by ordinary coordinates (u,sqrt(3) v).
Center the triangles at the origin, bisect the angle between
0 and 1 by the positive horizontal axis, and scale so the
vertices are
```
    0=(1,-x),   1=(1,x),   0<x<1.
```
Indeed their angular separation is between 0 and 120 degrees.
Obtain 2,5 and 3,6 by successive positive 120-degree rotations.
Now d²=3+9x² and D²=3(1+x)². Vertex 4 lies at distance D
from both 0,1 on the inward side of line 01, hence
```
   4=(1-t,0),     t=sqrt(3+6x),     sqrt(3)<t<3.
```
All coordinates are rational polynomials in t.

Every double is on consecutive centers. For this we verify that
every triple of H has circumradius less than d. With squared
side lengths p,q,r and determinant delta of the two unscaled
coordinate differences in the (u,v) convention, the test is
12 delta² d² - pqr > 0. On each of the 35 polynomials remove
factors t²-3 and 3-t, positive on the open range. Verify positivity
at 2 and zero real roots in [1732/1000,3] for the residual.
If the supporting centers of a double were nonconsecutive, some
other vertex would be on the opposite side of their chord from
the double, inside its short radius-d circular cap. (Tangency
is impossible since the intersection contains I.) That vertex
subtends an angle at least the obtuse inscribed angle on the
short arc of this cap, by the inscribed-angle theorem, hence
the triangle's circumradius is at least d, a contradiction.
Use the inward intersection J_i for each adjacent pair.

### Two-junction sieve

At least two junctions are occupied. Reflection about the
horizontal axis sends J_i to J_{-i}. If J_3 or J_4 is occupied
we can start at J_3 and use it alone to form eight slots.
Otherwise the unordered pairs up to reflection are
(1,6),(2,5),(1,2),(1,5),(0,1),(0,2).
For consecutive centers (a,b),(c,e) of squared separation h,
put
```
 P=((a+c)/2,(b+e)/2),  T=(3(b-e),c-a),
 r=(d²/h-1/4)/3,       J=P+sqrt(r) T.
```
The squared distance to another center Z is
|P-Z|²+d²-h/4+2 sqrt(r)<P-Z,T> in the scaled metric.
For a reflected pair one may also use the squared mutual
distance, twelve times the square of the first junction's
second coordinate.

Take the four symbolically distinct lower hull squared lengths
in order of first occurrence in lexicographic pair order, the
five other squared radii of the first junction, the corresponding
five of the second, and where applicable the reflected-pair
distance. Greedily select eight entries for which every pairwise
difference u+v sqrt(r)+w sqrt(s) has a nonidentically zero
necessary numerator from
```
   (u²+r v²-s w²)²-4r u² v²,
```
using u²-r v² or u²-s w² for a single radical. All denominators
are nonzero in a realization. For the J_3 test the companion J_0
is a placeholder only: all eight selected slots precede the
second junction. At least one equality must hold, so isolate
the real roots of all such numerator factors in the parameter
range. The checker finds 77 distinct factors and 19 root visits.

At each box try all pairs of junctions against the lower-rank
budget, including their mutual distance, all their lower radii
and the ten lower hull distances. For every survivor select six
or seven disjoint intervals of lower squared lengths. For a
center not incident to either junction, test possible spokes by
the [further-contact test](../n19-h6-complete-1226/theorem.md).
With seven representatives, distances squared to the first two
other centers belong to these or d², giving 64 assignments. With
six, among the first four other centers at least two radii are
old (including d) or three coincide at the only possible new
value. Try the 294 assignments and four circumcenters. Check
each candidate's required spoke, distances at most d to H and
the two junctions, and at most eight ranks including d there.
In 14 visits vertex 4 has no possible spoke, and in 12 others
two vertices at distance below d have no possible spoke. Both
contradict the proved necessities.

## Replay

Run `python3 verify.py` with assertions enabled and SymPy 1.14;
see `receipt.txt`. Polynomial root isolations have rational
endpoints, width at most 10^(-30). Geometry uses rational
intervals with outward integer-square-root bounds of mesh
10^(-25), and division only when zero is excluded from the
denominator. Sorting closed intervals by right endpoint and
selecting the next only when its left endpoint exceeds the
previous selected right endpoint proves a lower bound on
distinct values. No overlap is used as proof of equality.

The four-diameter first row and lower values of e are not
excluded by this result.

