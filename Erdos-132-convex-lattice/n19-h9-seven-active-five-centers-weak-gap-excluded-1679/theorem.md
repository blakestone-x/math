# Five centers at seven diameter endpoints: the weak gap is impossible

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting for Erdős–Pach #132 suppose there are
nine strict hull vertices, exactly seven diameter endpoints
and exactly five centers. Normalize the second-largest length
to one. A center has a unit contact to a nonvertex. Write D
for the diameter, m for the minimum and p=D²−1. Then
```
                        p > m²+sqrt(3)m.
```
This leaves the strict-gap case open here.

## Forcing the actual slots

Suppose instead that p≤m²+sqrt(3)m. Write A for the seven
diameter endpoints, X,Y for the other two hull vertices,
I for the ten nonvertices, and T for the **two** members
of A not serving as centers. Write e for the number of
unit hull pairs (marks), j for the number of nonvertices
with two unit contacts and t for those with none. By
[1637](../n19-h9-seven-active-eight-marks-closed-1637/theorem.md)
and [1641](../n19-h9-seven-active-two-vacant-junctions-1641/theorem.md)
we have XY=1, e≤7, j≤3 and e+10−t+j≥20. Hence
```
        e=7,    j=3,    t=0,    seven singles.
```
In particular every site of I lies on the boundary of the
intersection of the five center unit disks. Sites of I are
strictly within the unit disks of X,Y and of both members
of T. Every nonvertex pair has low length (below one).

The five positive short arcs run in center order. Call
a successive pair of centers a slot; identify it with the
intervening open hull chain and the corresponding junction
of the disk intersection. A slot is occupied if its junction
is a nonvertex. The two vacant slots contain X and Y
respectively in their hull chains. Indeed all diameters
cross XY by the strict diagonal sum and inactivity, and
a diameter between two centers exists by 1641. Thus X,Y
are in distinct slots. Apply the insertion argument of
[1646](../n19-h9-seven-active-at-least-six-marks-1646/theorem.md)
to each: move X slightly away from Y as an auxiliary
disk center. Its disk cuts the intersection at Y and
strictly contains I. The new arc has positive length,
the old arcs retain positive length by their nonvertex
contacts and each occupied junction persists. Thus X's
slot must be vacant. Use Y separately in the same way.

As in the layout argument of
[1672](../n19-h9-seven-active-six-nonmatching-weak-gap-excluded-1672/theorem.md),
label the hull cyclically 0 through 8, X=0, Y=y with
2≤y≤4. In fact each open chain has an active site by
crossing. The pairwise crossing rule for disjoint
diameters and bipartition across XY imply the graph G
of diameters is a forest on A without isolates. Thus
enumerate four through six edges, all across XY and
covering A. For every such graph try every two-element T.
The [fan bound](../n19-h6-diameter-fan-1198/theorem.md)
forbids any center intermediate in the cyclic list of
diameter partners of one vertex, so filter accordingly.
A possible mark must, against a disjoint noncrossing
diameter, have both diagonals of the four ends in G;
against XY it must have at least one diagonal in G
when disjoint and noncrossing. These are the strict
diagonal-sum tests; retain all marks passing them.

For every pivot P in A with two center partners U,V
call UV a flank. In each of the 290 surviving profiles
the checker verifies that all flanks are slots outside
the two X,Y slots and have length f<1: no flank is a
diameter or a possible mark. All such slots must be
occupied. But a site of I at that junction must have
distance at most one to P. As in 1672 its distance is
the difference of the perpendicular bisector heights,
the sum being above one. This difference is
```
   sqrt(D²−f²/4)−sqrt(1−f²/4)
                 < sqrt(3/4+p)−sqrt(3/4) ≤ m,
```
a contradiction. Thus only the 37 profiles without
a flank remain. The checker verifies y=4 and maximum
diameter degree two for each. Therefore D<8/7 by
part 1 of [1653](../n19-h9-seven-active-four-directions-1653/theorem.md):
the proof uses just the path forest on A and XY crossing
each diameter, not the spoke count.

## Inserting both missing disks

