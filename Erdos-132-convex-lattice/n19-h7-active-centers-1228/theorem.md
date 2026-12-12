# Seven strict hull vertices force seven diameter-active sites

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132, if there are seven strict hull vertices then all
seven must be diameter-active. In fact, writing A for all sites on
diameter pairs, B for the remaining sites, and D>d for the largest
two distances, the following are impossible at **any** hull size:

1. |A|=6 and no pair of B has length d;
2. |A|=5 and the d-pairs of B form a nonempty star, allowing
   isolated vertices and including a single edge.

This is a transfer of parts of the
[six-hull proof](../n19-h6-complete-1226/closure.md), not an
application of its conclusion to a set with the wrong hull size.
A site in B may be a strict hull vertex outside conv(A).

## Inputs and the seven-hull consequence

Write G for the union of the D- and d-graphs. The diameter is rare,
so each other distance occurs at least 20 times. By the
[cover theorem](../n19-nine-core14-unrestricted-1024/README.md)
every vertex cover of G has size at least six. Every member of A
is a strict vertex of the original hull. Any d-edge within B has
both ends strict too: each end is farthest from the other.

For seven strict vertices the
[inactive-hull bound](../n19-nine-inactive-hull-1020/theorem.md)
gives |A| at least five. Equivalently, any two inactive strict
vertices must be at distance d, since otherwise the other five
strict vertices cover G. And every inactive d-edge crosses every
diameter by the strict diagonal-sum inequality, so three inactive
strict vertices would give a triangle cut by a single line.
Consequently |A|=5 would give exactly one d-pair in B and
|A|=6 would give none. Parts 1 and 2 therefore imply the theorem.

## Contact systems on thirteen sites

We use disjoint sets C of c=5 or 6 strict hull vertices (the
centers) and W of thirteen inactive sites, with these properties:

* Every pair within W is shorter than d; every distance from W
  to C is at most d.
* Every center has a d-neighbor in W, and each site of W has
  at most two d-neighbors in C.

We do not require W to be inside conv(C). The
[cyclic contact proof](../n19-nine-h6-cyclic-spokes-1031/README.md)
works with c disks: the intersection of the closed radius-d disks
about C contains W, which is noncollinear since it has at most seven
distances. The intersection is a convex body. Each boundary circle
meets it in a nonempty arc shorter than a semicircle, possibly at
first a singleton. A singleton must be the required contact site
and must belong to at least two other circles: with only one other
tight constraint the two circles cross, giving a positive subarc,
since tangency is impossible for distinct equal disks with an
interior common point. Three contacts contradict the degree bound.
Thus there are c positive arcs. Their interiors are disjoint and
their cyclic order is the cyclic order of C: an outward normal on
the arc of U strictly minimizes its dot product over the centers
at U, by the other disk constraints. Hence double contacts are
junctions between consecutive centers and at most c are occupied.

Write t for the unsupported count in W and j for the occupied
junctions. A single is smooth if flanked on both sides by occupied
sites of its own closed arc. The number of contacts is 13-t+j.
Supported sites are strict vertices of W by the farthest-point
criterion. The number of smooth singles is at least
```
   13-t-j - 2(c-j) = (13-t+j) - 2c,
```
since each missing junction can cost only the adjacent end single
of each incident arc.

We record two consequences with the precise scope of the previous
proofs.

* **Five centers and at least 15 contacts are impossible.** At
  least ten sites of W are strict and at least five are smooth.
* **Six centers and at least 16 contacts are impossible if C has
  at least one internal d-pair.** Again at least ten sites of W are
  strict, and at least four are smooth.

