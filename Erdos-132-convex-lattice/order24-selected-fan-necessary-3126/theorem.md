# A selected diameter fan is necessary for a 24-point rare-distance counterexample (3126)

**Theorem.** Let \(S\) be 24 distinct planar sites. Suppose that fewer than two distinct distances occur on at most 24 original unordered pairs. Normalize the two largest distances to \(D>1\) and one. The original diameter graph is a forest and there exist an original diameter-isolate \(Y\), an active vertex \(U\), and two distinct original diameter mates \(L,R\) of \(U\) with \(YL=YR=1\). No such selection can lie internally on an eight-vertex diameter path with \(L,R\) as its path neighbors. If there is exactly one original edge-bearing diameter component, its retained path has six or seven vertices.

**Proof.** By [2199], a failure has at least three realized distances and an original diameter forest. Its diameter is rare, and every other length occurs on at least 25 original pairs. Write \(h\) for the edge-bearing component count and \(m\) for the original minimum. If \(h\ge2\), at most eleven distances occur, since twelve or more would require at least \(2+11\cdot25=277>\binom{24}2=276\) pairs, counting two diameter edges.

For \(h=1\), use the retained path description of [2265, §1][2265]. Only strictly intermediate true leaves of original diameter fans are suppressed. The original nonleaf spine remains intact, and at either end of a nontrivial spine a terminal leaf is retained because at most one original neighbor there is not a leaf and both extreme mates are kept. Thus the longest original path length equals the retained path's edge count (the conclusion is immediate for a single edge or star). If this count is at most four, [2244, assertion 2][2244] excludes failure; if it is at least five, [3054, §1][3054] supplies an actual selection without a minimum or palette assumption.

Suppose \(h\ge2\) and there is no actual selection. For \(h=2\), apply [3113] using the just-verified palette cap. For \(h=4\), [3107] applies without any cut or minimum condition. For the other counts write \(w=\sqrt{D^2-1/4}-\sqrt3/2\).

In the weak regime \(m\ge w\) with \(h\ge3\), [2434] applies whenever there is an actual isolate–isolate unit cut. Without cuts and with at most ten distances, use [2363] for \(h=3\), and [2771] for \(h\ge4\). Without cuts and with exactly eleven distances, use [2391] for \(h\ge4\). For \(h=3\) and eleven distances without cuts, use [2378] if no two bare edges are consecutive in the original rolling order; otherwise there are either exactly two bare edges and a multiedge tree, covered by [2393], or three bare edges, covered by [2183]. All these invocations cover the original order 24 and include equality in the weak minimum test.

In the strict regime \(m<w\), [3072] excludes \(h\ge5\). For \(h=3\), [3114] forces one original nonstar with nine or ten original active sites in total. The ten-active case is [3121]. At nine actives, a four-site nonstar with two stars is [2180]; a nonstar with six sites is impossible since both other components have at least two sites. The only remaining component sizes are five, two and two. A five-site nonstar tree is either a bare five-vertex path or the four-vertex path with an extra leaf at an internal vertex. With the other two components bare edges, the former is [3118], the latter [3125]. No selection-free alternative remains.

Finally [3103] excludes both a selected eight-path and a connected original diameter graph with a retained path on at least eight vertices at order 24, without an imposed palette. This establishes the two additional conclusions. All multiplicity counts refer to the original 24 sites. \(\square\)

This is a synthesis of public, scoped results. It does not treat all configurations with a selection, and does not settle the full 24-point case or unrestricted Erdős–Pach #132.

[2180]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/three-components-one-hinge-2180/theorem.md
[2183]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2244]: https://github.com/blakestone-x/math/blob/db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2363]: https://github.com/blakestone-x/math/blob/04c3c2877a2dc37889e67c35a705c70128ef33dd/Erdos-132-convex-lattice/ten-label-no-cut-three-and-few-edges-2363/theorem.md
[2378]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-length-weak-no-cut-forests-separated-single-edges-2378/theorem.md
[2391]: https://github.com/blakestone-x/math/blob/22144b2857b54a3453b49d3fcd01830919480780/Erdos-132-convex-lattice/eleven-length-weak-no-cut-forests-arbitrary-single-edge-runs-2391/theorem.md
[2393]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-length-three-diameter-components-two-single-edges-2393/theorem.md
[2434]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-label-weak-cuts-three-or-more-diameter-components-2434/theorem.md
[2771]: https://github.com/blakestone-x/math/blob/3af39790e378d427d92b831f41405bbadf8dd0a4/Erdos-132-convex-lattice/weak-no-cut-many-components-2771/theorem.md
[3054]: https://github.com/blakestone-x/math/blob/2f183159a2c7598284c3d441f597c1f4474eee47/Erdos-132-convex-lattice/eleven-label-long-connected-path-3054/theorem.md
[3072]: https://github.com/blakestone-x/math/blob/68fb7724cfce257525fe46db5bc952e389faee70/Erdos-132-convex-lattice/strict-seam-free-many-components-3072/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3107]: https://github.com/blakestone-x/math/blob/ab90961b71b64753d71ddfe3e2a63e11b249774b/Erdos-132-convex-lattice/order24-four-components-no-selected-seam-3107/theorem.md
[3113]: https://github.com/blakestone-x/math/blob/e1b623d1b65db5c8447f4ab2296f18d0eeec06a8/Erdos-132-convex-lattice/two-components-no-selected-seam-3113/theorem.md
[3118]: https://github.com/blakestone-x/math/blob/bed766b2c5a360bf063dca3b9b0bda91512a89db/Erdos-132-convex-lattice/order24-bare-five-path-closure-3118/theorem.md
[3121]: https://github.com/blakestone-x/math/blob/4ee0afad16be874c4186c8e600c8e8e15bbb02d5/Erdos-132-convex-lattice/order24-ten-active-three-components-3121/theorem.md
[3125]: https://github.com/blakestone-x/math/blob/66636bb81a8e1165c25d2a67e3cf38812aabfb0b/Erdos-132-convex-lattice/order24-decorated-five-tree-closure-3125/theorem.md
[3114]: https://github.com/blakestone-x/math/blob/4995f6296b80de7b554e1ff6409ebc4526c6d05c/Erdos-132-convex-lattice/order24-three-components-low-defect-3114/theorem.md