Let K be the intersection of the seven unit disks at A.
Each of the two newly imposed disks contains I strictly.
In particular every one of the three occupied junctions
survives both insertions. To see **both** new positive
arcs, prove irredundancy even in the complete list.
For either Z in T choose a diameter partner P. If Z
is P's only partner, P belongs to every other disk but
is outside the disk at Z. If P's partners are Z and R put
```
          a=1−1/D,    q=(1−a)P+aR.
```
Then qR=1, qP=D−1<1 and qZ>1 since the distinct rays
PR and PZ have equal length D and q is strictly along
PR. For any remaining active letter L, PL≤1 and RL≤D,
so
```
    qL² ≤ 1−a+aD²−a(1−a)D² = 1−a+a²D² < 1
```
using aD²=D(D−1)<1. Join this witness (P or q) to an
interior point of K, which exists since K contains the
noncollinear I. The segment crosses the circle of Z
strictly inside the other six disks, including the
other added disk. This proves positivity for each Z.

The old arcs remain positive by strict containment near
their contacts. Hence K has the usual seven-arc order
with no triple junction, as justified in 1672. No member
of T can lie in a slot occupied by I. This leaves exactly
ten profiles. Their diameter lists in digit pairs are
```
                 15162738, 15262738, 15263738.
```
Each is of path type 3+2+2, giving p<1/4 by 1653.
Each has eight eligible marks besides 04. Keep every
six-element subset, giving 280 labels. No mark or spoke
at either new disk is presumed from the virtual insertion.

## Local certificates transferred

Write J for the three nonvertex junction pairs. For
nonreciprocal labels add to J, when needed, the actual
inactive junction 0 at 35 if 03,05 are marked or 4
at 18 if 14,48 are marked. At most one is then added.
All actual junctions lie in K and are low to every
active site outside their two supports. The sites used
together are pairwise low (the two inactive vertices are
not both used in these tests).

The ledger uses the exact word predicates of 1672 and
[1666](../n19-h9-seven-active-centers-excluded-1666/theorem.md).
The local tests are used, **not** the global conclusions
for other center counts. A word's entire high edge list
is checked, with orientations allowed by reflection.

* EF (40): BPEFQ with the actual BP, FQ and EF junctions
  in J. This uses no further specified spoke. There are
  seven other nonvertices for the palette check.
* af (56): ABPFQ with the AB and BP junctions and F
  **outside T**. No junction of J links F to another
  letter in the word, so its spoke is low to all four
  other letters. Only the two specified junctions and
  this contact are needed; at least seven nonvertices
  are available outside the three sites.
* single (16), side (8), front (12) use AB, BP and FQ
  junctions plus respectively the extra indicated
  junction at P or F, the extra one at A or Q, or the
  outside diameter partner of Q low to P and all three
  junctions. As in 1666, the pivot arm deletion giving
  three induced disjoint diameters is available. The
  consecutive ordering and rotations refer to K.
* turn (8) and lift (8) require only the displayed hull
  letters and three actual nonvertex junctions, with the
  same G, active marks and J as the selected cases of
  1666 and 1672 respectively. The turn entries use
  kind 0 mode 0. Lift uses no spoke at E or at any
  letter beyond those supplying its three junctions.

The ledger keeps the lower endpoint 1/128, consecutive
length ratios through one at most two from
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md),
the weak-gap lower bound and the stricter p<1/4 than
needed in the earlier wider charts.

## Reciprocal (60)

For 03,05,14,48 all marked, reuse the reciprocal chart
of 1672 with **one** change. The word before symmetry is
B,Y,P,F,X,Q = 3,4,5,8,0,1, with 0 and 4 the junctions at
BP and FQ in K. E=2 is outside T; at least one of 12,23
is in J, so the first corner C supplies W at its actual
junction with E. Of the remaining three corners at least
one is outside T. Thus require **one** of the three
independently tested further contacts instead of two.
It is low to W and to the other corners: among the four
corners only BP,FQ are consecutive, and their junctions
are already occupied by X,Y. The signed rotations about
the corners remain valid on K. The R,K-letter extensions
of 1672 (indices 6,7 in some order before symmetry) use
only their high-pair lists, cyclic positions and W, with
no extra spoke needed. The perimeter cap still holds:
the ten supported nonvertices and X,Y are each exposed
by their unit contacts on K, the latter two by their
junctions; their polygon has diameter one. Thus
12m≤π and m²≤121/1764 by π<22/7.

## New neighboring-junction calculations (72)

In the following charts X,Y are **local** site names.
Orient the word clockwise, after any ledger reflection
i↦4−i modulo nine. Write J₀ for positive quarter-turn,
l(x)=sqrt(1−x²/4) and
```
        turn(v,z)=(1−z²/2)v+z l(z) J₀v.
```
Use the full-pair coordinates of
[1512](../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/theorem.md).
Indeed BF=PQ=D and BQ=PF=1. For a=BP, b=FQ,
```
  L=l(a−b),    p=ab,     B=(0,0),      P=(a,0),
  F=((a+b)/2,−L),    Q=((a−b)/2,−L),    X=(a/2,−l(a)).
```
Here X is the actual BP junction. At a directed base
with clockwise successive letters, a junction lies to
the right by the clockwise turn of outward normals.
The extra neighboring junction U is distinguished from
a hypothetical contact at a missing center.

