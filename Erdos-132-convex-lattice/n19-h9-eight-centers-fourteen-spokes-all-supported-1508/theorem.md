# One unsupported site at fourteen spokes: a chord rhombus and a turn test

**Theorem.** In a hypothetical exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 with nine strict hull vertices,
eight centers and fourteen spokes, all ten sites outside the strict
hull are supported. They occupy four junctions and six single
positions. This is a necessary reduction, **not** an exclusion of
the fully supported row.

Use [1504](../n19-h9-eight-centers-fourteen-spokes-no-two-unsupported-1504/theorem.md),
which with 1502 leaves at most one unsupported site. Assume there
is one, Z. Normalize the second-largest length to one; D is the
diameter, p=D²−1 and m the minimum. H=0,…,8 are the strict hull
vertices in cyclic order. C=0,…,7 are the centers; T=8 has no
spoke (unit pair to a site outside H). There are 6 to 10 marks
(unit pairs in H), and seven low lengths in [1/128,1). Every
length other than D occurs on at least twenty pairs. All pairs
outside H are low.

There are nine supported sites Y, five of them at junctions of
successive center arcs and four singles on open arcs, since
each has one or two supports and there are fourteen spokes.
As in 1504 the intersection K of the eight closed unit disks at
C has eight positive short arcs in center order. Three junctions
are vacant, allowing 07 as usual. The diameter graph G has
neighborhoods N, active vertices A including C, pivots B having
two center partners, and X the pivots whose flank (center partner
pair) is occupied by a Y-site. A pivot of flank length h<1 has
distance at least

    w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4)

from K. In the two partner disks equality occurs only at the
near junction, the actual site when the flank is occupied.
All 214 graphs from the diameter scan of 1504 satisfy D<1.155.

## Weak gap: retaining two long sides

If m≥w(1) then X is empty. Repeat
[1499](../n19-h9-eight-centers-six-marks-at-most-fourteen-spokes-1499/theorem.md)
on its **same** graphs, marks and three vacancies, suppressing
the full-pair perimeter test in the first scan. No other test
needs ten supported sites. In particular:

* Use crossing disjoint diameters, the diameter fan, the two
  diagonal rules, the radial mark rule, and the disk tests at
  inactive T and at a center with sole partner T. A double-marked
  inactive T can supply its actual junction only with T absent
  from the word and all distances to Y low.
* All ordinary words (including automatic contacts only at
  actual centers), packing and angular restrictions are unchanged.
  The required numerical conditions concern G and the weak gap,
  not the number of singles. The opposite, short and leg tests
  of the second stage have precisely the same 3,6,4 calls as in
  1499, including the following-center sign in the leg test.
  The remaining 28 calls are explicitly checked below.

Each of the 28 has inactive T with one mark, so T belongs to K.
The ten points Y union {T} are strictly convex: support disks
expose each Y point, and T is globally extreme. All mutual
distances are low. At most five centers meet the three vacancies
on these calls, so at least three center arcs have both ends
occupied.

Suppose m>.285. As in
[1439](../n19-h9-five-second-pairs-eight-center-full-support-necessary-1439/theorem.md),
for each such arc at i take a diameter partner V. Its only
center partner is i, since otherwise i is incident to a vacant
flank. The point Q one unit along iV lies on the open arc:
every other center is at squared distance at most
(D−1)²+1/D<1 from Q. For any supported site W on this arc,

    D·QW²=VW²−(D−1)² ≥ m²−(D−1)² > 1.155·.222².

Thus the side between the Y-sites bracketing Q on the arc has
length greater than 2·.222 sqrt(1−.222²/4)>.44, by adding
angular separations on the short arc. The three distinct arcs
supply three distinct sides of Y. Inserting T interrupts at
most one. The ten-site perimeter thus exceeds
2·.44+8·.285>π, impossible by the width formula. Therefore
m≤.285. This is enough for all 28 full-pair tests: the 1367
perimeter step enters only by appending an enclosure of m² with
that upper length bound on certain boxes, as detailed in 1439.
The code checks the full incidences from 1499 for every call.

## Strict gap: minimum assignments

Now m<w(1), equivalently p>m²+sqrt(3)m. Write M,L,R for
minimum pairs inside A, from A to Y, and inside Y respectively;
E is their union. By part 3 of
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
there are at most three minimum edges from Z, even counting
inactive T. All graph and metric hypotheses hold exactly as
in 1504: no triangle or four-cycle, a center on each open hull
chain between diameter ends, D<1.155 and m<.176. Inactive T
has at most three other minima by the open inward semicircle.
Thus

    |E| ≥ 17 if T is active,   |E| ≥ 14 if inactive.

