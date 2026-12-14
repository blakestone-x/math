# The complete actual-cut case with at most two diameter components at 21 sites

**Theorem 2915.** Let \(S\) be 21 distinct points in the Euclidean plane. The original diameter graph joins each pair realizing the largest distance. Assume the graph has at most two components containing edges, and some pair of its original isolates realizes the second-largest distinct distance. Then \(S\) determines two distinct positive distances each occurring on at most 21 unordered pairs.

The cut is a pair of original points; normalization or describing a retained path does not remove any point or alter any distance count.

**Proof.** A diameter is realized, so there is at least one component containing edges. With one such component the theorem is the complete original connected actual-cut result [2763][connected]. Suppose there are exactly two.

Normalize the original second-largest length to one; the given pair of original diameter-isolates is an actual unit cut. By the [original cut ledger 1960, §1][cut], the two-component diameter word has exactly two ordinary component jumps per half-period: each such jump starts a new component in the original word, counting the seam. Every actual cut belongs to the paired gaps of an occupied jump. Thus there is either one occupied jump or two, whether or not more than one cut exists at a particular jump.

With two occupied jumps, apply [2829][two], which puts no restriction on fan sizes, number of pins or cut multiplicity. With one occupied jump suppose, to the contrary, there are fewer than two rare distances. By the necessary-roster theorem [2897][roster], the original graph then has one nonstar component whose extreme-mate reduction retains either five or six vertices, and there are at least two original pins (diameter-isolates without any unit partner). These are descriptions of the same set \(S\). The retained-six case contradicts [2903][six]. The retained-five case is precisely within [2908][five] (sole nonstar and at least two pins); that result makes no selected-span assumption, so equality and both strict sides are covered. Both cases contradict failure. \(\square\)

The newly joined two-component family needs no palette, fan, pin, or gap restriction beyond an actual cut. The statement does not cover the no-cut sector or configurations with three or more nontrivial diameter components. Unrestricted order 21 and the full Erdős–Pach conjecture are not resolved here. The synthesis itself is analytic; some pinned inputs use exact finite certificates and provide their own reproduction instructions.

[cut]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[two]: https://github.com/blakestone-x/math/blob/a75853964ea912525c042731c2f7deeb6df83a84/Erdos-132-convex-lattice/two-components-both-occupied-2829/theorem.md
[roster]: https://github.com/blakestone-x/math/blob/6e96fa5e687f76463a7d6c3a63ad413f2e9c1d42/Erdos-132-convex-lattice/matched-boundary-true-cut-budget-2897/theorem.md
[six]: https://github.com/blakestone-x/math/blob/e5e6a10d309a0e16ae7dc3f111ee36c1ceb42183/Erdos-132-convex-lattice/one-occupied-retained-six-2903/theorem.md
[five]: https://github.com/blakestone-x/math/blob/a4847bf45642db3f831458a30f124f78ac46b79f/Erdos-132-convex-lattice/one-occupied-p5-arm-2908/theorem.md
[connected]: https://github.com/blakestone-x/math/blob/d40dd50749719953b6e6e0693689b542e16849c4/Erdos-132-convex-lattice/connected-cut-n21-synthesis-2763/theorem.md
