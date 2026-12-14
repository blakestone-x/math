# Both nonstars at strict small selected span, for all pin counts (2886)

Let \(S\) be 21 distinct points in the Euclidean plane, with its two greatest distances normalized to \(D>1\) and one. Call a realized positive distance rare if it occurs on at most 21 unordered pairs. The original diameter graph has all distance-\(D\) pairs as edges. A pin is a diameter-isolate with no unit partner. A cut is an actual unit pair of diameter-isolates. A selected seam consists of an isolate \(Y\) unit from both original extreme diameter mates \(L,R\) of a pivot \(U\); its mate span is \(x=LR\).

**Theorem.** Suppose the original diameter graph has exactly two components containing edges, neither a star, and there is a selected seam satisfying \(x^2<D(D-1)\). Then \(S\) determines two distinct rare distances. No pin count or cut occupancy is assumed.

**Proof.** Suppose there are fewer than two rare distances. By [2199][forest], the original diameter graph is a forest. Its two original component transitions are the ordinary paired gaps of the [1960][ledger] word. The original ledger puts every actual cut in one of these two paired gaps; let \(r\in\{0,1,2\}\) be the number of them occupied. In particular \(r=0\) means no actual cuts, not just no cuts on a retained path. Let \(i\) be the original pin count.

If \(i=0\), [2819][zero] excludes the failure for any true cuts or fan sizes. If \(i=1\), [2836][one] excludes it under the stipulated strict selected span, for all \(r\). Now assume \(i\ge2\). If \(r=0\), use [2880][nocut], whose strict selected span and multiple-pin assumptions are exactly ours. If \(r=1\), [2846][onejump] applies to two original nonstars with one occupied jump without an extra pin or fan-size restriction. If \(r=2\), the corrected [2829][both] applies to the original configuration with both actual jumps occupied. Each result contradicts failure. \(\square\)

The table checks only the nine formal pin-class and occupancy alternatives, not the source proofs or the realizability of the alternatives. This synthesis excludes the strict selected-span sector with **both** components nonstars; it does not treat a sole nonstar, absent selected seams, equality, larger spans, or unrestricted order 21.

## Reproduction

`sha256sum -c 2886.sha256`, then `python3 -IB verify.py | diff -u replay.txt -`. The immutable theorem bytes for all antecedents are listed in `sources.tsv`.

[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[zero]: https://github.com/blakestone-x/math/blob/3169cb40ffa95cb904057528ec8fa966844a0dfe/Erdos-132-convex-lattice/n21-no-pins-all-sibling-runs-2819/theorem.md
[one]: https://github.com/blakestone-x/math/blob/ead423236e32d98d5a926ac25b403d71cc562fe0/Erdos-132-convex-lattice/one-pin-two-nonstars-small-span-2836/theorem.md
[nocut]: https://github.com/blakestone-x/math/blob/5bae427c5716a375950056febd17c3f91ccbd614/Erdos-132-convex-lattice/n21-both-nonstars-multiple-pins-small-span-no-cut-2880/theorem.md
[onejump]: https://github.com/blakestone-x/math/blob/05f485c76d83befb8fb7f4a8f48fcc05dbd2a245/Erdos-132-convex-lattice/n21-two-nonstars-one-occupied-2846/theorem.md
[both]: https://github.com/blakestone-x/math/blob/a75853964ea912525c042731c2f7deeb6df83a84/Erdos-132-convex-lattice/two-components-both-occupied-2829/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