Transfer the following **local** rules from the strict scan
of 1504. They do not presume an occupied flank.

1. M consists of hinge sides of the hull with identical
   singleton neighborhoods (at most three, at most two for
   inactive T). L is a matching; every support of its target
   is a diameter partner of its source. In X only the true
   junction can be used. If any occupied flank is in M, then
   m≤w(m), so strict increase of w forces each pivot used in L
   to have flank m and use its occupied junction.
2. R uses sides only; the same is true for minimum edges
   within Y union {T} for inactive T by 1438 as used in 1504.
   L is nonempty by the above count, hence D≤1+m.
3. Use precisely the arc and end losses of 1504. No portion
   of the K boundary between successive Y-sites crosses two
   vacant junctions even with **three** such junctions: the
   intervening arcs have occupied junctions or a single since
   every center has a contact. On a minimum side the shorter
   normal turn is below 90° by D+m<sqrt(2), so every partial
   chord is at most m. An arc with q singles thus touches
   q+1 sides. An arc i with q=0 must touch a missing side if
   it has a loose partner (outside B), or if i is in X and
   has a pivot partner used in L. For q=1 impose this loss
   at i in X with two loose partners or with a loose center
   partner and a center pivot partner used in L. These span
   tests concern only the local endpoints, q and comparisons
   of w at occupied and mixed pivots. No loss is imposed for
   q≥2. The end loss at a mixed pivot in X with exactly two
   partners and flank in M uses only the three junctions on
   the two partner arcs when both have no singles and all
   ends occupied: both sides cannot belong to R.
4. Path lengths in minimum edges are at least d for diameter
   partners and d−1 for unit contacts, d=7 always, d=8 with
   an occupied flank in M (then m≤w(m)<1.01(D−1)); these
   are the triangle bounds of 1504. First use just diameters
   and spokes. For inactive T and |E|=14, T needs one active
   minimum neighbor outside X and unused in L and two minimum
   neighbors in Y, the ends of a side missing from R. Check
   the middle-neighbor and path tests from 1504: some such
   Y-neighbor has all supports among that active vertex's
   diameter partners, and adding the three edges must still
   respect the path bounds. This uses only those three rays.

For each surviving assignment use all mark sets of sizes 6–10
under the same diagonal, radial and disk restrictions as in
1504. Its single, armP, armQ, flip and wing charts, including
the real extra contact at double-marked inactive T absent
from a word, use only their listed incidences. Also reuse
1504's share and rank tests when T is inactive and its hinge
test with precisely the stated marks and diameters. Below
are the remaining tests.

## Insertion of inactive T

After marks are known, apply the path test to marks as well as
spokes and diameters. For inactive T having at least one mark,
write H₀ for its nonempty set of mark partners. T now lies
**on** the boundary of K; it is an actual site on an open
arc or at a vacant junction. Insert it between consecutive
Y-sites a,b. The side ab must be missing from R, and the
union of their supports contains H₀. Indeed the boundary
portion uses one arc or crosses just one vacant junction;
each used arc has one endpoint of the portion on it. If T
has two marks, a,b cannot share a support since the portion
then crosses the vacant junction.

Try every subset of {a,b} as Y minimum neighbors of T and
optionally one active vertex U outside X and unused by L.
As in 1504 there is at most one such U and it must meet
these restrictions by unique nearest junctions and the
strict cone. We require H₀ contained in N(U) when U is used.
To verify the support rule at T rather than an off-hull
site, take any R₀ in H₀ that is not a partner of U. For
every partner P of U the disk-margin calculation of 1434
gives PR₀=D: it uses only UR₀≤1, UT=m, PT≤1 and TR₀=1.
Two partners therefore give a forbidden four-cycle. For a
leaf U, project along PU to the open P arc as in part 2 of
1434, now using K defined by C. Its projection lies within
m/2 of T. The shorter turn to the R₀ normal at T is below
120° since the normal difference is at most D+m/2. Between
P and R₀ on this turn is a center since PR₀=D. The first
such center cannot support T by the same margin test (it
is consecutive to P), and its supported site W cannot be
the projection. W subtends the projection and T at more
than 60° by the short turn, impossible since WT≥m and
their separation is below m/2. This proves the rule.
Keep only choices raising the count to at least 17, again
checking path lengths with every added edge.

## Two concentric chords

