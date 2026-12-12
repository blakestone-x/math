# Two hull marks at eight active vertices: matching occupancy restrictions

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with eight strict hull vertices H,
all diameter-active. Normalize the second-largest length to 1.
Suppose exactly two hull pairs have length 1 (the *marks*).
Write I for the eleven other sites. A *spoke* is a unit pair
from H to I, and C is the set of hull vertices incident with spokes.

There must be eighteen spokes. If every site of I has a spoke,
the diameter graph is a matching, and the only remaining necessary
labels are in the table below. If some site of I has no spoke,
there is exactly one such site, all eight centers and all eight
junctions are used, and the diameter graph **cannot** be a matching.
We do not exclude this unsupported nonmatching case or claim that
any listed label is realizable.

In the matching case label H cyclically 0 through 7, so the
diameters are 04,15,26,37. In the eight-center row normalize
the unique missing junction to 07. In the seven-center row put
the vertex without spokes at 7. A single is an I-site with
exactly one spoke.

| Centers | Possible two-mark words | Additional restriction |
|---|---|---|
| 8 | 03 14; 05 14 | no single at 0 |
| 8 | 27 36; 36 47 | no single at 7 |
| 8 | 03 47 | |
| 7 | 03 27; 03 47; 05 16; 27 36; 27 47; 36 47 | |

These are labeled lists before reflection.

## Incidences

The [eight-active bound](../n19-h8-eight-active-nineteen-spokes-excluded-1357/theorem.md)
gives at most eighteen spokes. The diameter D>1 is rare, so every
other distance occurs at least twenty times. The
[contact facts](../n19-h8-eight-active-nineteen-spoke-matching-1355/theorem.md)
give no unit pairs within I and at most two spokes per I-site.
Thus eighteen spokes are necessary. If t sites of I have no spoke,
there are 7+t double contacts, occupying that many distinct
junctions between successive centers of C. Indeed at least three
centers are needed by circle intersections; their unit disk
intersection K contains the noncollinear I, and each center supplies
a positive arc shorter than a semicircle in cyclic center order.
The local bound of two rules out singleton arcs, just as in 1355.
A single belongs to an open arc. Hence 7+t≤|C|≤8.
For t=0 use the [fully supported reduction](../n19-h8-eighteen-spoke-supported-matching-1362/theorem.md)
to obtain a matching. We henceforth test a matching for both t.

Disjoint diameters cross, so each matching edge separates three
points on either side and the labeled matching is as asserted.
Test all nondiameter two-mark subsets. Noncrossing disjoint
diameter and mark require both diagonals to be diameters; two
noncrossing disjoint marks require at least one diameter diagonal,
by strict diagonal sum. This leaves the 28 choices of two cyclic
step-three chords. Rotation handles the three incidence conventions
below. The local tests use only the seven lengths below one
(called low), the same factor-two ratio bound as in
[1318](../n19-h7-four-pair-final-full-flanks-1318/theorem.md)
since every nondiameter length occurs at least twenty times,
and the indicated cyclic positions and contact data. No bound
on how often a particular low length occurs inside the witness
is required.

## Two local tests

**Wing.** Use the [one-mark certificate](../n19-h9-two-second-pair-complete-1358/theorem.md)
with A,B,P,T consecutive among centers in either sense, F,Q
consecutive in that sense, the six distinct with A,B,P,F,Q
in order. On the five-letter set the exact diameters are BF,PQ
and the only mark is BQ. Require occupied AB,BP,FQ,PT with sites
W,X,Y,Z respectively. This gives precisely the nine sites of the
test: all nonlisted distances among them are low because each
junction already has two contacts, inner pairs are low, and T
is not used among the five. Choosing the orientation of the
plane as there fixes the normal turns and signs. Intervening
single sites do not affect these turns.

In the additional single restriction only, if PT is missing
we may take Z to be a single of P. In fact it is on the same
open P arc after X and before the missing junction in the
chosen direction, so the rotation formula for Z using s=XZ
has the same sign with turn less than π. The seven tested
lengths ZB,ZW,ZF,ZX,ZY,ZQ,ZA are still low. There is no
test using TZ or any distance from T.

**Joint.** Use the joint certificate of
[1360](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md)
with the [base calculation](../n19-h9-two-second-pair-full-marks-excluded-1347/theorem.md).
Take B,P,F,Q cyclic, BP and FQ occupied consecutive-center
junctions X,Y. Within these corners require exactly the diameters
BF,PQ and the marks BQ,PF. Write S before B, C' after P,
E before F, T after Q. All four must be outside the corners.
Use four distinct flanking junctions SB,PC',EF,QT.
Select either C',E or S,T as two **distinct** added centers,
low to all four corners; neither selected center may occur
on a flank other than its own.

Here are the precise relaxations from the eight-distinct-center
form of 1360. The unselected two centers may coincide with
one another. Also, in testing the additional single restriction,
an unselected missing flank can be replaced by a single of its
corner. The first 31 low lengths use exactly the four corners
and six distinct I-sites, not the extra centers. The four flanks
are points on their respective corner arcs: before X on B,
after X on P, before Y on F, after Y on Q. A substitute single
turns in the same sense through less than π, so all four rotation
formulas apply. All low lengths remain low since each flank
contacts only its indicated corner among the four. The final
center formulas are applied only to the **chosen** pair,
whose actual double contacts give the required exterior normal
turns. Each chosen center has nine low distances to the ten
sites, namely its four corner distances and the five distances
to I-sites other than its own junction. The two selected centers
are separated by at least 1/128. The two possible choices are
both tested in 1360 after sorting widths and reflecting.
No distance to an unselected center is used. Thus the exact
negative interval tests cited above apply with no new numerical
search.

**Extra corner test.** When 7 has no spoke, 3 is at most
one from every center since its only diameter partner is 7.
If both marks touch 3, they are 03,36. Then 3 lies in K on
the circles of 0 and 6. It must be their common junction:
each circle contributes a single positive arc, and these
two arcs have a unique shared endpoint in the seven-arc
cycle. But that junction is occupied by a different site
of I. This is impossible.

## Replay

The script prints the five-letter wing word and PT, or the
four-letter joint word and selected pair. Rejections are charged
to the first successful test. An entry “no-single” records
the further test that would apply if a single at that center
existed, not an unconditional rejection.

| t | Centers | Missing | Wing | Joint | Corner | Residual |
|---:|---:|---|---:|---:|---:|---:|
| 1 | 8 | none | 24 | 4 | 0 | 0 |
| 0 | 8 | 07 | 22 | 1 | 0 | 5 |
| 0 | 7 | none | 19 | 2 | 1 | 6 |

Run Python 3 with assertions enabled:

```sh
python3 verify.py | diff -u receipt.txt -
```

The script verifies incidences only; for the two negative
interval certificates use the linked replays of 1358 and 1360.