Indeed in either case take four smooth singles S. No such site
meets the diameter R of W: on the radius-d circle of its center U,
the condition of distance at most R<d to any Z in W is a short
closed arc, strict between the flanking contacts. The
[four-smooth reduction](../n19-h6-four-hull-cycle-1216/theorem.md)
now applies from its section “Two finite lemmas” onward. To detail
the transfer, W replaces its thirteen-site I. Lemma A is intrinsic
to nine sites and their extensions. Lemma B requires thirteen sites
with at most seven distances and the global
[ten-circle cap](../n19-nine-circle10-1022/theorem.md), not any
placement relative to C. The application uses only at most three
nonstrict sites of W and four strict R-isolates S. Its independent
sets of sizes 5,4,3 for zero, one, or two to three nonvertices
therefore have exactly the same qualifications and circle
contradictions. It forces W strictly convex, with an R-cycle of
length nine on W minus S and no other R-pairs. This already rules
out a fifth smooth site, proving the first consequence.

For six centers the four sites S have one contact each. At most
two of the nine cycle sites can contact any center, by the same
short-arc strictness. Thus 16 contacts force exactly two such
contacts at each center. In particular equality is necessary.
The [projection argument](../n19-h6-four-hull-closed-1217/theorem.md)
then forbids any d-pair in C. Its rank dichotomy still holds:
if W had at most six distances, Altman's odd equality case would
make its thirteen strict vertices regular, violating the ten-circle
cap. Thus W uses all seven lower lengths and a distance from C to W
is d or at most R. The argument projects each center onto the
common R-neighbor of its two consecutive cycle contacts, using the
radius-d disk containing W, not conv(C) containing W. It thereby
excludes length d between any two centers. This proves the second
consequence.

## Fans and the local contact bound

Whenever each member of A has a d-contact in a common set of
inactive sites, the [fan proof](../n19-h6-diameter-fan-1198/theorem.md)
applies to A. At U in A the other active rays are distinct in an
open semicircle, since A consists of strict vertices. For the
d-contact P of a proposed middle vertex, all active vertices
including U are within d of P and P differs from U. Thus the
short-arc argument forbids a middle diameter entry between two
diameter entries or a middle d-entry between any D,d entries,
using radial shortening in the latter case. It follows that
the diameter degree is at most two, and at most two active
d-neighbors are possible at each active vertex. Disjoint diameters
cross, and the strict diagonal tests for D,d and d,d pairs still
apply on A alone.

We also use the [two-inactive-site lemma](../second-distance-local-degree2-1030/README.md):
every site of B has at most two d-neighbors in A. Here is a
slight strengthening needed for a star. For P in B, among **all** its
d-neighbors in the configuration, a middle neighbor cannot be
active. Indeed
another inactive site places the neighbors on a common open
semicircle about P. For three in order L,M,N the same proof
works: LM and MN are shorter than LN, hence at most d, giving
successive gaps at most 60 degrees. If M has a diameter partner
Q, then |Q-P| is positive and at most d. Unless Q forms a
diameter with a flank, the short-arc inequality with center Q
contradicts |Q-M|=D. If Q forms a diameter with L, its direction
from P must be opposite the short-arc midpoint of L,M (the positive
ray gives length below d). The angular offset of N from that
midpoint is at most 90 degrees, giving |Q-N|>d and hence |Q-N|=D.
Two distinct circles would share L,M,N. The other flank is
symmetric. This proof requires no activity of the flanks.

## Five active sites

Let the d-pairs of B form a star with center U and at least one
leaf. Put W=B minus U. Every active vertex has a d-contact in W,
since otherwise the other four active vertices together with U
cover G. Thus the active fan bounds hold.

Fix a leaf V. Every active D- or d-pair crosses UV: disjoint
noncrossing edges would have both diagonals at most d, as
each diagonal meets B. So the active union graph is bipartite
across the line UV. There are at least three diameter edges.
If there were at least three active d-edges, we would have
exactly the complete bipartite graph with sides two and three,
with three diameters. The two parts are consecutive blocks
in cyclic order. The middle of the three must have a diameter
to both vertices of the opposite block by the fan bound. One
remaining diameter cannot cover the other two vertices of the
three, impossible. Thus A has at most two internal d-pairs.

