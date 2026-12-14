# Endpoint displacements exclude the four-wall marked tree 0123 (3015)

In \((0,W)\times(0,1)\) prescribe four positive label areas summing to \(W\); let \(m\) be their minimum. Internal interfaces are counted once; walls are free.

**Theorem.** Assume
\[
                W+1+2(\sqrt2-1)\sqrt{\pi m}>3\sqrt2.                \tag{1}
\]
No global BV minimizer with exactly two interior triples has a single tree consisting of a connector \(UV\) and four arms, one to each wall, in the marked order **0123**: bottom \(U\), right \(U\), top \(V\), left \(V\) counterclockwise, or a reflection of this arrangement. Label fragmentation and auxiliary components are allowed. A sufficient condition for (1) is that each area is at least \(13/24\). In particular this applies to four equal areas at \(W_0=6-2\pi/3-\sqrt3\).

The word specifies a positive-length connector between distinct triples and an adjacent-wall pair at each vertex. It does not mean a four-valent crossing, separate components supplying four wall contacts, a prescribed pattern of label equalities, or another marked tree.

## 1. Two bounds for the tree alone

Write \(T\) for tree length and \(e\) for connector length. Discard other components temporarily. Put \(d_x=|x_U-x_V|\) and \(d_y=|y_U-y_V|\). The bottom and top arms have combined length at least \(y_U+1-y_V\ge1-d_y\), and the right and left arms at least \(W-x_U+x_V\ge W-d_x\). The connector's chord is no longer than \(e\). Consequently
\[
               T\ge W+1+e-d_x-d_y\ge W+1-(\sqrt2-1)e.              \tag{2}
\]
These bounds require no monotone graph, pressure ordering or assumption about the coordinate order of the two junctions.

Let \(C\) be the lower right cap between the two arms at \(U\), \(D\) the upper left cap between those at \(V\), and \(c,d\) their filled areas. There are two further filled faces, one at each remaining corner. Indeed the crosscut from the bottom tip through \(U,V\) to the top tip separates the two remaining tips, and their incident arms are crosscuts on the respective sides. Each cap touches only its two adjacent walls and has just its own arm pair as its relative boundary. Reflect each cap across those walls. The planar reflected domain has four times the area and four times the relative perimeter, with wall segments glued away. Planar isoperimetry gives
\[
                            T-e\ge\sqrt\pi\,(\sqrt c+\sqrt d).       \tag{3}
\]
Inequalities (2) and (3) concern only the embedded marked tree, before using minimality or label areas.

## 2. Auxiliary components and labels

Three vertical cuts at the cumulative prescribed areas give a competitor of length three. In a hypothetical minimizer take the finite regular representative of [2673]. Since both triples are used, every other component is unbranched. Each must meet distinct sides by [2693]. A straight one would be a full perpendicular span. A vertical span would separate the tree's left tip from its right tip, and a horizontal span would separate its bottom tip from its top tip. Neither is possible for a connected tree disjoint from the span. A circular component has its center on both supporting wall lines, hence is a quarter-circle at a rectangle corner. The tips are on open sides, so the radius is less than one.

As in [2997] §1, disks at a common corner nest, and maximal disks at distinct corners have disjoint interiors. Their wall routes cannot be nested or cover the whole boundary, and partial overlap would alternate endpoints of disjoint proper crosscuts. No disk contains the tree, which reaches all walls, or any part of it, since partial entry would cross the arc. Each maximal disk therefore cuts off a corner of one filled face by a proper crosscut, leaving the remainder connected. Outside the disks there are four main geometric chambers, one per filled face. Each carries one label; distinctness is not assumed.

Let \(Q\) be the union area of maximal disks and \(P\) the total quarter-arc length including all nested arcs. The maximal arcs alone give \(P\ge\sqrt{\pi Q}\) by summing the individual square-root costs. Outside \(C\) and the disks there are at most three main chambers; a label absent there must fit inside \(C\) and the disks. The same argument applies to \(D\), so
\[
                  c,d\ \ge\ (m-Q)_+,\qquad L=T+P,                  \tag{4}
\]
where \(x_+=\max(x,0)\). This uses no connectivity of the original labels and does not add the two area deficits as if they came from disjoint disks.

## 3. Elimination

Add \(\sqrt2-1\) times (3) to (2) and cancel the connector. Using (4) yields
\[
 \sqrt2 L\ \ge\ W+1+2(\sqrt2-1)\sqrt{\pi(m-Q)_+}+\sqrt{2\pi Q}.
\]
For \(0\le Q\le m\) the last two terms form a concave function whose minimum is the value at zero, since \(\sqrt2>2(\sqrt2-1)\). For \(Q\ge m\) the last term alone exceeds that same value. Hence \(\sqrt2 L\ge W+1+2(\sqrt2-1)\sqrt{\pi m}>3\sqrt2\), contrary to \(L\le3\).

If \(m\ge13/24\), then \(W\ge13/6\) and \(\sqrt{\pi m}>1.304\), so
\[
 W+1+2(\sqrt2-1)\sqrt{\pi m}>
       13/6+1+2(.4142)(1.304)>3(1.4143)>3\sqrt2.
\]
The argument does not assert necessity of (1), classification outside that condition, or optimality of any competing incidence.

## Replay

Run **python3 -IB verify.py** and compare [replay.txt](replay.txt) for the strict rational comparisons. The geometric proof is analytic. [2997] gives the surrounding equal-area two-triple problem and the corner-disk argument, not the unequal-area statement here. See [sources.tsv](sources.tsv) for the public source pins.

[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2693]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[2997]: https://github.com/blakestone-x/math/blob/42e33be43d52490e02663c878acc71ba22ba9fc5/Square-Partitions/four-label-W0-two-junction-spanning-tree-2997/theorem.md
