# An alternating convex heptagram cannot be the nineteen-point diameter graph

**Theorem.** Consider nineteen distinct planar points with exactly fourteen strict convex-hull vertices, labeled cyclically from 0 to 13. Suppose their entire diameter graph consists of the seven pairs joining the even labels differing by six modulo fourteen. Then at most **seventeen** pairs attain their second-largest distance. The diameter occurs seven times, so these two distances alone witness the Erdős–Pach bound of nineteen. The proof below does not assume that exactly nine distinct lengths occur.

Combined with the separate 317-type reduction, any nineteen-point counterexample with fourteen strict hull vertices and seven diameter pairs must have a **forest with at least eight active vertices and maximum degree four**. This does not settle the seven-diameter forest branch or the full nineteen-point question.

## A short odd-cycle chord

Write D>d for the diameter and the second-largest length. Scale D to one until stated otherwise. Traverse the seven active vertices in diameter-edge order, namely 0,6,12,4,10,2,8 (indices in this order are cyclic). For a pivot B let its two neighbors on this walk be A,C and let θ be the angle ABC. Strict convexity gives θ>0. The pair AC is not a diameter and AC=2sin(θ/2), so θ<π/3. Let β be the minimum of these seven angles.

Choose a pivot B attaining β. The hull labels A and C have precisely one intervening odd label O on their short boundary chain, opposite B in the cyclic numbering. The strict convex quadrilateral places O and B on opposite open sides of AC. Since AB=BC=1, the distance from B to that line is cos(β/2). The segment BO crosses the line, whence
```
                     d ≥ BO > cos(β/2).
```
Here the first inequality holds because O is diameter-inactive. **The spoke or second-distance status of BO is not assumed.**

For any four successive walk vertices A,B,C,F let b=∠ABC and c=∠BCF. Disjoint diameters AB and CF cross in the strict hull quadrilateral. In particular A and F lie on the same open side of the line BC: otherwise the segments AB and CF lie on opposite sides. Take B=(0,0), C=(1,0) and, reflecting if necessary, A=(cos b,sin b), F=(1−cos c,sin c). Thus
```
 AF² = 3−2cos b−2cos c+2cos(b+c).
```
This is strictly decreasing in either angle on 0<b,c<π/3. For example its b-derivative is 2sin b−2sin(b+c)=−4sin(c/2)cos(b+c/2)<0. This four-step calculation is the three-edge chord monotonicity used in the nine-hull unsupported-pivot proof; the new comparison here is with the outward, intervening inactive hull site. Since both angles are at least β,
```
  AF ≤ 2cos β−1 < cos(β/2) < d.
```
The nonnegative square root at b=c=β is 2cos β−1 because β<π/3. This rules out **all seven** three-edge chords of the diameter walk as possible second-distance pairs, also when several or all pivot angles are equal. Restore the common factor D if the diameter is not normalized.

## The remaining pairs

For a candidate hull pair e at d and any disjoint diameter f, the two segments must cross or both diagonals of the four-set must be diameters. Indeed if e and f are opposite sides of this strict quadrilateral, the diagonal sum exceeds D+d, so both diagonals must exceed d. This simple necessary test on fourteen cyclic vertices leaves fourteen candidate pairs, explicitly the seven three-edge chords and the seven opposite even–odd pairs. The small independent script attempts all 84 nondiameter hull pairs, and compares the set surviving against those two explicit disjoint seven-sets. By the preceding inequality only the seven even–odd pairs remain.

Every pair at d involving one of the five other sites has its other end among the active hull sites. Otherwise that non-strict site would maximize distance from a diameter-inactive endpoint, contrary to strict convexity of squared distance. Each of these five sites has at most two such neighbors by the [local second-distance degree bound](../second-distance-local-degree2-1030/README.md); its two-inactive-site hypothesis is satisfied here. Thus there are at most 7+2·5=17 pairs at d. This finishes the proof without checking any terminal rank assignments.

**Replay.** Run `python3 -B verify.py` with assertions enabled and compare against `receipt.txt`. The script also reports 1,471 as the number of subsets of the fourteen candidates having at least ten elements: the geometric cut meets all such subsets, not just those left over by a solver budget. No verified conclusion here depends on the separate exploratory rank computation.
