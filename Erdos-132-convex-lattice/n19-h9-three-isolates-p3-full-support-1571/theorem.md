# Three isolates and a P₃ force full support and exactly twenty second pairs

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose there are nine
strict hull vertices and six second-length spoke centers, and that
the induced diameter graph on those centers consists of a path
on three vertices and three isolates. All ten nonvertices have
a spoke and the second distance occurs on exactly twenty pairs.
Normalize that length to one. For diameter D and minimum m,
```
                    D²−1 ≤ m²+sqrt(3)m.
```
Of the 369 labels in
[1568](../n19-h9-three-isolates-p3-no-occupied-low-flank-1568/theorem.md),
105 remain: 26,61,18 with respectively six, seven, eight
unit hull pairs. This does not establish realizability or exclude
the induced graph.

## Hypotheses for transferring the charts

Use [1559](../n19-h9-three-isolates-p3-cycle-obstruction-1559/theorem.md).
An occupied junction is a nonvertex at distance one from its
indicated successive centers, with all other distances to hull
vertices and to the other junctions low (below one). If e is
the number of marks (unit hull pairs), j the number of occupied
junctions and t the number of unsupported nonvertices, then
there are 10−t+j spokes (unit pairs between hull vertices
and nonvertices). All nonvertex pairs are low. We have
0≤t≤b=e+j−10. Also D²≤4/3 and 1/128≤m≤1/2, by the seven
low lengths with successive ratios at most two through one
and the packing of ten nonvertices in a unit square by a
three-by-three subdivision.

Apply only the **local interval exclusions** from the
earlier four-isolate analysis, not its global incidence
conclusions. The common hypotheses are strict convex order,
the distance and rank bounds just stated, exact diameter
and mark lists on the measured hull vertices (every other
measured hull pair low), and the indicated original junctions.
Try rotations and reversal on the nine hull vertices and, for
each single omission, rotations and reversal on the selected
eight. Reflect if necessary so the new order is counterclockwise.
No new contact is inferred by omitting a site. If a junction
is on a side of a selection, that side's direction follows
center order: at least five centers are retained, so all the
other retained centers are on the complementary chain.

The checker first tries [1539](../n19-h9-four-isolates-no-step-two-diameter-1539/theorem.md)
and then the octagon tests below, counting only a first hit
per label. The 1539 and 1543 charts do **not** need a weak
gap. For 1550, 1552 and 1554 every hit is explicitly checked
to have b=0; hence t=0. By 1559 this precludes the strict
gap, giving the additional bound needed in those charts:
```
      p=D²−1,     m≥p/(sqrt(D²−1/4)+sqrt(3)/2).
```
Where a chart uses sqrt(p)≥1/128, this also follows there
from a complete crossed link: opposite low bases have product
p as in 1539. The charts use the selected coordinates and
their pair ranks, not the number of isolated centers among
the six or the position of an omitted ninth site.

## Full-hull tests of 1539

For modes 0–4 require diameters 04,05,16,27,38 and marks
03,06,15,17,26,28,37,48 less just the indicated omission.
The number required is a lower bound on occupied pairs from
the displayed list.
```
 mode  omission  junction list        required   hits
  0      06      12 23 34 67 78           2       18
  1      48      12 23 56 67 78           2       18
  2      none    12 23 56 67 78           1       30
  3      37      01 12 34 56 67 08        1       24
  4      28      01 12 34 56 67 08        1       24

 mode  diameters          marks                       junction   hits
  5    03 04 15 16 27 38  05 14 17 26 28 37 48         none        5
  6    04 05 15 16 27 38  03 06 14 17 26 28 37 48      67 or 78   10
```

## Selected octagons

The first two tests are the modes of
[1543](../n19-h9-four-isolates-consecutive-centers-1543/theorem.md).
```
 mode  diameters        marks               junctions             hits
  0    03 04 15 26 27   02 05 14 16 25 37   none required          53
  1    03 04 15 16 27   02 05 14 17 26 37   any two of 23 45 67    34
```
The other six tests all require diameters 04,15,26,37.
Use [1550](../n19-h9-four-isolates-exactly-six-marks-1550/theorem.md)
mode 0, [1552](../n19-h9-four-isolates-two-forced-marks-1552/theorem.md)
modes 1–4 and [1554](../n19-h9-four-isolates-twelve-labels-1554/theorem.md)
mode 0. Select three junctions on sides of the octagon. For
a listed mask, bit i requires side i to i+1 modulo eight;
one listed mask must be contained in the available sides.
```
 chart   mode  marks                 permitted masks                  hits
 1550     0    03 05 14 16 25 27 36  any triple                         18
 1552     1    03 05 14 16 25 27     11 56 97 161 176                    3
 1552     2    03 05 14 16 25 36     11 22 131 161                       4
 1552     3    05 14 16 25 27 36     7 67                                3
 1552     4    03 05 14 16 27 36     13 28 52 133 208                    4
 1554     0    03 05 14 16 25        11 22 26 52 56 112 131 161 176     16
```

## Replay and consequence

Repeat the 1559 incidence enumeration, retaining just the
labels without an occupied low flank by 1568. No new interval
search is required. With assertions enabled:
```sh
python3 -B verify.py | diff -u replay.txt -
```
The transfers remove 129+87+18+14+16=264 labels. All 105
remaining labels have b=0. Thus t=0 and the number of unit
pairs is e+10+j=20. The same 1559 implication as above
proves the weak gap.