If V is the only leaf, choose C=A. At most two d-edges join U
to A and only one joins U to W. Therefore at least
20-2-2-1=15 contacts join C to W. This contradicts the
five-center consequence above.

If there are at least two leaves choose C=A union {U}. All six
centers are strict, each has a W-contact, and C has at most
2+2=4 internal d-pairs. For any P in W three contacts would have
to have U in the middle by the strengthened local lemma.
Take a different leaf V' from P. All three contacts lie within
d of V', and the short-arc inequality on the radius-d circle
about P gives |V'-U|<d, impossible. So every P has at most
two contacts. At least 16 contacts are necessary. There must be an
internal d-pair in C, since the contact upper bound 13+6=19
is below 20. This contradicts the six-center consequence. This finishes part 2.

## Six active sites

Suppose |A|=6 and B has no d-pair. Take C=A and W=B. The cover
bound forces each active center to have a W-contact, and the
local lemma bounds contacts per site by two. Write e for the
number of active d-pairs. The contact bound 13+6=19 and the
fan bound give 1<=e<=6. For e<=4 the six-center consequence
applies immediately. For e=5,6 we check the remaining dependencies
explicitly.

The diameter graph on A has degrees one or two. By the odd-cycle
and crossing proof in the fan theorem an odd cycle would use
all active sites, impossible on six, so the same path forests
apply. The same diagonal-sum tests and fan bounds therefore give
the original finite mask lists.

**Inward choice.** For any occupied junction J of consecutive
centers L,M, all six centers lie in the closed radius-d disk about
J. The two circles defining J intersect transversely since their
disks have a common interior point. If J were on the opposite
side of LM from the other centers, all six would lie in the short
closed circular cap cut off by LM in that disk. Its diameter is
|LM|, attained only by L,M: on the short arc this follows from
strict chord monotonicity, and taking its convex hull adds no
maximizing endpoints by strict convexity of squared distance.
Then D<=|LM|<=D and only L,M could be active. Hence every
occupied junction is the inward intersection, even if J itself
is a strict vertex of the original hull.

* **e=5.** At least 15 contacts require at least two junctions
  and three singles. The [three masks and heptagon exclusion](../n19-h6-five-hull-masks-1223/theorem.md)
  use the inward choice just proved. In the heptagon single-contact
  reflection case the candidate one unit from the supporting
  vertex away from the circumcenter is still impossible: for
  a vertex A and any other vertex Z on that circle, moving A
  outward by d gives squared distance to Z strictly greater than
  d², since the outward radius has positive dot product with
  A-Z. The remaining checks use only the active coordinates,
  the lower-rank budget, and contact inequalities. The
  [four-diameter](../n19-h6-five-hull-four-diameter-1225/theorem.md)
  and [three-diameter](../n19-h6-complete-1226/theorem.md)
  eliminations need the same inward choice, contacts at all
  centers, and the seven lower ranks. Their strict orientations
  concern only the active centers. No parameter or sign test
  requires W inside conv(A).
* **e=6.** At least 14 contacts require a junction and a single.
  The [equilateral-pair proof](../n19-h6-six-hull-contacts-1202/theorem.md)
  applies to the same active mask and inward junction. Indeed
  on each junction bisector the root on the far side of the
  chord is the outward choice just excluded. In its normalized
  coordinates the omitted single-contact parameter point
  (1,-1) has squared distance 9 to U1=(-1/2,1/2), exceeding
  d²=3. Thus this omission also does not require containment
  in the active circumdisk. The rest of the search counts
  only occupied junctions and singles using their radii to A,
  mutual distances below d and the seven-rank budget.

This excludes the last alternatives for part 1. No claim is made
here about the all-active seven-hull case.

Run `python3 verify.py` for the finite contact minima and
crossing-compatible active masks. For five active vertices the
cut into consecutive blocks is placed after a rotation. This
companion check does not replace the linked computer-assisted
lemmas.

