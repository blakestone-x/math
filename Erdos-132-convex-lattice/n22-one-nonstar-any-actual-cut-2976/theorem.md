# The original 22-point one-nonstar sector with an actual cut (2976)

Let $S$ be an arbitrary set of 22 distinct planar sites. Normalize its second-largest distinct distance to one and let $D>1$ be its diameter. A cut is an actual unit pair with neither end incident to a diameter. A distance is rare if it occurs on at most 22 unordered pairs.

**Theorem.** Suppose there is at least one cut and the diameter graph has two components containing edges, exactly one of which is a nonstar. Then $S$ determines two distinct rare distances. The star may consist of a single edge.

**Proof.** Work with the original 22-point set, not with its set of diameter endpoints or any deletion. By [1960, Theorem and §1], the graph on diameter endpoints is a forest. In its lifted diameter word, the ordinary jumps are exactly the separators of the edge-containing components. There are therefore two ordinary jumps per half-period. The same theorem assigns every cut to an occupied jump. Since there is at least one cut, the number of occupied jumps is either one or two. If one, apply [2968], which permits any number of actual cuts in that jump. If two, apply [2969]. Both results use original pair multiplicities and derive the necessary label counts internally. This exhausts the occupied-jump possibilities without dropping an isolate or assuming the shorter roster inherits any multiplicity. ∎

There is no extra palette, pin, or omitted-leaf condition. The no-cut exactly-one-nonstar sector, sectors with zero or two nonstar components, and unrestricted order 22 are not resolved by this theorem.

[1960, Theorem and §1]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2968]: https://github.com/blakestone-x/math/blob/f79267d7854c8253e0d01545663acc4081fedde1/Erdos-132-convex-lattice/n22-one-occupied-one-nonstar-2968/theorem.md
[2969]: https://github.com/blakestone-x/math/blob/a7833b51e5f9b13c46799ee88ffebdfbd539920e/Erdos-132-convex-lattice/n22-both-occupied-one-nonstar-2969/theorem.md
