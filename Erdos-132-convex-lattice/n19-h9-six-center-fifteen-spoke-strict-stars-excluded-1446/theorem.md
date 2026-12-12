# The one-vacancy six-center graph is not two stars

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, let there be nine
strict hull vertices and fifteen spokes at the second length
from exactly six centers. The diameter graph induced on the
six centers cannot be two disjoint three-vertex stars. We do
not prescribe any count of second-length hull pairs.

**Corollary.** In this row, with the second length one,
diameter D and minimum m, necessarily
```
                    D²−1 ≤ m²+sqrt(3)m.
```
Indeed [1435](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md)
gives twelve induced graph and gap types. An isolated
center already implies this bound by
[1440](../n19-h9-six-center-vacancy-strict-isolates-excluded-1440/theorem.md).
Among graphs without isolated centers, the path plus edge
is excluded by
[1441](../n19-h9-six-center-vacancy-path-perimeter-excluded-1441/theorem.md)
and a matching requires the stated bound by
[1442](../n19-h9-six-center-vacancy-matching-weak-gap-1442/theorem.md).
The present theorem removes the four types with center
edges 02,03,14,15 (740 labels in 1435). The only induced
graphs left are a perfect matching and two disjoint edges
with two isolates. Neither is excluded here.

## The gap ledger

Use H for the nine hull vertices, C for the six centers
and I for the ten other sites. By
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md),
in the intersection K of the six closed unit disks at C,
all I-sites are supported: five singles on open arcs and
five occupied junctions. There is one vacant junction, the
gap. Arcs are positive and shorter than semicircles in
center order. I-pairs are below one and distances touching
I are at most one.

Suppose the induced graph is two stars; call the two
degree-two vertices in this induced graph the hubs.
The two hub flanks (pairs of center partners) are distinct,
so at least one of their junctions is occupied. By 1435
each flank is between consecutive centers and shorter than
one. At a flank of length x the unique distance minimizer
from its pivot (a vertex with two center partners) into the
two disks is the nearer intersection, at distance
```
                 w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4).
```
Thus m≤w(x)<w(1) at an occupied flank, giving
```
             p=D²−1>m²+sqrt(3)m,         D>1+.86m.              (1)
```
All diameter-active hull vertices then have at least one
center partner by 1440. **We do not assume the full
diameter graph is two stars.**

Let A be the active vertices, Z=H−A, z=|Z|≤3. Use N(i)
for all diameter partners of i, S(i)=N(i)∩C, B for the
pivots and U for the pivots with occupied flank junction.
The script `verify.py` uses a fresh enumeration: as in 1435
label H cyclically and take H−C={0,u,v} with
u≤v−u≤9−v up to rotation and reflection. Require disjoint
diameters to cross, all centers active, no center
intermediate in a diameter fan and at most two center
partners, using the fan bound in 1435. Require induced
degrees 1,1,1,1,2,2 with the two hubs nonadjacent, and
S(i) nonempty on A. For every such graph the script
verifies no triangle or four-cycle, a center on both open
chains of every diameter, and the flank facts (a unit flank
would violate strict diagonal sum against a disjoint
noncrossing diameter).

Let J be the strictly convex polygon of I∪Z as in 1435,
L the number of its sides longer than m, d the number
of its minimum diagonals, and M the set of minima within
A. We have D≤sqrt(2) from two disjoint center diameters
without other diameters on their ends by the vector sum
in 1435. Thus m≤π/10<.315 and D+m<sqrt(3).
Use the local tests of 1435 and 1441:

* M consists only of hull sides between leaves with the
  same sole partner. Each active vertex has at most one
  mixed minimum, meaning to J. A mixed minimum to Z needs
  adjacency in H and the Z target cannot be shared.
