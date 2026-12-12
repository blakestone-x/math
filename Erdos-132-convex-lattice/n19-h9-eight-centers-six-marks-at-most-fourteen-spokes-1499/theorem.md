# Eight centers and at least six marks force at most fourteen spokes

**Theorem.** In the exactly-nine-distance nineteen-point counterexample
setting of Erdős–Pach #132, suppose there are nine strict hull
vertices, exactly eight centers and at least six marks. There are
at most fourteen spokes. The cases with fewer spokes are not
excluded here.

## Starting row

Suppose there are at least fifteen spokes. Normalize the second
length to one and denote the diameter by D, the minimum by m and
D²−1 by p. Use
[1497](../n19-h9-eight-centers-six-marks-high-spoke-tail-1497/theorem.md).
On cyclic hull labels 0 through 8, T=8 has no spoke, while
C={0,...,7} are the centers, each having a unit contact (spoke)
to a nonvertex. Marks are the unit hull pairs. There are at most
ten marks: at most two per center among center pairs, and at most
two at T, by the radial rule. All ten nonvertices are supported
on the short arcs of the intersection of the eight unit disks at C.
Exactly five occupy junctions of successive center arcs; five are
singles on open arcs. All mutual distances among the ten and all
their distances to T are low (below one). The seven low lengths
lie in [1/128,1) by the rich factor-two bound as in
[1444](../n19-h9-five-second-pairs-eight-center-208-labels-1444/theorem.md).
Every pair of center partners of a pivot in the diameter graph
G is a vacancy, and m≥sqrt(D²−1/4)−sqrt(3)/2.

## First scan

Reapply the graph, vacancy and local incidence tests of 1444,
with the same five junctions, weak gap and full support, but
now with **every** complete mark set of sizes 6 through 10.
In particular we do not extend a certificate on a five-mark
subset to a pattern with additional high distances.

As in 1444 generate all G in increasing edge order. All centers
are active, disjoint diameters cross, at most two center partners
are possible at each vertex and only T can be an intermediate
diameter neighbor in radial order. Fill out the forced vacancies
to three among the eight consecutive center pairs including 07.
Choose marks among nondiameter pairs; disjoint noncrossing
diameter and mark need two diameter diagonals, two such marks
at least one. An intermediate marked neighbor in the radial
list of high pairs must be T. If T has no diameter, two or more
marks meeting T must be exactly two at a vacancy. The separate
vacancy test removes lists where a center with sole diameter
partner T has mark neighbors not contained in one vacant pair,
as in 1444. Reflections are retained.

There are 106 graphs and 761 graph-vacancy choices admitting
initial mark lists. The respective initial counts at 6,7,8,9,10
marks are 22,906; 8,424; 1,989; 286; 21. Of **33,626** total,
3,955 fail the separate vacancy test, 29,658 are excluded by
the local charts and **13** remain, all with six marks.

For the local tests compare masks.py to 1444 through the end
of choose. The only substantive change in this part is the
mark-size loop. Each test checks the measured high pairs on
the selected hull word and the required supports; a continuation
at a measured letter has its other support outside the word.
The numerical restrictions are unchanged:

* Single, full, side, joint, armP, armQ and wing use the same
  contacts and outside letters. When inactive T itself supplies
  a junction at its two marks, the checker verifies T does not
  also occur in the chosen word and no separate flank rejection
  is needed. The full perimeter test then has eleven exposed
  sites instead of ten, all mutual distances still low.
* Flip without a prefix is the four-junction unrestricted
  chart. Opposed uses an induced matching of four diameters,
  giving p<43/250. For reg-gapP, reg-gapQ, autoQ and match-autoQ,
  use the degree-list clip p<1/6 on a three-vertex path plus
  three isolated edges, or, for the matching options at Q,
  the induced matching on C with p<43/250 and the additional
  angular constraint above 1/6 from 1444. The corner diameters
  in the matching calls are in C. Auto contacts at F and Q
  are available because each is a center and any occupied
  junction there has its other support outside the measured
  word. No auxiliary intersection is entered as a site.
* The end- tests use the path clip, or for the three-junction
  front and flip calls the sparse clip p<.21 from four disjoint
  diameters inducing at most five diameter edges. Wide-mirror
  uses the unrestricted mirror chart of 1444. In particular
  there is no requirement of a spoke at T.

## The thirteen remaining words

Use reflection to read the cyclic orders in either direction.
In all tests below B,P,F,Q are cyclic hull vertices with
BF=PQ=D and BQ=PF=1, with the BP junction occupied. All high
pairs on each measured word are specified. For the first
two tests use [1447](../n19-h9-five-second-pairs-eight-center-74-labels-1447/theorem.md),
not its five-mark census:

* Three opposite-flank words BPFQER have center order B,P,E,F,Q,R
  with EF and QR occupied. The only optional extra marks are
  BE and PR; ER is low. The checker requires four disjoint
  diameters inducing at most five edges, hence p<.21. As in
  1447, E is active with no diameter in the word, so the outside
  diameter extension is available without a preselected location
  or mark status for the additional vertex.
* Six short-lift words BPFQAL have consecutive centers A,B,P,
  consecutive centers F,Q and occupied AB and FQ. BL=D and
  AP is D or one. The broad bound p<3341/10000 applies by the
  checked three induced disjoint diameters or four disjoint
  diameters inducing at most seven edges.

All four final lines have G=05 16 27 38 48, vacancies 01 34 67
and marks 04,28,37,58 plus one of 06,15 and one of 17,26.
The degree list is eight ones and a two. Thus the weak gap gives
p<1/6 by the three-vertex path plus three edges bound used in
1447. In the **leg** chart of
[1450](../n19-h9-five-second-pairs-eight-center-excluded-1450/theorem.md)
take BPFQAE = **237810**. In this word the only diameters are
27,38 and the only marks are 28,37 and optionally AF=17.
The used junctions AB=12, BP=23, FE=70 are occupied. Crucially
the center following F=7 is E=0, although the next **hull**
vertex is Q=T=8. Thus the recovery of E about the FE site uses
the following-center sign (−1 in the clockwise convention of
1450). Q has no required spoke; its distances to these three
sites are all low. This proves the last four exclusions.

## Reproduction

With assertions enabled under Python 3.10+:

    python3 -B masks.py | diff -u receipt.txt -
    python3 -B masks.py --ledger > ledger.txt

The optional ledger gives profile (as in 1444), G, vacancies,
marks, test and any witness letters; read edge strings in pairs
of digits. The ordinary receipt prints the thirteen second-stage
words before the counts. The open column in the profile summaries
refers only to the first scan. The second-stage pick function
adapts 1447, followed by explicit checks of the four leg words.
Only the incidence replay is new; the cited interval certificates
are reused.
