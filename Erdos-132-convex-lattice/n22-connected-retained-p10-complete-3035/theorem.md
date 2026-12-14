# The connected retained ten-path case at order 22 (3035)

**Theorem.** Let $S$ be a set of 22 distinct planar points. Suppose its original diameter graph has exactly one component containing an edge and that component is a tree. If the path retained by suppressing only strictly intermediate true leaves among original diameter mates has ten vertices, then two distinct positive realized distances each occur on at most 22 unordered pairs of original sites. No assumptions on the minimum, pins, cuts or original omitted leaves are imposed.

**Proof.** Normalize the second-largest distance to one. It exists since in the plane four points cannot be mutually equidistant: three displacement vectors based at one would have a positive-definite Gram matrix. If an original unit pair joins two original diameter-isolates, apply [3002] to the whole set. Otherwise, assume failure. The order-22 application of [3029] excludes the bare retained ten-path, and in the decorated case forces exactly one omitted true leaf and exactly one original pin. Here an original pin is a diameter-isolate with no unit partner. Apply the order-22 corollary of [3032] to the original set: it has a single diameter tree, retained order ten (at least eight), at most one original pin, and $21\le22\le10+15$. At order 22 that corollary has no separate ten-distance premise. It gives two distances each realized by at most 22 original pairs, contradicting failure. No multiplicity is counted on a retained subset. ∎

This synthesis completes one retained order in the single-tree case, not all configurations of 22 points or all orders of Erdős–Pach #132. It uses only the exact pinned public proofs.

Proof replay: `sha256sum -c 3035.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The latter checks the direct-pin table structure; the case proof is above.

[3002]: https://github.com/blakestone-x/math/blob/f5ff61ecff94d5886218f3e09004f7d7e39ca0b7/Erdos-132-convex-lattice/n22-any-actual-cut-3002/theorem.md
[3029]: https://github.com/blakestone-x/math/blob/1f9f6c861171671022c611f8028186d8a83f47e5/Erdos-132-convex-lattice/induced-single-tree-windows-3029/theorem.md
[3032]: https://github.com/blakestone-x/math/blob/5e7e1bc100aec75346bfb39f2694a596732dee57/Erdos-132-convex-lattice/connected-one-pin-matched-chord-3032/theorem.md
