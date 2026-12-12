# At six or more marks, nine centers admit at most fourteen spokes

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices.
If every hull vertex has a second-length contact to a nonvertex
and at least six hull pairs have that length, at most **fourteen**
such hull-to-nonvertex contacts are possible.

At **exactly six** second-length hull pairs, fourteen contacts
are therefore necessary. This does not exclude fourteen contacts,
nor does it give the same bound for fewer than nine centers.

## Which parts of the earlier argument apply

Normalize the second-largest distance to one and write D for
the diameter, p=D²−1, m for the minimum. A mark is a unit hull
pair; a spoke is a unit pair between a strict hull vertex and
one of the other ten sites. Let e and s count marks and spokes.
Only seven distances are low (below one); all distances but D
occur on at least twenty pairs. The nine-center geometry in
[1417](../n19-h9-four-second-pairs-six-centers-necessary-1417/theorem.md)
applies before prescribing a mark count. All pairs among the
ten other sites are low, so e+s≥20. Write t for the number
of those sites without spokes. The supported sites lie on the
intersection of the nine closed unit disks, on nine short
positive arcs in center order. A single lies on one open arc,
and a double site occupies the junction of two successive
arcs. If j junctions are occupied then
```
              s=10−t+j,       j≤min(9,10−t).
```

Suppose **s≥15**. Thus t≤2, j≥5+t. Label the hull cyclically
0 through 8. In its diameter graph every degree is one or two;
disjoint diameters cross. A degree-two vertex (pivot) has a
flank consisting of its two consecutive diameter partners,
at distance h<1. Different pivots have different flanks.
Let X be the pivots whose flank junctions are occupied. Such a
junction is at distance
```
           w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4)
```
from the pivot. Hence X nonempty implies m<w(1), the strict
gap. These are local facts, independent of e.

Use only the following parts of
[1426](../n19-h9-five-second-pairs-nine-center-fifteen-spokes-1426/theorem.md),
**not** its five-mark conclusion:

1. At t=0 there are at most five singles. The strict-gap
   contradiction in its section “All ten supported” uses
   only this upper bound, the nine-center geometry, and at
   least twenty minimum pairs. Thus m≥w(1), so X is empty.
2. At t>0 with X nonempty and s≥16 the unsupported minimum
   ledger in 1417 excludes all four possible occupancies
   (t,j)=(1,7),(1,8),(1,9),(2,8). Its tests use diameter
   edges, hinges, single positions, junctions and minimum
   paths, not marks.
3. At t>0 with X nonempty and s=15 the **pre-mark** ledger
   in 1426 covers (t,j)=(1,6),(2,7). In particular its path,
   product and end-loss tests require no mark assignment.
   Nothing remains at t=1. At t=2 it leaves 18 trials, two
   per graph-gap row in its receipt. We use those nine rows
   and replace the final mark scan completely.

It remains to check: X empty and j=5 (necessarily t=0);
X empty and j≥6; and the nine rows of item 3. In the middle
case retain any six occupied junctions and ignore any others.
Then every flank is among the omitted pairs. Omission alone
will not be treated as absence.

## Exact incidence replay

Generate all graphs in increasing edge order with degrees one
or two and the crossing rule, retaining the least labeling
under cyclic shifts and reversal. In mode 5 or 6 choose all
sets of respectively four or three omitted pairs including
the flanks. In mode last use the diameter graph and the two
actual vacancies in each of the nine input rows. No further
symmetry reduction is used.

As in [1386](../n19-h9-four-second-pair-nine-center-reduction-1386/theorem.md),
a mark and a diameter that are disjoint and noncrossing
require two diameter diagonals; two such marks require at
least one. In the radial list of diameter and mark neighbors
a mark cannot be intermediate. Thus at most two marks meet
each vertex, so e≤9. The script takes **all** subsets of
size at least six of the candidate marks and checks these
rules; it does not discard excess marks to apply a smaller
pattern. The printed counts are necessary labels, not
geometric realizations.

| Mode | e=6 | e=7 | e=8 | e=9 | Total |
|---|---:|---:|---:|---:|---:|
| 5 retained | 1,832 | 508 | 62 | 0 | 2,402 |
| 6 retained | 828 | 234 | 29 | 0 | 1,091 |
| Last nine rows | 9 | 0 | 0 | 0 | 9 |

Every assignment has a local exclusion. Here are all the
reused certificates, with the same letter conventions and
formulas as in
[1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md).
Either orientation is permitted. B,P,F,Q are cyclic with
BF=PQ=D, BQ=1. A full pair has PF=1. All high pairs in each
measured word are specified; unlisted lengths there are low.
A continuation has its other center outside the word and its
junction is retained. A and U immediately precede B and
follow P respectively when used in these words.

* **armP, armQ:** full BPFQX' with X' between P and F and
  BX'=D, BP and FQ occupied and a continuation from P or Q.
  This alone discharges mode last (three armP, six armQ).
* **wing:** full BPFQX'R with X' as above, R following Q,
  RP optionally marked, FQ,QR and the continuation from R.
* **joint:** full BPFQAU with at most one further mark AF or
  UQ. Use AB,BP,PU and the continuation before A or after U.
* **front, flip:** PF low; use ABPFQ with optional AF and
  AB,BP,FQ, or BPUFQ with optional UQ and BP,PU,FQ. These
  are the three-junction searches, not four-junction tests.
* **leg:** full ABPFQE with AE=D, AF optionally marked,
  AB,BP and EF, E preceding F. FQ is not retained. The
  circle intersection at FQ is auxiliary: the test uses
  the low distance from the EF site to Q and does not
  require that FQ be truly vacant. Even if that geometric
  intersection is occupied, no distance to it is counted.
* **opposed:** full ABPFQ with optional AF, AB,BP,FQ and a
  continuation before A, beyond P, before F or beyond Q.
* **short:** full ABPFQ with optional AF and AB,BP,FQ only.

For front, flip and leg the script requires four disjoint
diameters inducing at most five diameter edges. Thus p<.21
by the sparse direction estimate in 1431. For opposed it
requires four disjoint diameters inducing only those edges,
so p≤3−2 sqrt(2)<43/250; this is match-opposed of 1399
as used in 1431. No further angular test is required.

The 44 short calls are **only in mode 5**, only for the
graph 04 05 16 27 38. This is one three-vertex path and
three isolated edges. Here we have m≥w(1) by item 1, hence
p<1/6 by the five-direction calculation of 1431. This smaller
clip is not assumed for mode 6 or mode last. No arm, wing or
joint call needs any of these packing clips. All tests use
only their displayed incidences, the seven low lengths and
the rich factor-two bound, not exactly five marks.

Thus all 3,502 labels are excluded, proving the theorem.

## Reproduction

Use Python 3.10+ with assertions enabled:
```sh
python3 masks.py ../n19-h9-five-second-pairs-nine-center-fifteen-spokes-1426/receipt.txt > actual.txt
diff -u receipt.txt actual.txt
python3 masks.py ../n19-h9-five-second-pairs-nine-center-fifteen-spokes-1426/receipt.txt --ledger > ledger.txt
```
The optional ledger prints mode, diameter edges, omitted pairs,
all marks, chart, word and any continuation. Read edge fields
two digits at a time. For a dependency audit regenerate the
nine input rows per 1426 and check the mark-free minimum
stages of 1417 and 1426 and the cited local searches. This
new replay replaces the mark enumeration only; no inherited
interval leaves are counted as new.
