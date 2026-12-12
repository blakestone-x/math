# One vacant junction at six centers requires an occupied pivot

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, take nine strict
hull vertices and exactly six centers at the second length.
If five of the six junctions are occupied, then:

1. The diameter graph **induced on the six centers cannot be
   a perfect matching**, irrespective of the size of the
   diameter gap.
2. Some hull vertex has two center partners at diameter
   distance and their junction is occupied. In particular,
   with second length one, diameter D and minimum m,
   `D²−1>m²+sqrt(3)m`.

There is no restriction on the number of unsupported sites,
or on the number of marks beyond what follows from the
hypotheses. In particular, fourteen spokes and one unsupported
site force both conclusions. We do not exclude all occupied
pivots, or treat two vacant junctions.

## Incidences independent of the singles

Write H for the strict hull vertices, I for the other ten
sites, C for the six centers with unit contacts to I, and
V=H−C. A unit pair in H is a mark, one between H and I
a spoke. Seven lengths are low (below one), all at least
1/128 by the rich factor-two bound of
[1454](../n19-h9-six-matched-centers-fifteen-spokes-excluded-1454/theorem.md).

Use the opening geometry of
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md),
before its full-occupation hypothesis. Every center has a
diameter partner and all distances touching I are at most
one; all I-pairs are low. The intersection K of the six
closed unit disks at C has positive short arcs in center
order. Each occupied junction has exactly the indicated
two contacts. With five such sites there are at most
fifteen spokes, so at least five marks since the unit
length has to occur on at least twenty pairs. We do not need any singles (sites on open arcs with
exactly one contact).

Use the graph and gap checks of
[1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md)
**before its strict minimum ledger**. Number H cyclically
with V={0,u,v}, u≤v−u≤9−v, using dihedral symmetry. Enumerate
diameter graphs in increasing edge order, with disjoint
diameters crossing, centers active, at most two center
partners at any vertex and no center intermediate in a
diameter fan. A pivot is a vertex with two center partners.
They are consecutive in C by the crossing and fan argument
there. The bound D≤sqrt(2) in 1435 used only these graphs.

Try each vacant junction (the gap). Every partner of a
noncenter outside the gap chain must be a pivot, as in
1435. Indeed the noncenter's open disk contains K by
[1405](../n19-h9-four-second-pairs-seven-center-gap-localization-1405/theorem.md),
since the five occupied junctions are strictly within
one of the noncenter and every arc has at least one such
endpoint. A partner with no center partner is already
in K; one with a unique center partner has its unit
projection from that center in K by 1435, impossible in
either case. No property of unsupported sites is used.

The script checks by strict diagonal sum that the two
center partners of each pivot are at low distance x: some
disjoint noncrossing diameter fails the two-diameter-diagonal
test. If their junction is occupied, the two-disk projection
of 1435 gives
```
 m ≤ sqrt(D²−x²/4) − sqrt(1−x²/4)
   < sqrt(D²−1/4) − sqrt(3)/2,
```
giving the claimed gap inequality. With **no occupied
pivot** the script finds no pivot at all, 106 matched
graph-gap choices and ten with two isolates and two
disjoint edges.

The latter ten are impossible by the local checks of
[1448](../n19-h9-six-center-fifteen-spoke-perfect-matching-necessary-1448/theorem.md).
Specifically they are its no-pivot graphs with two
isolates, all active noncenters in the gap chain. The
induced-four packing bound and at least five marks apply
unchanged; the inactive mark test needs only the five
occupied junctions. The front and flip tests use three
junctions, opposed four, inactive two plus an inactive
hull vertex, and jointD four plus their centers. No open-arc
single is used in any of these tests. It is the incidence
and interval part of 1448 that transfers, not a claim of
full support for I.

## Matching with arbitrary pivots

It remains to exclude a matched C. We now allow pivots,
including occupied ones, and impose **neither** minimum
gap inequality. Disjoint diameters cross, so cyclically
labeling C by 0,...,5 gives the matching 03,14,25. Its
three directions modulo π are separated by at least
δ=2 acos(1/D)=2 atan(sqrt(p)), p=D²−1: orient to the
smaller angle, and bound the sum of two diameter vectors
by two cross distances at most one. Thus p≤1/3.

The matching filter in `masks.py` uses all 151 graph-gap
choices, not only the 106 without pivots. As in 1454,
enumerate all mark counts from five up. Disjoint
noncrossing mark and diameter require two diameter
diagonals, two such marks require at least one. At an
inactive hull vertex (no diameter partner), two or more
center marks must be exactly two to the gap centers,
since that vertex lies in K. Two inactive vertices cannot
be marked together if either lies outside the gap chain,
by the open-disk containment above.

This gives 66,463 assignments. Use the same incidence
patterns as 1454. Namely A,B,P,U,F,Q are cyclic in either
orientation, A,B,P,U consecutive centers with AB,BP,PU
occupied. On these six letters exactly BF,PQ,AU are at
D; BQ is marked; PF and any subset of AP,UB,AF,UQ can
be marked. Every other pair there is low. For a site Y
at FQ use either its occupied junction or an inactive
hull vertex outside the word with YF=YQ=1 and all its
other distances to the letters low. Its distances to
the other measured I-sites are low in both cases. F,Q
need not themselves both be centers.

