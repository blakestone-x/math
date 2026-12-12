# A marked trapezoid at a shortest hinge: the two-unsupported row

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices, eight centers and
fourteen spokes, exactly two unsupported sites are impossible.

This proof concerns only the two-unsupported row. Its last local
certificate is a two-variable interval check. No ten-site perimeter
estimate is applied to eight supported sites.

## Input

Normalize the second-largest distance to one. Let D be the diameter,
m the minimum and p=D²−1. Label the strict hull H cyclically 0 to 8.
C consists of the eight centers 0 through 7, each having at least
one spoke (a unit contact to a site outside H); T=8 has no spoke.
Unit hull pairs are marks. Assume there are two unsupported sites Z
outside H. As in
[1502](../n19-h9-eight-centers-fourteen-spokes-no-three-unsupported-1502/theorem.md),
all pairs outside H have lengths below one (low), there are seven
low lengths in [1/128,1), and every length below D occurs on at
least twenty pairs. Hence there are at least six marks, at most
ten by the radial rule in
[1497](../n19-h9-eight-centers-six-marks-high-spoke-tail-1497/theorem.md).
The eight supported sites Y have six occupied junctions and two
singles on the eight positive short arcs of the intersection K
of the closed unit disks centered at C. The arcs follow center
order; junctions have just their two neighboring supports. There
are two vacant junctions among the pairs of consecutive centers,
including 07 as a possible vacancy.

Use the local graph rules of 1497. The diameter graph G on H
has neighbor sets N, active vertices A (including C), pivots B
with two center partners, and X the pivots whose partner pair
(flank) is occupied. Disjoint diameters cross and the only
possible intermediate diameter neighbor in a radial fan is T.
Flanks are distinct consecutive center pairs of length below
one. The two partner disks of a pivot of flank length h have a
unique nearest point to it, at distance

    w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).

If that flank is occupied, its actual junction is this point.

## Weak gap

Suppose m≥w(1), so X is empty. Use the six-retained scan of
1497, with one deletion: remove the full perimeter test from
the witness function, including its added-T version. The script
weak.py reselects a witness for every resulting assignment. The
complete mark sets, two vacancies including all flanks, and
two disk tests are unchanged. For disjoint noncrossing high
edges a diameter and mark need both diagonals in G, two marks
at least one. A marked neighbor intermediate in the radial list
of diameters and marks can only be T. An inactive T with at
least two marks meets precisely the two ends of a vacancy. For
a center with sole diameter partner T, its mark neighbors if
nonempty must all lie in one vacant pair.

All 12,579 initial labels (6 through 10 marks) are rejected:
1,478 by the latter disk test, the rest by local words.
The single, side, arm, joint, wing and unrestricted flip tests
use exactly the supports and measured high pairs of 1497. The
added single test uses T at its real double contact, with no
other high distances to the centers and none to Y. The match
tests require the induced matching on C and inherit the 43/250
clip on p, with the extra angular restriction for match-gapQ.
Unprefixed opposed, gapP and gapQ use the checked diameter
degree list of a three-vertex path and three isolated edges,
giving p<1/6 by the weak gap as in 1497. None of these tests
requires a minimum bound derived from a larger supported layer.
This finishes the weak gap.

## Strict gap and minimum counts

Assume p>m²+sqrt(3)m, allowing X empty. The strict checker
verifies on all 214 graphs, even without pivots, either three
disjoint diameters inducing just these three or four disjoint
diameters inducing at most seven edges. As in 1502 this gives
D<1.155, m<w(1)<.176, D>1+.86m. No diameter is a hull or
center side; each open hull chain between its ends contains a
center. There are no diameter triangles or four-cycles.

Use the unsupported-degree and mixed-matching results of
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
and the saturated-pair argument in 1502. A site in Z has at
most three minimum neighbors in H union Y. The two sites cannot
both have three and be at distance m: the proof of 1502 uses
only those two sites and their selected neighbors, with the
bounds above, the mixed matching, a support for each neighboring
Y-site and a global exposing normal at an inactive T. It does
not use a third unsupported site or require two supports for
the angular cell comparison. Thus at most **six** minimum edges
touch Z, including any to inactive T.

Write M,L,R for minimum edges within A, from A to Y and within
Y respectively, and E for their union. Inactive T contributes
at most three other minima by its inward open semicircle.
Therefore

    |E| ≥ 14 for active T,       |E| ≥ 11 otherwise.

