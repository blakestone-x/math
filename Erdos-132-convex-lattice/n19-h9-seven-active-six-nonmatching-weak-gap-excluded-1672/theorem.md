# A seventh diameter endpoint outside six nonmatching centers forces the strict gap

**Theorem.** Consider an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 with nine strict hull vertices,
seven diameter endpoints, and six centers. A center is a hull
vertex with a contact to a nonvertex at the second-largest
length, normalized to one. Suppose the diameter graph induced on
the six centers is **not** exactly three disjoint edges. Then for
diameter D and minimum m,
```
                    D²−1 > m²+sqrt(3)m.
```
This excludes only the weak-gap case under these hypotheses.
In particular there is no assumption here that the noncenter
diameter endpoint supports any nonvertex.

## Counting slots

Suppose instead that p=D²−1≤m²+sqrt(3)m. The seven low
lengths below one are at least 1/128 and have consecutive
ratios through one at most two, by the rich-gap bound in
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
Write I for the ten nonvertices, e for the number of unit
hull pairs (marks), t for the number of unsupported sites
of I and j for the number of sites in I with two unit
supports. By [1637](../n19-h9-seven-active-eight-marks-closed-1637/theorem.md)
the two inactive hull vertices X,Y satisfy XY=1 and e≤7.
Every center is a diameter endpoint. Call the one remaining
diameter endpoint T; it has no contact to I at length one.

As in [1641](../n19-h9-seven-active-two-vacant-junctions-1641/theorem.md)
there are 10−t+j unit pairs touching I, since the only
supports are centers, at most two for each site. Thus
```
               20 ≤ e+10−t+j,     j≥3+t.
```
Initially use the intersection K of the **six** center unit
disks. Its six positive short arcs are in center order, with
each nonvertex double at a distinct junction. A slot is a
pair of successive centers, identified with the open strict
hull chain between them and the corresponding disk junction.
Vacancy means not occupied by a site of I.

Disjoint diameter chords cross, and every diameter crosses
XY: otherwise the two diagonals have sum greater than D+1,
so are both diameters, contrary to inactivity. At least one
diameter joins centers, since T can have at most two center
partners by the [fan bound](../n19-h6-diameter-fan-1198/theorem.md).
Thus X and Y lie in distinct slots. These slots are vacant
by the insertion argument in
[1646](../n19-h9-seven-active-at-least-six-marks-1646/theorem.md):
move X a little away from Y preserving strict order and all
its distances below one to I. Its disk now cuts K at Y;
every old arc retains positive length by a nonvertex contact,
and every junction occupied by I is preserved locally. The
new positive arc must insert in the slot of X, so that slot
is vacant. Apply separately at Y.

## The finite layout check

Label the strict hull cyclically 0,…,8, with X=0 and Y=y
in {2,3,4}, using the shorter chain. The diameter graph on
the seven active vertices is bipartite across XY with no
isolates and no cycles. For the last fact, in a cycle of
length at least four remove the ends of an edge. The two
remaining path ends lie on the same side of its line:
their edges to the removed ends cross each other. Successive
vertices on the path alternate sides by crossing with the
removed edge, forcing odd cycle length. Thus there are
four to six diameters.

The checker takes all crossing lists G of those sizes on
the seven active vertices with every edge crossing XY and
all endpoints covered. It tries every choice of T. It
discards the induced three-edge matching and any list with
an intermediate diameter partner in cyclic order that is
a center (the fan bound). This gives 74 profiles.

Whenever an active vertex P has two center partners U,V,
call UV a flank. The checker verifies in each profile that
all such distinct flanks are slots, disjoint as a **slot
list** from the two slots at X,Y, and each has length
f<1. Indeed none is a diameter or an eligible mark.
For eligibility, against a disjoint noncrossing diameter
both diagonals must be diameters by the strict sum; against
XY at least one must be a diameter.

Each flank is vacant. A nonvertex at the junction would be
at unit distance from U,V and at most one from P. The two
circle intersections have distances from P given by the
difference and sum of the two perpendicular bisector heights;
the sum exceeds one. Thus the only possible distance is
```
      sqrt(D²−f²/4)−sqrt(1−f²/4)
            < sqrt(3/4+p)−sqrt(3/4) ≤ m,
```
by strict increase in f and the weak gap. This holds even
when P=T. The counts for one, two, three and four flanks
are 15,40,11,8. With j≥3 only one flank is possible,
and j=3, t=0, e=7. Thus precisely the X,Y and flank slots
are vacant.

