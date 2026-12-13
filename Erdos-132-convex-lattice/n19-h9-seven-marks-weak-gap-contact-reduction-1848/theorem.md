# Seven hull marks and the weak gap force exactly three nonvertex doubles

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances and nine strict hull vertices,
normalize the second-largest length to one. Suppose exactly
seven hull pairs have length one. With diameter D and minimum m,
if
```
                    p=D²−1 ≤ m²+√3 m,
```
then all ten nonvertices have unit contacts, and **exactly
three** have two such contacts. Unless the entire diameter
graph consists of four disjoint edges, the three pairs of
supports are pairwise disjoint, also disjoint from the
support pair of any doubly marked inactive hull vertex.
There are at most 56 projected words, 15 in the four-edge
case and 41 otherwise.

These are necessary conditions only. We do not assume
the center count equals six or seven. Neither the strict
gap nor a different number of marks is covered.

## Selecting three actual junctions

Use the notation and geometric prerequisites of
[1845](../n19-h9-five-centers-excluded-1845/theorem.md).
Let H be the nine strict hull vertices in cyclic order and I
the remaining ten sites. Write A for the diameter endpoints,
G the diameter edges, M the seven unit hull pairs (marks),
and C for the centers, the hull vertices with a unit contact
to I. By 1845 we have |C|≥6. The earlier setup in
[1766](../n19-h9-five-centers-full-occupation-excluded-1766/theorem.md)
gives |A|≥8, C⊆A, distances within I low (below one), every
I-to-H distance at most one and at most two contacts per
member of I. The seven low lengths in order through one
have successive ratios at most two by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md);
in particular m≥1/128. These statements do not need an
upper bound on |C|. Writing t for the number in I without
unit contacts and j for those with two, count unit pairs:
```
                  20 ≤ 7+10−t+j,     j≥3+t .
```

Take **any three** of the j actual doubles; their support
pairs form J₀. We retain the same tests as the occupation
census of 1845, with the following exact rules:

* Generate G with crossing disjoint diameters, |A|≥8,
  taking the least list under dihedral symmetry. Do not
  skip four-edge graphs. Generate M off G up to the
  stabilizer of G, requiring for disjoint noncrossing
  edges both diagonals in G for a diameter and a mark,
  at least one in G for two marks.
* Delete intermediate diameter partners in each fan from
  A to give L. The deleted disks strictly contain the
  intersection of the surviving unit disks; C⊆L, so
  |L|≥6. The disk proof used in 1845 needs only |L|≥5:
  D≤√2, D(D−1)<1 and the reduced disks have positive
  short arcs in cyclic order, meeting two at a time.
  Remove from the **eligibility list only** all marked
  neighbors intermediate among the diameter and mark
  rays of an active vertex. This leaves a superset of C
  by the radial projection argument of 1766. Require
  at least six eligible vertices and try every three
  transitions of L with eligible ends for J₀. Do not
  prescribe C, remove additional disks or impose the
  five-center edge-cover test.
* The possible inactive vertex in H−A has at most two
  mark neighbors, all in L. If two, their pair is a
  transition of L outside J₀: adjoin it to J₀ to get V.
  Otherwise V=J₀. Reject a pair of V between the two
  reduced partners of a reduced pivot if unmarked.
  As in 1845 it is not a diameter (the census confirms
  no diameter triangle or four-cycle), so its nearer
  unit intersection would be strictly closer than m
  to the pivot by the weak gap, and its farther one
  over one away.

This gives **6,519** labels. All of V represents actual
distinct sites, each unit to just its two supports among A
and low to the others. For any chosen subword of A we have
ten mutually low further sites within one of each letter
including all the junctions being measured: take I or,
if needed, replace an unmeasured member of I by the inactive
hull vertex. This vertex is low to every member of I by
strict convexity of squared distance. In particular no test
requires support at a letter inferred merely to be eligible.

## Transferring the local tests

Apply the tests in this order. Read each word cyclically,
allowing either direction. The interval exclusions are
used as local lemmas, **not** the old whole-case conclusions.

1. **2,148** labels: eight active letters induce four
   disjoint diameters and six or seven marks, with at least
   three pairs of V internal. Use
   [1794](../matched-octagon-three-junction-mark-cap-1794/theorem.md).
2. **1,024**: if |G|=4 after step 1, the eight endpoints
   have exactly five marks (the ninth vertex carries at
   most two). Thus V includes that vertex and has four
   pairs. Apply the 15 joint possibilities for V and the
   internal marks of
   [1803](../n19-h9-five-centers-pure-matching-excluded-1803/theorem.md),
   listed in its replay and reproduced in masks.py. The
   ten-site and weak-gap hypotheses hold. This uses only
   its local theorem, not its five-center application.
