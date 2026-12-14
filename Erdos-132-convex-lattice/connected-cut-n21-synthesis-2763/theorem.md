# Two rare distances at 21 points with a connected diameter graph and a unit cut

**Theorem.** Let \(S\) be a set of exactly 21 distinct planar points. Its diameter graph puts an edge on each pair realizing its largest distance. Assume this graph has just one component containing edges. Assume at least one pair of diameter isolates realizes the second-largest distinct distance in \(S\). Then \(S\) realizes two distinct positive distances each occurring on at most 21 unordered pairs.

The unit-cut hypothesis is about the original second-largest **distinct** distance. The statement does not cover connected diameter graphs without such a cut, or disconnected active graphs. It synthesizes pinned internally audited analytic and exact-computational results; it is not external peer review or a formal verification.

**Proof.** Suppose otherwise. By [the forest reduction][forest] the nontrivial diameter component is a tree, hence its diameter length is rare. All other distances occur at least 22 times. If there are \(L\) realized positive distances, then \(1+22(L-1)\le210\), so \(L\le10\). If \(L\le9\), [the connected nine-distance theorem][nine] already gives the result with no cut or minimum-gap assumptions. Hence \(L=10\). Scale the second-largest distinct distance to one, so the assumed pair is an actual unit cut.

Use [the original half-period and fan description][ord]. Every strictly intermediate diameter mate of a pivot is an original leaf. Suppress these mates only in the description, never in pair counts. A nonleaf retains its two extreme mates: an extreme mate which is a leaf can be omitted only as a leaf at this particular pivot, and it is not intermediate there. The surviving graph is connected and has degree at most two, so it is a path on \(r\ge2\) vertices. Every omitted mate is attached to an interior pivot of that path. The original tree has graph diameter \(r-1\): the retained endpoints realize \(r-1\), a path from an omitted leaf at index \(j\in[1,r-2]\) to a retained point has length at most \(1+\max(j,r-1-j)\le r-1\), and two omitted leaves at indices \(j,k\) have distance \(2+|j-k|\le r-1\). If \(r=2\) there are no omitted mates. If \(r\le5\), [the small connected diameter theorem][small] applies to the original tree.

For \(r\ge6\) apply the checked proofs to the **original** 21-site, exact-ten, actual-cut cases:
- \(r=6\), bare: [2724][six2] Section 1 shows at least two selected seams in an original counterexample. [2724][six2] and [2720][six3] exclude respectively two and at least three. With omitted mates use [2729][six1] for one and [2733][sixmore] for at least two (its own ledger bounds them by three under failure).
- \(r=7\): use [2735][sevenbare] for bare and [2743][sevendec] with omitted mates.
- \(r=8\): use [2749][eight], which includes both kinds.
- \(r=9\): use [2754][ninecut], which includes both kinds.
- \(r\ge10\): [the analytic appendix of 2754][ninecut] excludes nine or more retained **edges** under these same assumptions; no chart cell is imported for this step.

All cases contradict failure. \(\square\)

The proof is the displayed exhaustive composition, with exact certificates and replay instructions linked at each computer-assisted input. It does not infer rarity on a subset or extrapolate a fixed-order checker.

[forest]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[ord]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[small]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[nine]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/connected-nine-labels-all-orders-2563/theorem.md
[six2]: https://github.com/blakestone-x/math/blob/c9c5c0d7e0fd4a586bb316deabd3a2a38eee8834/Erdos-132-convex-lattice/bare-p6-cut-two-selected-seams-2724/theorem.md
[six3]: https://github.com/blakestone-x/math/blob/8258beef217c57cadfe59caebcceb329e076ad2f/Erdos-132-convex-lattice/bare-p6-cut-three-selected-seams-2720/theorem.md
[six1]: https://github.com/blakestone-x/math/blob/f01859ecdb887ff89ea415b69c01d58930c34210/Erdos-132-convex-lattice/one-omitted-leaf-p6-cut-2729/theorem.md
[sixmore]: https://github.com/blakestone-x/math/blob/b633bf13edde9de9f2676d7559d3222e90693b94/Erdos-132-convex-lattice/multiple-omitted-leaves-p6-cut-2733/theorem.md
[sevenbare]: https://github.com/blakestone-x/math/blob/054925aaf510c773b38a375fa606c0d5c349e5a9/Erdos-132-convex-lattice/bare-p7-actual-cut-2735/theorem.md
[sevendec]: https://github.com/blakestone-x/math/blob/0bd105a26ccf9546cd7b42e04d772715486353fc/Erdos-132-convex-lattice/decorated-p7-cut-2743/theorem.md
[eight]: https://github.com/blakestone-x/math/blob/5bffe2306e33902b1a9415ce4dd96ac32eb930ec/Erdos-132-convex-lattice/retained-p8-actual-cut-2749/theorem.md
[ninecut]: https://github.com/blakestone-x/math/blob/ab084b38418c878a7c94a6466e53a802f47aa984/Erdos-132-convex-lattice/retained-p9-actual-cut-2754/theorem.md