Use the local strict-cone, arc and path tests of
[1438](../n19-h9-five-second-pairs-eight-center-two-unsupported-excluded-1438/theorem.md)
and [1439](../n19-h9-five-second-pairs-eight-center-full-support-necessary-1439/theorem.md),
not their spoke counts. More explicitly:

* M uses only hinges, hull sides with identical singleton
  diameter neighborhoods. There are at most three, at most
  two when T is inactive since then each hinge requires an
  isolated three-vertex path. L is a matching, and every
  support at its Y endpoint must be a diameter partner of
  the active endpoint, by 1434 for leaves and the four-cycle
  obstruction otherwise. A pivot in X can use only its own
  junction. If any occupied flank belongs to M, then
  m≤w(m), so by strict increase of w every pivot in L has
  flank m and uses the actual junction.
* R uses only sides of Y by the normal argument in 1438.
  Thus the bounds on E require L nonempty in either case;
  D≤1+m by comparison with a diameter partner. The span
  estimates of 1438 apply with D<1.19656, D≤1+m and
  m<w(1). For inactive T, Y union {T} is also strictly
  convex with minima only on sides, by the same argument.
* For a center arc count as touching it the Y sides whose
  boundary portions use positive length on that arc. No
  portion passes both gaps because every center has a contact.
  Its constituent chords have length at most m for a side at
  m by the short-turn argument (D+m<sqrt(2)). An arc with
  q singles touches q+1 sides. Call a partner outside B loose.
  Require a missing R side touching an arc centered at i in
  either case:
  1. q=0 and either a loose partner, or i in X with a pivot
     partner used by L;
  2. q=1 and i in X with either two loose partners or a loose
     center partner and a center pivot partner used by L.
  These are precisely the two-gap charges in 1439: the span
  exceeds (q+1)·2 asin(m/2), using only the local q, geometric
  endpoints and pivot comparisons w≤m at a mixed pivot and
  w≥m in X. One lost side can pay both arcs at a gap. No
  charge is imposed at q=2.
* Apply also the end test of 1439: if i in X has exactly two
  diameter partners, is used by L and has flank in M, then
  the two partner arcs cannot both have their sides in R
  when both have no singles and all their endpoints are
  occupied. This uses just the three junctions there.
* Minimum paths require at least d edges between diameter
  partners and d−1 between spoke endpoints, for d=7 by
  D<1.155, m<w(1) and decrease of D/w(1). Use d=8 if
  some occupied flank belongs to M, since m≤w(m) then
  gives m<1.01(D−1) as in 1439.

For inactive T with |E|=11 we must realize three additional
minima from T to A union Y. One goes to an active vertex U
and two to the ends of a Y side missing from R. Indeed at
most two can go to Y by insertion of T into the exposed
polygon; at most one to A by the inward semicircle argument
of 1438. U is outside X and not used in L by uniqueness of
the nearest junction and the strict cone. In angular order
at T the middle neighbor is in Y and has every support in
N(U): the proof in 1438 requires just these three rays and
a support, not the number of singles. Try both choices of
middle site and all such missing sides and U, repeating the
path test with all three edges. No adjacency to T in the
strict hull is required.

## Local exclusions after the minimum tests

The strict checker chooses every complete 6–10 mark assignment
using the diagonal, fan and disk conditions above. It tries
the single, armP, armQ, wing and unrestricted four-junction flip
incidences of the seven-retained checker of 1497, **not** that
checker's seven-junction conclusion. These calls require only
the junctions used in each word, not a number of other
junctions or a perimeter estimate. The complete pattern on the
measured hull letters is tested. When inactive T has two marks,
we may use T as a real site at its own junction, checking
that T does not appear in the selected word. Its distances to
all other centers and to Y are low, as in 1502.

Two more tests are used only with inactive T:

* **Share.** Two junctions used by L and sharing a center
  cannot be joined in R by the shared-center lemma of
  [1462](../n19-h9-nine-centers-fourteen-spokes-no-two-unsupported-1462/theorem.md).
  Its five-vertex diameter path is on C with degrees at most
  two, no triangle or four-cycle, and no five-cycle (there
  would be an outside edge unable to cross it). Thus the
  required opposite hull distances are at most one. There is
  no condition on the middle flank.
* **Rank.** Take the marked five-vertex diameter path of 1502:
  each internal vertex uses its own double junction in L and
  at least one third-step chord is marked. Allow its extra
  minimum side to occur at **any** double junction used by L,
  sharing a support with the other end of that side. Indeed
  the three path flanks and this possibly different flank
  have the same length h since w(h)=m. The extra length a
  in the proof of 1502 uses only that flank, the pivot's
  m-edge to its junction and the minimum chord about one
  common support. It still satisfies
  m<a<1.62m<kh in that proof's notation, even if the
  neighbor is a single. All other entries of its eight-length
  chain come from the path itself.