3. **2,150 + 18**: on BPKFQR require BF,PQ,KR diameters,
   BP,PK,FQ low pairs in V, and BQ or PF marked. If the
   diameters on those six are exactly the three, use
   [1832](../three-diameter-three-junction-mark-obstruction-1832/theorem.md).
   Otherwise use [1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md):
   the checker confirms three disjoint diameters with
   at least two edge pairs inducing no extra diameter
   on their four ends, hence D<6/5 by the angle test
   of 1845. The three measurements leave seven further
   sites with all required distances.
4. **507**: apply the BPKFQR table of 1845, testing the
   induced diameters and marks **exactly**, BP and PK
   low pairs in V, and QR low and in V for mode 8.
   The counts for modes 0 through 8 are respectively
   ```
                  240 42 30 86 4 60 18 7 20 .
   ```
   Each candidate used has either four pure matching
   edges (p≤3−2√2) or two interchangeable induced
   triples as in 1845, so p<8/25. Mode 8 additionally
   requires four disjoint diameters on eight endpoints
   and at most one extra diameter, giving p<.21 as
   required by its [1841](../n19-h9-six-centers-six-marks-excluded-1841/theorem.md)
   mode-0 transfer. The prescribed junctions are the
   clockwise right intersections; BP,PK are consecutive
   transitions at P, with their order unaffected by any
   singles on the arc. The measured pair of junctions
   leaves eight unmeasured sites, or seven with QR as
   well. No role in these charts uses |C|=5.
5. **272 + 96**: look for BPFQ with BF,PQ diameters,
   BQ,PF marks and low BP,FQ in V. Whenever present the
   checker finds a reading BPEFQ where EP,EF,EQ are low,
   BE is respectively a diameter or a mark, and EX is in
   V for some X outside the five. Use **modes 0,1 only**
   of the third-stage chart in
   [1512](../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/theorem.md).
   Its additional site U is the actual junction at EX,
   not the letter X. Thus U supplies the sole support E
   within the five, is low to the BP,FQ sites, and
   seven further mutually low sites remain low to all
   three measured sites and at most one from all five
   letters. The chart uses only this contact, the given
   endpoint order and lengths, the weak minimum bound
   and palette, and p≤.335; in particular no unmeasured
   center incidence is used.

   For the last clip the script checks an induced triple
   of disjoint diameters (p≤1/3), or four disjoint ones
   inducing at most seven diameters. In the latter case
   the four projective gaps each have lower bound
   2 acos((1+1/D)/2) and at least one has lower bound
   2 acos(1/D). Indeed add the two vectors at their
   smaller angle: the sum is bounded by two opposite
   cross lengths, at most one a diameter. Each extra
   diameter can affect only one pair of the four lines.
   If p≥.335 the two bounds exceed .73 and 1.04
   respectively, impossible since 3·.73+1.04>π. For
   example compare cos(.365) and cos(.52) using their
   alternating series through degree six, with 1/D
   bounded above by .866.

## From triples to the full occupation

There remain **304** labels. In every nonpure label the
checker verifies that the pairs of V have disjoint ends.
Fix G,M in the same labeling throughout. Form the union
of the surviving triples J₀ and try every four-subset of
that union. In **1,445** such tests, no four-subset has
all four triples surviving. If j≥4, four actual nonvertex
transitions would force all four triples to survive, since
the tests never used absence of further doubles. This
works even for eight or nine centers. Thus j=3 and t=0.

Project a surviving label to its cyclically ordered active
vertices only. Record V,G and the restriction of M to A,
up to rotations and reversal of that order. These are
56 necessary words, not a classification of realizations:
```
   |G|    |A|    |V|    labels
     4      8      4       61
     5      8      3      213
     5      8      4       12
     5      9      3       10
     6      9      3        8
```
In particular these words may forget which of the sites
is the inactive hull vertex. In each word the stated V
sites are actual, the high lengths on A are exactly those
recorded, and the same ten-site condition holds.

Run `python3 -B masks.py | diff -u replay.txt -` with assertions.
The first four lines include the histogram keyed by
(|G|,|A|,|V|,number of ends of V); each later line is
|G|, |A|, the three projected lists V,G,M in digit pairs,
then its multiplicity. With `--ledger` the script first
prints G, M, eligible list, J₀, V, test and reading on
the original nine labels. The reading is the octagon for
1794 or 1803, BPEFQX for 1512, and BPKFQR otherwise.
No earlier interval search is rerun by this script.