Suppose a hinge ij in M has mixed minima iW,jV to two sites
in Y, allowing also one to be inactive marked T as above,
and WV=m. The unique partner O of both i,j supports both W,V
by the support rule. Thus ij and WV are chords of length m
at radii D and one about O. Moreover i,j,V,W have all four
side lengths m and are distinct, hence form a rhombus:
j,W are the two intersections of the radius-m circles at
i,V. Its opposite chords are parallel, so their midpoints
lie on a common normal through O. Their separation is m by
translation. The sum of their distances to O exceeds m, so
the difference is m:

    w(m)=sqrt(D²−m²/4)−sqrt(1−m²/4)=m.

Consequently every pivot used in L has flank length m,
since its distance to K is at least w(h). The checker
rejects the rhombus whenever some such flank is outside M.
Both this test and the next use only inactive T.

## Adjacent turns

For a mixed pivot i with two partners write βᵢ for the angle
they subtend there. Its flank has length 2D sin(βᵢ/2)<1,
so βᵢ<π/3. When its target has two supports, w(hᵢ)=m;
at any mixed pivot w(hᵢ)≤m.

Consider the diameter path a,i,j,b with adjacent mixed
pivots i,j. All four vertices are distinct and ab≤1 by
the triangle and four-cycle exclusions. Suppose first that
both mixed targets have two supports and ab=1. The angles
βᵢ,βⱼ then coincide at β. The path takes two signed turns
of magnitude π−β with the same sign; opposite signs would
make the disjoint outer diameters parallel. Thus its
third-step chord is D(2 cos β−1), giving 2D cos β=D+1.
Every mixed pivot now has angle at most β.

For *any* such path with adjacent mixed pivots the vectors
a−i and j−b each make angles at most β with j−i. Their
sum therefore has norm at least 2D cos β=D+1, but is also
(a−b)+(j−i), of norm at most 1+D. Hence ab=1 and both
pivots have angle β. Their nearest points in the partner
disks are attained at m and must be the double junctions.
The turn test rejects any failure of these implications.

## Opposite hinge contact

Use the UVQFP chart of 1504 with only UQ,UF,VP diameters
and UP,VF marks among the five letters, QF=UX=m at the
occupied QF junction X. In place of its UV junction take
an occupied FP junction Y₀. With a=UV, b=FP,
l(r)=sqrt(1−r²/4), L₀=l(a−b), the same coordinates give

    U=(0,0), V=(a,0), F=((a+b)/2,L₀), P=((a−b)/2,L₀),
    Y₀=(a/2,L₀−l(b)).

The other intersection is farther than one from U. The ten
actual low lengths from the hinge test now replace FY₀
by UY₀; the rest are unchanged:

    m, a, b, VQ, PQ, VX, PX, XY₀, UY₀, QY₀.

All support letters in these two junctions are centers.
The checker opposite.py changes only the stated height and
length in the 1504 certificate. It retains the outward
dyadic arithmetic with denominator 2⁴⁰, initial box
[1/64,1]², p=ab in [1/64,.335] and m≤.176. Boxes violating
length bounds or giving eight disjoint low squared-length
intervals are rejected. The depth assertion is never used
to reject. There are 1,275 bounds and 9,646 rank leaves.

## Replay

Run Python 3.10+ with assertions enabled:

    (python3 -B weak.py && python3 -B opposite.py && python3 -B strict.py) | diff -u receipt.txt -

The weak census has 33,626 initial assignments and 41 remaining
after suppressing the full test and running the other first-stage
tests. The second stage prints their profiles, G, gaps, marks
and witnesses as in 1499 (full prints BPFQ followed by the
chosen outside center).

For strict.py use the graph generator of 1504. Take all three-gap
choices and each multiset of four single centers; label Y from
9 to 17 in boundary order with singles on each arc before its
outgoing junction. Require every center used. Generate all
hinge subsets M, admissible matchings L and side subsets R
large enough for the count, then apply the strict filters.
Counts through the first T test, before choosing marks:

| T | Graphs | Graph-gap | Through M | Through R | Span | End | Paths | After T |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| active | 149 | 8344 | 3330432 | 502899 | 35996 | 28160 | 216 | 216 |
| inactive | 65 | 3640 | 1119552 | 23390444 | 740978 | 643356 | 84834 | 8402 |

A minimum assignment may take no or multiple mark sets. All
217,124 resulting assignments are rejected. For the T insertion
stage the output classifies by the furthest check reached over
all insertion choices: position, too-few, path-T or rhombus-T.
The earlier rhombus tag does not require an edge at T.

Both incidence programs accept --ledger. The strict ledger
prints T status, G, gaps, single centers, marks, M, L, R, d,
then test with any selected letters. Read edge strings in
pairs of digits; a dash denotes the empty set. Turn prints
the two ordered diameter paths, first the reference one.
Only the opposite hinge interval search is new; prior chart
certificates are not rerun.