**Corner modes.** Read BPEFQ. Besides BF,PQ the only
additional diameter is BE in modes 0–2. In mode 3 BE
is a mark. No other high pairs occur besides BQ,PF.
Y=(a/2,−L+l(b)) is the actual FQ junction. The ledger
requires BP,FQ and the extra slot below all in J.

| Mode | Word | Extra slot of U | Labels |
|---|---|---|---:|
| 0 | 12567 | 78 after Q | 16 |
| 1 | 12567 | 23 after P | 16 |
| 2 | 23678 | 12 before B | 28 |
| 3 | 23678 | 12 before B | 8 |

Use E=turn(F,h) in modes 0–2 and E=turn(F,h)/D in
mode 3. BE precedes BF clockwise at B, so 0≤h≤1
by EF²=D²h² or (D−1)²+D h² respectively. Record
the ten lows BP,FQ,FX,PY,XY,EP,EF,EQ,EX,EY.
For mode 0 let (S,O)=(Q,Y), mode 1 (P,X) and modes
2–3 (B,X). Then
```
      U=S+turn(O−S,±z),    z=OU,
```
using minus in modes 0–1 (following on the same
clockwise arc) and plus in modes 2–3 (preceding).
All six lengths to B,P,F,Q,X,Y,E outside S are low;
the other support of U is outside this list.

**Sidepair.** The remaining four have ABPFQ=81267,
G=15162738, J=122378, active marks 17,26,28 and
inactive junction 4 at AB. Besides the two diameters
and BQ,PF, only AP=1 is high within the word. Put
```
  v=(1−h²/2,−h l(h)),    g=a vₓ+sqrt(1−a² vᵧ²),
  A=g v,   Z=A/2+l(g) J₀v,   t=AQ,
  Y=(Q+A)/2+(l(t)/t)J₀(Q−A).
```
As in [1518](../n19-h9-eight-centers-fourteen-spokes-marked-adjacent-subcases-1518/theorem.md)
the clockwise turn from BP to BA gives 0≤h≤2, and
AP=1 gives the unique positive root g since a<1.
The two plus signs give the right-hand junctions of
AB and QA: Z is 4, Y the nonvertex at 78. Record
```
     BP FQ FX AB AQ AX XZ ZP ZF ZQ AF YB YP YF YX YZ.
```
In particular Z is low to every nonvertex. At 23 take
U=P+turn(X−P,−z), z=XU, the junction following X on
the same P arc. Append all seven lows to B,P,F,Q,X,Z,A,Y
outside P. This uses no spoke at F.

## Exact replay

Use the integer interval rules of 1672, units 2⁻³⁴ with
outward 128-bit products, positive reciprocal bounds and
integer-corrected square roots. All low slots are squares,
clipped to [1/16384,1] and below by the weak bound
(sqrt(3/4+p)−sqrt(3/4))². The least listed upper endpoint
bounds the first rank, with the additional perimeter cap
only in reciprocal. Each next rank is bounded by four
times the previous bound and by the upper endpoint of
every slot starting strictly above that bound. The seventh
must cover all listed lower endpoints and four times its
bound must reach one.

For corner and sidepair bisect a,b in [1/128,1] and h
in its indicated range simultaneously to depth 13.
At primary depth d≥7 bisect z in [1/128,1] to depth d+3.
Reciprocal has the identical axes and depths of 1672;
only the threshold on failed contact tests changes from
two to three. Intervals are closed, extension slots
overwritten at each evaluation, and unresolved extensions
allow further subdivision rather than rejection.

With assertions enabled under Python 3 and GCC C++20:
```sh
python3 -B ledger.py > actual.txt
for b in corner sidepair reciprocal; do
  g++ -std=c++20 -O3 $b.cpp -o $b
  ./$b >> actual.txt
done
diff -u replay.txt actual.txt
python3 -B ledger.py --ledger
```
The optional ledger lists G,T,marks,J,test, then the 1672
witness fields or the reflection flag, word and extra
slot for the new charts. The inherited calculations are
dependencies, not rerun here. All new charts leave zero
open primary boxes. This proves only the stated weak-gap
exclusion.
