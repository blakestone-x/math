# Erdős–Pach's two-rare-distance assertion at 23 and 24 points (3159)

**Theorem.** Let \(n\in\{23,24\}\). Every set \(S\) of \(n\) distinct points in the Euclidean plane realizes two distinct positive distances, each occurring on at most \(n\) unordered pairs of \(S\).

**Proof.** Suppose otherwise. By [2199], the original diameter graph is a forest and at least three positive distances are realized. Normalize the original second-largest distance to one. Scaling preserves all multiplicities, original diameter components and isolate identities. The largest realized distance supplies at least one edge, so there is at least one edge-bearing component.

If there are at least two edge-bearing components, [3138] contradicts failure at both orders. If there is exactly one, the original diameter graph is one tree apart from isolates. Apply the retained-order conclusions of [3115] at 23 points and [3126] at 24 points: suppressing only strictly intermediate true leaf mates as in those antecedents, the original tree retains either six or seven vertices in its path. Retained order six is covered by [3136], and retained order seven by [3141D]. In each case use the explicit corollary at these orders, with no imposed palette restriction. These cases exhaust the original forest. No deletion has been used to transfer any multiplicity or to change the original number of sites. \(\square\)

This proves the finite assertions at the two stated orders. It does not settle unrestricted Erdős–Pach #132 or the assertion at every larger order. The computational antecedents and their independent audits are part of the cited proof chain; this short synthesis is not a new computation or an external peer review.

[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[3115]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/order23-selected-fan-necessary-3115/theorem.md
[3126]: https://github.com/blakestone-x/math/blob/29ce0cf20e1935c32635079588756d35370dcae5/Erdos-132-convex-lattice/order24-selected-fan-necessary-3126/theorem.md
[3136]: https://github.com/blakestone-x/math/blob/3607729f1e6d57afb2cc3a8403487da30f3e1146/Erdos-132-convex-lattice/connected-six-full-rarity-3136/theorem.md
[3141D]: https://github.com/blakestone-x/math/blob/43a8d2dbbc817871d02ec5d3208349d7a8f5eef8/Erdos-132-convex-lattice/original-three-selected-seven-ledger-3141d/theorem.md
[3138]: https://github.com/blakestone-x/math/blob/2e6340a85137049d00275aee9b03f465d73df61a/Erdos-132-convex-lattice/multicomponent-23-24-rarity-3138/theorem.md
