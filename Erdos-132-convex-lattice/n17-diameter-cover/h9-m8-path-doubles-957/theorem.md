# At eight diameters the remaining nine-vertex path needs five or six double contacts

**Claim.** Suppose a 17-point Erdős–Pach #132 counterexample has nine strict hull vertices and exactly eight diameter pairs. Then its diameter graph is the path from [batch 955](https://github.com/blakestone-x/math/blob/8a3cfcb424a24b7022a21b2619aba93f697db620/notes/Fathom-proof-batch-2026-12-10-955utc.md), and exactly five or six of the eight nonextreme sites have two second-distance neighbors among the hull vertices. The cases with five and six double contacts are not excluded here.

Use the exact support and ordinal replay of 955 with path type 8, including the same all-eight-boundary, cyclic support and independence rules. For double count k = 0, 1, 2, 3, 7, 8 it leaves no marking; see `receipt.json`. For k = 4 it declares exactly one possible coupled tuple, hull second-mark mask 189 and hull third-mark mask 226 with the displayed support list. Because the primary driver quits a tuple at its first survivor, replay that tuple without successful short-circuit. Exactly one full upper-three-rank matrix remains, `k4.json`; this is an ordinal survivor, not a Euclidean realization.

## A two-rule hull certificate

Project that matrix onto the nine hull vertices. Its thirty-six distance entries have exact top ranks 6, 7, 8 where marked, and any rank 1 through 5 where written 5. We only need the following necessary conditions on a strict convex nonagon.

1. In each convex quadrilateral, the sum of its two diagonals strictly exceeds each sum of opposite sides (bound each side by the two segments through the diagonal intersection using the strict triangle inequality). Thus after sorting each pair of ranks, at least one diagonal rank exceeds the corresponding side rank. Intervals can be tightened by testing possibilities against the other entries' favorable bounds.
2. Oriented hull chords with the same rank have equal length. For each sign of an isometry taking the first ordered chord to the second, any two ordered triples with the same two known chord-to-vertex ranks and the matching side of the oriented chord force one point correspondence. Trilateration from two distinct anchors on the specified side is unique. All such correspondences for that sign must preserve pairwise distances and be injective. The sign of the side is read exactly from the hull cyclic order.

Applying both rules to fixed point and splitting the shortest remaining integer interval exhausts all possible completions. The Python checker visits 742 nodes with zero completed rank assignments. An independent JavaScript implementation of the same two rules also visited 742 nodes with no completion. No algebraic or numerical point fit is needed.

**Replay.** Run `python3 replay.py` from a checkout of this branch to recheck all listed contact counts, the full one-tuple expansion and the hull certificate. Run `python3 replay.py --expanded-only` to replay only the one-tuple case and hull certificate, or `python3 hull_ranks.py k4.json` for just the last check. Every budget failure in the primary checker is an error, not a proof.
