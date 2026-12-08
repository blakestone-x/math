# Seven frequent roots force the deeper diameter graph to be a matching

**Reduction.** In the split dyadic real-quartic setting for a hypothetical 17-point Erdős–Pach #132 counterexample, suppose all seven frequent colors occur at the root and the only deeper color is the diameter. The diameter graph is then a matching. This note does not exclude that matching case or the case with a root diameter.

By the [diameter rook structure and trace-one theorem](rare-distance-f16-seven-frequent-trace-face-17.md), there are four to ten diameter pairs, a row or column holds at most three points, a doubled site is isolated in both axes, and the diameter graph is either a union of paths or a single triangle with between one and three leaves plus isolated points. The same note excludes normalized palettes on a trace-one hyperplane. By the [proper-span reduction](rare-distance-f16-seven-frequent-proper-span-17.md), the active root norm palette spans the four-dimensional binary residue field and has size \(h=5,6,7\).

If there is a triangle, its diameter graph has maximum degree three, so a minimum-root-degree pivot has \(t=16-3=13\) root neighbors. If the diameter graph is a set of paths, with a component on at least three vertices, it has maximum degree two and a minimum-root-degree pivot has \(t=14\). If neither occurs then the diameter graph is a matching, the remaining case.

## 1. Triangle case, \(t=13\)

Choose a diameter triangle vertex with a leaf as pivot. All points are singleton sites: a doubled site would be an isolated edge disjoint from the triangle. The triangle must share one original split axis (any three pairwise rook-adjacent distinct sites are in one row or column). Its leaf shares the other axis with the pivot. Swap coordinates and translate and independently scale them to represent the four sites as
\[
            (0,0),\quad (0,1),\quad (0,a),\quad (1,0).
\]
Here \(a\ne0,1\), and the normalized root norm palette \(\mathcal R\) contains 1 and \(a\), detected by the root pairs from the leaf to the other two triangle vertices.

The 13 outsiders must have coordinates \(x\ne0,1\), \(y\ne0\). Sharing either digit with the pivot would be another neighbor of its fully specified degree-three diameter; sharing the digit 1 in its first coordinate would form a diameter with the leaf disjoint from the triangle. Every pair of outsiders is root under the same prohibition of a diameter disjoint from the triangle, so the outside support is an anti-rook clique. A candidate site must have every nonzero split product with each of the four fixed sites in \(\mathcal R\); zero products with the other two triangle vertices are allowed.

The [standalone checker](verify_f16_seven_frequent_nonmatching_17.js) enumerates all palettes of size \(h=5,6,7\) containing 1, modulo residue Frobenius. This is a symmetry of the necessary tests, not a claimed geometric symmetry of actual configurations. It keeps only full-span palettes without a trace-one hyperplane, and requires every two selected outside sites to have nonzero product in the palette. The simple clique recursion tries every possible compatible next site, in digit order, pruning only when remaining candidate capacity cannot improve the current maximum. It obtains:

| Active residues | Palettes | Choices of \(a\) across palettes | Largest candidate pool | Largest compatible outside clique |
|---:|---:|---:|---:|---:|
| 5 | 158 | 632 | 8 | 4 |
| 6 | 454 | 2,270 | 12 | 7 |
| 7 | 744 | 4,464 | 18 | 10 |

In all cases the required outside population 13 is impossible.

## 2. Path case, \(t=14\)

No axis can contain three points, since that would make a diameter triangle. Each axis has capacity two. The pivot, a degree-two diameter vertex, is a singleton and has two distinct singleton diameter neighbors: a doubled site is isolated in both axes. These two neighbors cannot share the same axis with the pivot, and normalize together to
\[
             (0,0),\quad (0,1),\quad (1,0).
\]
Again 1 is in the normalized norm palette by the root pair between the two neighbors. The 14 outside points all have both digits nonzero. Enumerate the same palette representatives as above. Enumerate each compatible subset of outside sites, weighted one or two, so each axis holds at most two, weighted outside population equals 14, and the total number \(D\) of shared-axis diameter pairs (including within-site pairs) is in \([4,10]\). A product zero between outside sites is allowed only subject to the weights and capacities. Every nonzero product with an existing site must lie in the palette. The initial three sites contribute two diameter pairs and one root pair.

The recursion updates the root residue edge counts and the deeper count with each assigned population. A new site of weight \(w\) contributes \(w\) times the total existing population on its two axes plus \(\binom w2\) to \(D\), because the new site itself is unoccupied before the step and the two axes do not otherwise intersect. Partial branches can be pruned if \(D>10\) or if the maximal remaining row or column capacity is too small: the code sums over either axis the minimum of its available capacity and an upper bound from all remaining candidates on that axis, taking into account any already occupied opposing axis. This overestimates capacity, so cannot remove a completion.

At each complete weighted assignment try all allocations of \(f_r\ge1\) actual frequent colors per active residue \(r\), with \(\sum_r f_r=7\). Their necessary edge-count window is
\[
      18 f_r\le E_r\le18 f_r+10-D,
\]
since the actual total root count is \(136-D\) and all other frequent colors contribute at least 18 edges. No planarity, bipartite geometry or real-coordinate constraints are applied to the complete boards, whose counts are not realization counts.

| Active residues | Palettes | Largest candidate pool | Weighted recursion nodes | Completed boards with \(4\le D\le10\) | Allocations passing all frequency windows |
|---:|---:|---:|---:|---:|---:|
| 5 | 158 | 15 | 558 | 2 | 0 |
| 6 | 454 | 24 | 20,669 | 2,011 | 0 |
| 7 | 744 | 34 | 1,135,873 | 244,713 | 0 |

This closes all nonmatching diameter possibilities for this palette.

Replay with Node.js 18 or later, no inputs or packages:

    node verify_f16_seven_frequent_nonmatching_17.js
