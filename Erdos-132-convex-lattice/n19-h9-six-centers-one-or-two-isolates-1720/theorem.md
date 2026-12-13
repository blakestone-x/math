# Six centers force one or two isolates in their diameter graph

**Corollary.** Consider a nineteen-point counterexample to
Erdős–Pach #132 with exactly nine distinct distances and nine
strict hull vertices. Suppose exactly six hull vertices, the
*centers*, realize the second-largest distance with nonvertices.
The diameter graph induced on the centers has exactly one or two
isolates. In particular the **full** diameter graph has eight
or nine endpoints.

Number the centers cyclically modulo six. Up to rotations and
reversal, the following nine edge lists suffice as a necessary
list. These are not assertions of realizability, or a resolution
of the six-center case.

```
 One isolate              Two isolates
 02 03 14                 02 13
 02 03 15                 02 14
 02 03 13 14              03 14
                          01 02 15
                          02 03 13
                          02 03 25
```

## Proof

Write A for the number of distinct diameter endpoints. Each
is a strict hull vertex. Every center is such an endpoint:
otherwise its closed disk of radius the second length contains
the entire hull, putting every nonvertex strictly inside by
strict convexity. Thus 6≤A≤9.

By [the six-center census](../n19-h9-six-centers-diameter-graph-census-1532/theorem.md),
if the induced graph has no isolate, its exact edge list is
03,14,25. Suppose so.

* At A=6 these are **all** the diameter pairs, contrary to
  [1706](../n19-h9-three-disjoint-diameters-excluded-1706/theorem.md).
  We do not apply that result with extra diameter pairs.
* A=7 is excluded by
  [1687](../n19-h9-seven-diameter-endpoints-excluded-1687/theorem.md).
* At A=8 or 9 count only the pairs of **centers** at the
  second length, called center marks. Every such pair has
  cyclic step two. Indeed a consecutive pair, say 01, would
  be disjoint and noncrossing with diameter 25. Strict
  diagonal sum in the quadrilateral 0125 would require
  both 02 and 15 to be diameters, impossible. The step-three
  pairs already have diameter length.

  Write k for the number of center marks. There are six
  possible step-two pairs. The cases k=6 and k=5 are excluded
  by [1599](../n19-h9-matching-six-center-marks-excluded-1599/theorem.md)
  and [1600](../n19-h9-matching-five-center-marks-excluded-1600/theorem.md).
  At k=4 the two missing pairs, indexed by i for {i,i+2},
  have opposite or nonopposite indices; these alternatives
  are excluded by
  [1605](../n19-h9-matching-four-opposite-missing-excluded-1605/theorem.md)
  and [1609](../n19-h9-matching-four-nonopposite-missing-excluded-1609/theorem.md).
  The hypothesis A≥8 now permits
  [1718](../n19-h9-matching-three-center-marks-excluded-1718/theorem.md)
  for k=3. The remaining k=2,1,0 are excluded respectively by
  [1697](../n19-h9-matching-two-center-marks-excluded-1697/theorem.md),
  [1654](../n19-h9-matching-one-center-mark-excluded-1654/theorem.md)
  and [1628](../n19-h9-matching-zero-marks-excluded-1628/theorem.md).

So there is an isolate, requiring a diameter partner outside
the centers. Thus A≥7 and again 1687 gives A≥8.

Six and four isolates are excluded by
[1533](../n19-h9-six-centers-all-isolated-excluded-1533/theorem.md)
and [1557](../n19-h9-four-isolates-excluded-1557/theorem.md).
Five isolates are impossible in a simple graph on six vertices.
With three isolates, the other vertices form a triangle or a
three-vertex path. The triangle has zero extensions in the
[1532 table](../n19-h9-six-centers-diameter-graph-census-1532/replay.txt)
after requiring every center active and none intermediate in a
diameter fan. The path is excluded by
[1586](../n19-h9-three-isolates-p3-excluded-1586/theorem.md).

This leaves the one- and two-isolate rows with positive
fan-extension counts in that same table, transcribed above.
No further enumeration is needed.