* Within J, minima touching I are sides. A minimum diagonal
  needs all three insertions from Z in the gap slot and
  would join the outer two, so d≤1. In fact it costs at
  least one long side **in the gap slot itself**. Otherwise
  write the slot X,T,W,T',Y with TT'=m and all steps m.
  Then XY≤3m and the two gap-center normals at X,Y differ
  by at most 1+3m≤1+3π/13<sqrt(3), since J has diameter
  at most one and the gap centers are not at D. The shorter
  turn is below 120 degrees. As in 1441 its chain through
  W would give angle TWT'>60 degrees; the reverse chain
  would project more than 9m/2 onto its direction bisector.
  Both are impossible. Thus L≥d.

For R⊆A the vertices with mixed minima, counting at least
twenty minimum pairs gives
```
  20 ≤ |M|+|R|+10+z−L+d,     0≤L−d≤cap:=|M|−1−|A−R|.
```
In particular M is nonempty. Also R is nonempty since
|M|≤|A|. A mixed neighbor is within one of the active
vertex's diameter partner, giving D≤1+m<1.315.
Consequently the hypotheses of
[1434, part 2](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
hold, and mixed minima to I are also injective.
Each leaf going to I needs a single supported by its
unique partner. For any nonleaf going to I every support
must be in S(i), else it is adjacent at D to every
diameter partner by the support test in 1435, giving a
four-cycle. Thus a vertex outside U going to I needs a
single, since two supports would give an occupied flank.

## Inactive targets and linked pairs

Write X₀=U∩R. Each of these pivots uses its own occupied
junction by uniqueness, so their flanks have a common
length x with w(x)=m. If any U flank is in M, w(m)≥m
forces every X₀ flank into M.

For a mixed pair iT with T in Z, S(i) must include a gap
center. Indeed if there are two partners in C, their
flank must be the gap. Otherwise, writing P for the sole
center partner, apply the angular argument in 1441. It
uses only iP=D and iQ≤1 at every other center Q, not that
i lacks **noncenter** partners. Explicitly, the unit
projection on Pi is on the open arc: use segment convexity
or, at PQ=D, squared distance (D−1)²+iQ²/D<1. The adjacent
centers are within one of P and i. By the disk margin of
1434, both angular margins at P are at least
π/3−acos(D/2), whose sine is at least (D−1)/sqrt(3).
The acute or zero angle iPT has sine below m/(2D) by
angle iTP>150 degrees, so PT is in the same arc.
A globally exposing normal at T makes angle between
60 and 90 degrees with T−P. The endpoint on its side
must be vacant: if occupied at E then iE≤1 gives angle
iPE<60 degrees, and angle iPT<10 degrees, placing E at
offset below 70 degrees on that short arc. This would
project beyond T along the normal.

Call an M-pair linked if both leaves have mixed minima
to I. Their mixed sites are distinct singles on their
common partner's arc. By the strip lemma of 1441 they
give a J-side, and if this has length m then w(m)=m.
That argument uses only (1), containment of J in the
partner disk and the single-support conclusion here:
in units m the linked leaves are (0,0),(1,0), their
partner is below, and every J-site has height strictly
below −sqrt(3)/2. The two mixed sites are both on the
circle, so the tangent argument in 1441 applies at
both ends. These sides are distinct by injectivity and
cannot be in the gap slot. Hence if the number linked
exceeds cap we must have w(m)=m, even if d=1 by the
separate loss in the gap slot. Reject in that event if
any X₀ flank is outside M.

## Selecting the charts

The script tries each gap, nonempty subset M of eligible
sides, and set of missed vertices A−R within budget.
For each, try every partial matching from R−U to Z using
the adjacency and gap conditions just proved. All other
mixed targets lie in I; allow at most five assigned
singles. Apply the flank and linked tests above.

At each hub P the checker lists all its diameter partners
in hull order starting after P. The endpoints of this fan
are its center partners. Set λ=asin(m/(2D)). Call the
fan complete if all k consecutive steps of this list
are in M. Then the full angle at P is 2kλ as the rays
are ordered in the hull angle. We have 1≤k≤4 by the
three noncenters. This completeness condition concerns
only the fan, not occupancy of its junction.

Count the hubs in X₀ and add the number of complete fans.
When there are no hubs in X₀, also add one if the linked
count exceeds cap. Whenever this sum is below two, the
script verifies z=1, cap=0 and that a pivot i has a
minimum to the inactive vertex T. Its flank is the gap.
Both J-neighbors X,Y of T are at m since L=d=0. Orient
the inward semicircle at T from the hull side Ti. The
later of TX,TY has direction at least 120 degrees by
minimum separation. T must be in the gap slot: otherwise
the two neighbors on a common short arc give angle
XTY>120 degrees by the minor cap tangent bound of
[1424](../short-cap-minimum-insertion-diagonals-1424/theorem.md),
impossible with Ti also at m. Thus the later neighbor Y
is supported by one of the two flank centers P. Its angle
from TP is at least acos(m/2)>80 degrees since PY=1,
TY=m and TP≤1. But TP makes more than 150 degrees with
Ti by (1) and iP=D, so its angle from TY is below 60
degrees. This rules out those ten assignments.

For the remaining assignments label the hubs 0,1 and
the other centers 2,3,4,5 in cyclic order, reversing
if needed. The script verifies S(0)={2,3}, S(1)={4,5}.
Let x_i be the flank length at hub i, ω_i the half-angle
there, so x_i=2D sin ω_i and 0<ω_i<π/6. Select a row
below, choosing which hub to label 0 as indicated:
```
 mode    conditions used
 S       w(x₀)=w(x₁)=m, hence ω₀=ω₁
 Kk      ω₀=kλ,  w(x₀)=m
 Lk      ω₀=kλ,  w(m)=m
 Ok      ω₀=kλ,  w(x₁)=m
 Fkh     ω₀=kλ,  ω₁=hλ
```
With both hubs in X₀ use S. With exactly one, use K if
that hub has a complete fan, O otherwise (the other fan
must be complete). With neither use L if the linked count
exceeds cap (using K1 instead if k=1 since x₀=m), and F
otherwise. A gap index g denotes the missing junction
between g and g+1 modulo six. In S exchange hubs by the
reflection i↦1−i to send gap 5 to gap 1 if necessary.
Collect the possible gap indices as a bit mask for each
mode with bit value 2^g.

## Five parameters and six center positions

The implementation in `charts.cpp` uses the chart of
[1421](../n19-h9-six-full-centers-strict-stars-excluded-1421/theorem.md),
but allows an independent fan parameter and does not
require the vacant junction. Its five variables are
(z,q,s₀,s₁,t); here z is a real variable, no longer
the count of inactive vertices.

* S uses z=D−1, t=sin ω₀=sin ω₁, obtaining m=w(x₀).
* The other modes use z=sin λ, m=2zD and ω₀=kλ. In F
  use t=D−1 and ω₁=hλ. In K,L,O use t=sin ω₁ and let
  c be cos ω₀, cos λ, cos ω₁ respectively. Then
  ```
            1/D² = 1+4z(z−c),      p=4z(c−z)D².
  ```
  Indeed the equality w(x)=m gives
  1=D²+m²−2Dm cos ω for x=2D sin ω, by squaring or
  the triangle to the nearer intersection. In L use
  x=m. These equations need only the stated length
  equality, even if the corresponding corner is vacant.

Use complex multiplication for planar vectors, write J₉₀
for counterclockwise quarter-turn and F(x,y)=(−x,y) for
reflection. Let P₀=(0,0), P₁=(q,0) with q the hub
distance. The other centers lie above this line in
counterclockwise order. The two rays to hub 0's partners
are acute above the positive horizontal since they have
length D but their ends are within one of P₁. Likewise
for hub 1 above the negative horizontal. Let s_i be the
sine of half the smaller of these angles at hub i, in
its corresponding first-quadrant coordinates. Use
```
 f_i=(cos ω_i,sin ω_i),   a_i=(1−2s_i²,2s_i sqrt(1−s_i²)),
 e_i=a_i f_i,             b_i=a_i+2 sin ω_i J₉₀(e_i),
 P₂=D a₀,    P₃=D b₀,    P₅=P₁+D F(a₁),    P₄=P₁+D F(b₁).
```
Thus b_i is the ray after rotating a_i by 2ω_i. Compute
the multiples of λ by powers of (sqrt(1−z²),z). Require
2qD(b_i)_x≥q²+p by the distance bound to the other hub.

For each occupied junction X_j between centers P_j,P_(j+1)
use
```
 X₀=(q/2,sqrt(1−q²/4)),
 X₂=w(x₀)e₀,              X₄=P₁+w(x₁)F(e₁),
 w(x_i)=p/(D cos ω_i+sqrt(1−x_i²/4)).
```
In particular require w(x_i)≥m when that junction is used.
For j=1,3,5 put U=P_j, V=P_(j+1), d=|V−U| and
```
         X_j=(U+V)/2 + sqrt(1−d²/4) J₉₀(V−U)/d.
```
The plus sign follows from the positive short turn between
the two unit normals in center order. As usual at a flank
the farther intersection is impossible at distance above
one from the pivot.

## Interval bounds and replay

Use 1421's seven low ranks d₀=m<...<d₆<d₇=1, with
d_(j+1)≤2d_j by the rich-length bound since each low
length occurs at least twenty times. Thus m≥1/128.
The chart's starting intervals use
```
 D−1 in [.006,.316],   sin λ in [1/512,.158],
 sin ω_i in [1/512,1/2],   q in [1/128,1],
 s_i in [0,.708].
```
The decimal endpoints round down on the mesh, with slack
by (1), D≤1+m, m<.315, x_i≥m and the acute angles.
Clip 1/D² into [1/2,1], D into [1,1.316], m into
[1/128,.316], q and flanks into [m,1], fan cosines
into [.866,1], first-quadrant unit components into [0,1]
and normalized perpendicular components into [−1,1].
Use the enclosing lower bound in lower comparisons with
m or m². The positive second component of a_i can also
be recovered from its first by the unit norm.

Test the eleven nondiameter center pairs and all pairs
of occupied junctions or of an occupied junction and a
nonincident center. Each squared length must lie in
[m²,1]; the junction comparisons are low. Center pairs
possibly at one are only listed as low if their upper
bound is strictly below one. The slots for X_j are
6+j. A mask bit g leaves out every comparison involving
X_g; if a bound fails on a pair, retain only gap bits
omitting that pair. Skipping a comparison when all
remaining bits omit it stays safe as the mask only
shrinks.

For each remaining bit and its listed low squared
intervals [a,b], start at the upper bound on m² and
replace the current U six times by
```
     min({1,4U} union {b : a>U}).
```
As in 1421 this bounds the next rank squared from above:
any listed square above U needs at least that rank.
Reject the bit if finally 4U<1 or some listed lower
bound exceeds U.

Use GCC C++20 and assertions enabled. The outward arithmetic
is in units of 2^(−34), with signed 128-bit products, positive
division checks, square roots on the nonnegative part with
integer correction of the initial estimate, and closed
children bisecting all five coordinates simultaneously.
A box is closed only when the whole mask is empty. At
depth twelve still-live boxes would count as open.
```sh
g++ -std=c++20 -O3 charts.cpp -o charts
( python3 verify.py && ./charts ) | diff -u replay.txt -
```
From 2,526 initial graph-gap labels of this broader
enumeration, 741 enter the charts, giving 1,261
label-mode-gap combinations and 55 distinct mode-gap
cases. The fourteen merged chart runs have 39,351,259
closed leaves in total and zero open boxes. This proves
the exclusion without treating a necessary label as a
realized configuration.