* **24,702 single and 1,491 inactive_single:** PF low,
  use Y. Here “single” denotes one mark among BQ,PF,
  not a site on an open arc. The `front.cpp` certificate
  of 1454 applies unchanged. It uses p≤1/3 but never the
  weak gap, rotating at B, the AB junction and P only.
* **31,070 full and 186 inactive_full:** PF marked, use
  Y and one occupied continuation at UF or QA.
* **9,014 double:** PF marked, use both continuations
  at UF and QA; no Y is needed.

## Two additional ranks near the packing limit

We show that whenever p>.33 there must be a low length
below .20 and a low length above .98. These need not be
measured in the local chart.

First, K lies strictly inside the center hexagon by the
[six-center packing bound of 1420](../n19-h9-four-second-pairs-six-center-matching-excluded-1420/theorem.md).
That geometric inclusion uses no occupied junction. To
recall it, for any cyclic order A,B,U,F,Q,W on C put
```
 r=(A−F+B−Q)/2,  d=(A−F−B+Q)/2,  q=(A−B+F−Q)/2.
```
The directed matching angles are between δ and π−2δ by
their crossing order. Thus |r|²≥4p/(1+p)>.992 and
|d|≥sqrt(p)>.57, with r perpendicular to d. The cross
lengths |r±q| are at most one, giving |q|<.09.
Both AB and FQ are longer than .48 since their vectors
up to sign are d±q. On the outward normal of AB the
positive component of the midpoint displacement r has
square above .992(1−(.09/.48)²)>.95. But the two disks
at F,Q confine K within squared distance less than .95
of the FQ midpoint. This proves the inclusion for every
side. Moreover |r±q|≥2|r|−1>.98 by the other cross length.
Cycling shows **all** step-two center distances exceed .98.

Consequently every member of V has a center partner:
otherwise it lies in K despite being globally exposed.
For assignments satisfying this last partner condition
the script verifies both that some step-two center pair
is low and that some T in V has exactly one center partner,
say R. The former gives the upper witness. For the latter
consider TR along with the three matching lines. Other
than the two arms at R, every pair of lines is separated
by at least δ modulo π by the same vector-sum argument,
since T has no other center partner. The angle of the two
arms is at most π/3 by the diameter bound and is at least
m/D by the chord bound. Among the four successive gaps
at most one can join the arms. Hence
```
                π ≥ 3δ+m/D,
```
as δ>1 and m≤1<D. Indeed atan z≥z−z³/3 at z=sqrt(.33)
gives δ>1. If m≥.20 this contradicts
3+.20/(6/5)>22/7. This proves the lower witness.

## Revised joint chart and replay

Use exactly the full-pair positions and rotations of 1454.
In clockwise order, X at BP, W at PU, Z at AB, put a=BP,
b=FQ, h=XZ≤w=XW by reflection, l(x)=sqrt(1−x²/4). Then
```
 p=ab,  L=l(a−b),  B=0, P=(a,0),
 F=((a+b)/2,−L), Q=((a−b)/2,−L), X=(a/2,−l(a)).
```
The primary low list BP,FQ,FX,XW,BW,FW,QW,XZ,PZ,FZ,QZ,WZ
and its strict comparisons are unchanged. Add U,A in that
order at W,Z with their optional marks as above and check
AU²=1+ab. Add either UF or QA continuation, followed by
the opposite continuation or Y=(a/2,−L+l(b)), allowing
both continuation directions after the reflection.

In contrast to 1454, **delete** the lower bound on each
primary length from the weak gap and the entire selected
single test. Instead, once U,A are added, whenever
sqrt(BP²·FQ²) is certified above .33, append the two
witness intervals for squared lengths: [0,.05] and
[.96,1]. The stored upper endpoint floor for .05 is
still above .04; the lower endpoint for .96 is rounded
down. The witnesses may coincide with chart lengths;
only certified strict comparisons are used. Thus this
step does not presume that the witnesses are new ranks.

The replay uses the closed interval, chain and rank
arithmetic of 1454: integer endpoints in units 2^−34,
signed 128-bit products, corrected square-root seeds,
low lengths in [1/128,1], and rejection of seven
successive strict steps or primary rank at least seven
with the factor-two bound. Bisect all four primary
variables together from [0,1] to depth fourteen; at
depth d≥7 try PU through depth d+2 then AB through
depth fourteen. At primary depth fourteen try both
continuation stages with chord depth fourteen. All
secondary chords start in [1/128,1]. A surviving
extension only permits further primary subdivision.

Run with assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -std=c++20 -O3 joint.cpp -o joint
./joint >> actual.txt
diff -u replay.txt actual.txt
```
The revised joint chart closes with zero unresolved
primary boxes. This proves both claims for one vacancy.