## A virtual seventh disk, not a seventh spoke

In all fifteen profiles the checker verifies y=4 and that
some center U has T as its **only** diameter partner. Thus
U belongs to K, but UT=D>1. Inserting the unit disk at T
must give a positive arc. Indeed take an interior point of
K strictly inside the disk near a site of I, and join it
to U. The new circle meets the interior of K. Each old
arc retains positive length and each nonvertex junction
persists because I is strictly within the new disk. The
arcs are in cyclic order of the seven endpoints: at any
active arc site A+v of the disk about A, the outward normal
v satisfies v·(B−A)≥|B−A|²/2 for every other disk center B,
so −v exposes A. The arcs are single intervals by the short
circle inequalities. With all seven arcs positive, no
junction has three supports: a middle normal in the cone
of two others would expose just that junction, whereas
the corresponding disk must have a positive boundary arc
(the two other disk inequalities sharing that point force
strict inequality for the intermediate disk elsewhere on
their intersection, by a positive linear combination
of the inequalities in displacement coordinates).

Consequently T must be in one of the three vacant original
slots. This removes five profiles. The remaining ten have
T in {1,3,5,8}; none of the three nonvertex junctions J
uses T. The seven-disk order now applies to **geometry**
but only the six original centers are guaranteed spokes.
In digit pairs the possible G are
```
              15162738   15262738   15263738.
```
They have path sizes 3+2+2. In particular p<1/4 by the
four-direction argument of
[1653](../n19-h9-seven-active-four-directions-1653/theorem.md):
choose one diameter per component and XY; the direction
bounds use only this diameter graph and inactivity of X,Y,
not any spoke at T. Besides XY there are eight eligible
marks per profile. Keep all six-element choices, giving
280 labels.

## Transfers after insertion

Use the local certificates and word formats of
[1666](../n19-h9-seven-active-centers-excluded-1666/theorem.md)
and the original calculations cited there, **not** its
global conclusion. The ledger checks the same full high
pairs and actual junctions on the seven-disk order. Slots
18 and 35 are not occupied by I. Except in the reciprocal
calculation below, at most one inactive junction is added:
0 at 35 if 03,05 are marked or 4 at 18 if 14,48 are marked.
Such a site lies in all seven disks and contacts exactly
its two indicated supports, even if one is T.

* **D** (112) uses a nonvertex contact of E unshared in
  BPEFQ. The checker additionally requires E≠T. **EF**
  (20) uses an actual EF nonvertex junction instead. In
  both tests BP and FQ are actual nonvertex junctions.
  The other seven nonvertices needed in the palette
  completion are still available.
* **af** (24) uses an unshared nonvertex contact of F
  within ABPFQ, so the checker additionally requires F≠T.
  AB and BP use actual sites.
* **single, side, front** (12, 8, 16) need only the
  indicated junctions and hull letters, with the extra
  arm in front. These have the same contact, order,
  outside-letter and low-length tests as 1666. No spoke
  at any other letter is used. The **turn** certificate
  (20) uses only hull letters and three specified nonvertex
  junctions. It requires no other spoke.

These tests account for 212 labels. The remaining 68
are checked with the following two new calculations.

## Lift: eight labels

After the possible reflection i↦4−i modulo nine,
T=1, G=15162738, J=236778 and the marks among active
vertices are 17,28,37. Read clockwise
```
                B,P,E,F,Q,C = 7,8,1,2,3,6.
```
Thus E=T cannot supply a spoke. Instead EC=D, CB has
a nonvertex junction H and C is low to B,P,F,Q.

Write J₀ for positive quarter-turn, l(a)=sqrt(1−a²/4),
turn(v,z)=(1−z²/2)v+z l(z)J₀v. As in 1666 set
```
 a=BP, b=FQ, L=l(a−b), p=ab,
 B=(0,0), P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L).
```
Here use X,Y locally for the actual nonvertex junctions
(a/2,−l(a)), (a/2,−L+l(b)) at BP,FQ. The same derivation
from BF=PQ=D, BQ=PF=1 applies. Since BE=1 and BE precedes
BF clockwise, E=turn(F,h)/D for h∈[0,1], using
EF²=(D−1)²+D h²<1. Use the ten lows BP,FQ,FX,PY,XY,
EP,EF,EQ,EX,EY. Now
```
 C=E+turn(D(B−E),z),    CB²=(D−1)²+D z²<1,
 H=C/2+l(g)J₀C/g,       g=CB.
```
Both signs of z in [−1,1] are included. H lies right of
the directed side CB by the clockwise outward normal turn,
giving the plus sign. Append C's six lows to B,P,F,Q,X,Y
and H's six lows to P,F,Q,X,Y,E. No narrower diameter
bound from a different graph is used.

