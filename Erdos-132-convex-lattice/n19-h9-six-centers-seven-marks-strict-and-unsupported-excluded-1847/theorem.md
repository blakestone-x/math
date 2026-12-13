# Six centers on a nonagon force full support and a weak gap

**Theorem.** Consider a nineteen-point counterexample to
Erdős–Pach #132 with exactly nine distances, nine strict
hull vertices and exactly six hull vertices having a
second-length contact to a nonvertex. Normalize the second
length to one, let D be the diameter and m the minimum.
Then all ten nonvertices have unit contacts, and
```
                     p = D²−1 ≤ m²+√3 m .
```
There are seven unit hull pairs and either three or four
nonvertices with two contacts. These are necessary conditions;
the full-support weak-gap case is not excluded here.

## Incidence reduction

Use [1841](../n19-h9-six-centers-six-marks-excluded-1841/theorem.md)
for the seven unit hull pairs (marks). By
[1825](../n19-h9-six-centers-at-least-six-hull-marks-1825/theorem.md)
and its setup, if t nonvertices are unsupported and j have
two contacts, then 3+t≤j≤5, with j≤4 if t=0. At least eight
hull vertices are active (diameter endpoints), all six centers
are active, and 1<D<6/5. Distances below one are called low.
They belong to the common palette
```
   m=λ₁<⋯<λ₇<λ₈=1,      λᵢ₊₁≤2λᵢ,    m≥1/128
```
by [1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
The **strict** gap p>m²+√3 m would require t>0 by
[1725](../n19-h9-six-centers-strict-gap-needs-unsupported-1725/theorem.md).
Thus it suffices to exclude t=1,2. In cyclic center numbering
the induced diameter graphs, up to symmetry, are
```
              type 0: 02,13    type 1: 02,14    type 2: 03,14 .
```
Types 1,2 require t≤1 and the weak inequality by 1825.

Here is the full census in masks.py. Use the initial geometry
of [1836](../n19-h9-six-centers-six-marks-reduction-1836/theorem.md)
with seven marks instead of six. No conclusion particular to
the six-mark census is used.

* Number the nonagon starting at center 0. Try all placements
  of the other centers in order. Extend the induced diameters
  by any further edges involving noncenters, requiring disjoint
  diameters to cross. Keep the stated active count and center
  conditions. Try all seven marks off the diameter edges. For
  disjoint noncrossing edges, a diameter and a mark require
  both diagonals to be diameters and two marks require at
  least one, by strict diagonal sum. At any active vertex a
  marked neighbor intermediate among all its mark and diameter
  rays cannot be a center by the radial projection argument of
  [1766](../n19-h9-five-centers-full-occupation-excluded-1766/theorem.md).
* Form the intersection of unit disks at active vertices.
  Delete intermediate diameter neighbors in each fan (order
  cyclically from its pivot). By 1766 as applied in 1836 these
  deleted disks contain the intersection strictly, so no center
  is deleted. At least six disks remain and D(D−1)<1. The
  surviving disks have positive short boundary arcs in cyclic
  order and each transition has exactly two supports.
* Let I be the ten nonvertices and Z the set of at most one
  inactive hull vertex. All I∪Z sites are mutually low and at
  most one from every active vertex. If Z is nonempty, its
  vertex has at most two marks, to surviving disks; two mean
  it is itself an actual transition. Choose **just 3+t**
  distinct transitions for nonvertex doubles, on consecutive
  centers that are also consecutive surviving disks. Omit the
  transition already used by Z, if any. If there are more
  nonvertex doubles any such subset suffices. In the weak gap,
  reject a chosen pair with a common diameter partner unless
  marked. Indeed it is then low (the ledger checks no diameter
  triangle), of length x<1. The nearer junction is at distance
  √(D²−x²/4)−√(1−x²/4)<√(3/4+p)−√(3/4)≤m from the partner,
  and the farther one exceeds one. Adjoin the Z transition
  if present to the chosen nonvertex transitions, obtaining V.

Each member of V has its own actual witness, unit to exactly
its pair among active vertices. In applications requiring ten
further sites, choose any ten from I∪Z including all required
witnesses. The tests in order are:

1. Only at strict gap and t=1 apply the minimum budget
   [1795](../n19-h9-six-centers-separated-isolates-path-excluded-1795/theorem.md)
   (its claim (1), not the path-specific conclusion). Let F₀
   consist of active vertices with no center diameter partner.
   For a set of vertices S let h(S) count original hull sides
   within S whose ends have identical singleton diameter partner
   sets. Require |F₀|≤h(F₀)+h(active minus F₀)+|Z|.
2. Try every eight vertices inducing four disjoint diameters.
   With six or seven internal marks and three V pairs internal,
   use [1794](../matched-octagon-three-junction-mark-cap-1794/theorem.md).
   In the weak case with five internal marks and at least
   four internal V pairs, apply the local theorem of
   [1803](../n19-h9-five-centers-pure-matching-excluded-1803/theorem.md):
   these pairs must fit in slots 0,7,2,5 or 0,2,4,6 up to
   symmetry, slot i joining i to i+1 modulo eight. Its minimum
   hypothesis follows by solving the weak inequality.
3. For any six cyclic letters B,P,K,F,Q,R with diameters
   BF,PQ,KR, if BP,FQ,PK are low and in V, neither BQ nor PF
   can be unit by the local claim of
   [1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md).
   Additional diameters are allowed in this step, since D<6/5.

Only 170 labels survive, all strict gap, type 0, t=1 and
eight active vertices. Project the diameter set, V and
internal marks onto the active octagon and take the least
triple of sorted edge lists under its sixteen symmetries.
These eleven projected types forget the centers and any
distinction between I and Z witnesses. They are not the
orbits of the full nonagon data.

## A seventh endpoint beside the two junctions

For each type take six cyclic letters B,P,K,F,Q,R, in either
direction, reflecting to read clockwise. Require that these
six induce **exactly** BF,PQ,KR as diameters, and their
marks are BQ,PF plus the extras listed below. BP and PK
belong to V with witnesses X,W.
```
   mode     extra marks       labels
     0       PR FR              60
     1       KQ PR FR           76
     2       KQ PR              30
     3       KQ FR               4
```
Require also an active vertex A outside these six:
```
   side   position of A   unique diameter to six   only allowed mark   V pair
    0     between R,B            AF                       AK             AB
    1     between K,F            AR                       AB             KA
```
The last column has witness Y. The optional mark need not
occur. Among all valid readings masks.py chooses the least
(mode, word BPKFQRA, side). The following interval argument
uses no other diameter, mark or contact status.

### Primary coordinates

Let J denote the positive quarter-turn and define
```
 l(x)=√(1−x²/4),    T(v,x)=(1−x²/2)v+x l(x)Jv.
```
T rotates through signed unit chord x. For successive
clockwise supports a transition uses the right intersection:
the two outward normals turn clockwise through less than π.
As in 1841, with a=BP, b=FQ, L=l(a−b), the two interchanged
distances from F,Q to B,P force reflection across the
perpendicular bisector of BP. The order and lengths give
```
 B=0,   P=(a,0),   F=((a+b)/2,−L),    Q=((a−b)/2,−L),
 p=ab,   h=D−1=p/(1+D),    X=(a/2,−l(a)),
 FX²=b²(1/4+s²),      s=(2a−b)/(4(L+l(a))).
```
The last formula rationalizes L−l(a), with |s|≤1/(2√3),
so FX<b.

Use one further variable 0≤u≤1.

* In mode 0, PFR is equilateral, R on the right of PF,
  and from R the ray to K follows that to P clockwise:
  ```
     R=(P+F)/2−l(1)J(F−P),     K=R+D T(P−R,−u).
  ```
* In modes 1–3, from Q the ray to K follows that to P
  clockwise. With e=(Q−P)/D expand K=Q+T(−e,−u):
  ```
               K=P+(h+u²/2)e+u l(u)Je.
  ```

In both cases r=PK satisfies r²=h²+D u² by the cosine law,
justifying the chord range since r<1. Write d=(K−P)/r.
Then W=P+(r/2)d−l(r)Jd.

* In modes 1,2 the second full trapezoid PKQR gives
  R=Q−(p/r)d, QR=p/r. In mode 1 test FR for one.
* In mode 3 use f=KF, e′=(K−F)/f and i=(f²−p)/(2f).
  Since FR=1, KR=D and R is left of FK, take
  R=F+i e′+√(1−i²)Je′, rejecting i outside [−1,1].

The primary low list consists of a,b,FX,r; KQ only in
mode 0; FR only in mode 2; PR only in mode 3; and
```
        WB WF WQ WR WX    KB KF KX    RB RQ RX .
```

### Extension

Put (C,O)=(B,F) on side 0 and (K,R) on side 1. Here C is
a single local letter, not the set of contact centers. The
extra pair CA in V is low; write t′=CA. Both C,A are at
distance D from O. At O the turn from C to A is positive
on side 0 and negative on side 1, by the stated positions
in the clockwise order. Its angle is within the strict
inward angle. With sign chosen accordingly,
```
 f₀=C−O,    z=T(f₀,±t′/D),     A=O+z,
 v=√(1+p−t′²/4),      w=p/(v+l(t′)),
 Y=O+(f₀+z)w/(2v).
```
Indeed v is the distance to the midpoint of CA. The nearer
unit-circle intersection is at distance w=v−l(t′) from
O; the farther is over one away. Append t′, w, the distances
from A,Y to P,Q,X,W, their distances to the other member
of {F,R} besides O, and the distance from Y to the other
member of {B,K} besides C. All are low by the exact contacts
and the seventh-endpoint table. Neither optional mark is used.

### Exact replay

Closed intervals in units 2⁻³⁴ use widened integer products
and integer-corrected root seeds. All true radicands are
nonnegative. Intersect r, f and the trapezoid QR=p/r when
used with [1/128,1]; clip unit directions and R,W to the
coordinate range [−2,2], since their norms are at most two.
Require all low squares in [1/16384,1]. Use FX<b and strict
separations of squared intervals as comparisons. Seven
strict steps cannot fit into seven low ranks. Across such a
comparison a squared ratio above 4^k forces a gain of at
least k+1 ranks. Propagate these lower bounds as in 1841.

Bisect a,b in [1/128,1] and u in [0,1] simultaneously,
depth cap 16. At primary depth n≥6 try t′ in [1/128,1]
through n−1 halvings for both sides. Only when both sides
close for every extension may the primary box be rejected
by this step. No completion using unmeasured sites is needed.

Run with Python 3 and GCC C++20, assertions enabled:
```sh
g++ -std=c++20 -O3 turns.cpp -o turns
(python3 -B masks.py && ./turns) | diff -u replay.txt -
```
For the 170 rows use `masks.py --ledger` (type, t, center
positions, diameters, marks, retained center slots, projected
triple). In replay.txt the projected triples are followed by
raw count, mode, witness word and side. All four searches
close, with 636,514 primary leaves in total.