It remains to justify the following independent local test.

## The hinge chart

The printed hull word is UVQFP, in counterclockwise order after
possible reflection. Among those letters the only diameters are
UQ, UF, VP, the only marks UP, VF. There is an occupied junction
X of Q and F with QF=UX=m (a hinge and its mixed edge), and
a junction Y₀ at UV. In particular all four supporting centers
belong to C. Put a=UV, b=FP and l(r)=sqrt(1−r²/4). The full
trapezoid has coordinates

    U=(0,0), V=(a,0), F=((a+b)/2,L₀), P=((a−b)/2,L₀),
    L₀=l(a−b),   p=ab,   Y₀=(a/2,l(a)).

Indeed F,P are on the same side of UV; subtracting their two
squared distances to U and V gives the two horizontal coordinates
(a±p/a)/2 and equal positive heights. The other UV intersection
would be farther than one from F.

The hinge gives m=w(m), equivalently p=m²+2m l(m). Hence

    m=p/sqrt(2+p+sqrt(4+4p−p²)),

by solving the quadratic in m² and rationalizing the smaller
root (the larger is above one). Let J denote counterclockwise
quarter-turn. For the unit vector u along UX, the QF midpoint
is at (l(m)+m)u. Since U,Q,F are counterclockwise, we have

    F=(l(m)+m)u+(m/2)Ju,       Q=F−m Ju,       X=m u,
    u=((l(m)+m)F−(m/2)JF)/(1+p).

Thus no reflection branch is missing. The ten low entries are

    m, a, b, VQ, PQ, VX, PX, XY₀, FY₀, QY₀.

All are actual distances. In particular Y₀ has precisely its two
stated supports and X is a different site with its own two.

In hinge.py the primary box is [1/64,1]² in a,b: both are
below one and p>2m≥1/64 since m+2l(m)>2. Allow p≤.335 from
D<1.155 and m≤.176. In the code A,B are the horizontal
coordinates of F,P, L is L₀, u,v are the two components of
the unit vector, X,Z those of the junction X, Q,R those of
the vertex Q, and H the height of Y₀. The ten entries are
enclosed as squares. An entry forced below the squared minimum
or at least one rejects. Eight pairwise disjoint closed intervals
reject by the seven-low-length budget: sort by upper endpoint,
selecting an interval only if its lower endpoint strictly exceeds
the previously selected upper endpoint. No overlap is used to
infer equality.

Endpoints are scaled by 2⁴⁰ with integer floor and ceiling,
four-corner products, square bounds including zero on a crossing,
and integer square roots with one extra upper unit. Divisions
use nonnegative numerators and positive denominators. Unresolved
boxes split the longer axis into closed halves. The depth guard
is an assertion, never a rejection. There are **10,635 leaves**:
500 bounds and 10,135 rank exclusions.

## Exact replay

Run Python 3.10+ with assertions enabled:

    (python3 -B weak.py && python3 -B hinge.py && python3 -B strict.py) | diff -u receipt.txt -

The strict enumeration adapts 1439. Generate the diameter graphs
of 1497, take all vacancy pairs, and place the two singles by
multiset of supporting centers, labeling the eight sites 9 to 16
in boundary order (singles precede the outgoing junction). Require
every center used. Enumerate hinge subsets, mixed matchings and
side subsets large enough to meet the minimum bound. The arc,
end and path filters give:

| T | Graphs | Graph-gap | Through M | Through R | Span | End | Paths | After T test |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| active | 149 | 4172 | 277536 | 237058 | 3582 | 1222 | 52 | 52 |
| inactive | 65 | 1820 | 93296 | 6452164 | 37272 | 27130 | 10286 | 1164 |

The last column is before enumerating marks. A minimum assignment
can have no eligible mark set or several. The final tests cover
all combinations, including 224 hinge, 27,254 share and 564 rank
calls. No previous interval certificate is rerun.

Both incidence scripts accept --ledger. Weak uses 1497's format.
Strict prints T status, diameter list, gaps, single centers, marks,
M, L, R, d and witness. Read the hull-edge words in pairs of
digits. A share witness gives the two Y-labels; rank gives the
five path labels, then the mixed pivot and the neighboring Y-site.
The mixed pivot need not lie on the printed path.