## Reciprocal: sixty labels

Now both inactive vertices have two active supports. Use
the six-site coordinates, longest-arm symmetry, order and
extensions through W,E of
[1665](../n19-h9-seven-active-reciprocal-arms-1665/theorem.md).
Here the original word B,Y,P,F,X,Q is 3,4,5,8,0,1. In
particular both inactive vertices are actual seven-disk
junctions; the two arm equations and all their low distances
still hold. E=2 lies between Q and B and at least one
of 12 and 23 is in J. Thus W is a real junction between
E and the selected corner C. The signed rotations for W
and E use the seven-disk order, with no spoke assumption
at T. The perimeter bound m≤π/12 holds since the ten
supported sites and X,Y are exposed in the seven-disk
intersection and their polygon has diameter one.

One corner is T, necessarily different from C. Accordingly
try the three remaining contact tests of 1665 independently,
now requiring just **two** to pass. Their rotations use the
same sign as W at the respective corners. These two real
contacts exist by the definition of center, are distinct
from W and are low to the six sites except their respective
supports: among the corners only BP,FQ are consecutive
active pairs, already occupied by X,Y.

Add the two unused active letters R,K (indices 6,7 in
some order before symmetry). By the three G lists we
can choose R with E its unique diameter partner. The
other, K, has exactly one partner among Q,E,B. Write
```
       V(s)=(1−s²/2,s l(s)),       −2≤s≤2.
```
Try R=E+D V(s), then K=N+D V(s′) for each choice N among
Q,E,B, using separate parameters. This parameterizes
the entire circle. Before symmetry both letters lie
strictly between P and F in clockwise order; use the
left half-plane of PF, hence det(F−P,R−P)>0 and likewise
for K. Under the symmetry of 1665, E is instead allowed
on either short list Q,E,B or P,E,F. For the latter
use the other directed chord QB for the two new letters.
These sign tests keep equality as a relaxation.

Both R,K have low lengths to X,Y,W, to each other and
to the ends of the chord on their own side: 56,57,58,
67,68,78 are all low by the lists. The distances from
each to the other three letters on E's side, except its
specified diameter partner, are at most one. The checker
allows one for the endpoints of E's side and for KE
if N≠E. Each such optional interval containing one uses
a duplicate t² (t=CE) in its low slot. No length to the
two additional spoke witnesses is tested. Each extension
restarts from the appropriate fixed prefix of the low list.

## Exact replay

Both checks use the seven-rank upper test of 1666 with
the same weak lower bound and low-length range. Only
reciprocal adds 1665's outward π/12 cap. Units are 2⁻³⁴,
products and reciprocals round outward via signed 128-bit
arithmetic, C++20 signed shifts and positive denominators,
and square-root seeds are corrected by integer comparisons.
Bounds on narrowing leave room for signed 64-bit sums.

Lift bisects a,b in [1/128,1] and h in [0,1] simultaneously
to depth 18. At primary depth d≥7 bisect z to depth d+3,
adding H at terminal z boxes. Reciprocal uses the primary
depth 13 and extension depths d+1 of 1665. At d≥9 add
the R trial at surviving W,E boxes after the contact
tests; at d≥12 add K at surviving R leaves. Both new
angular variables are bisected to depth d+3. Only complete
exhaustion rejects; undecided extensions permit further
primary subdivision.

With assertions enabled:
```sh
python3 -B ledger.py > actual.txt
for b in lift reciprocal; do
  g++ -O3 -std=c++20 $b.cpp -o $b
  ./$b >> actual.txt
done
diff -u replay.txt actual.txt
python3 -B ledger.py --ledger
```
The optional ledger shows G,T,marks,J,test and the 1666
witness fields, or the reflection flag for lift. The two
new charts close 171,732 and 78,226 terminal primary boxes
respectively, leaving the strict-gap case as claimed.
