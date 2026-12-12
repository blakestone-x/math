# Fathom proof batch 1201 (2026-12-12 UTC)

[Erdos #132, single-band threshold](../Erdos-132-convex-lattice/effective-single-band-1201/theorem.md).
For two rare distances, a sufficient cutoff is 10^320000. The second-largest distance forces the first two hull layers to contain more than two thirds of the sites; outside those layers, minimum-distance anchors take essentially the remaining third. This collapses the geometry to one band, bypassing the deep-vertex lemma and multi-band iteration. It does not close any outstanding small-size case, and it is not a practical finite-bridge cutoff.

Independent review: a second reader checked the pinned layer, chain, core and degree statements, the Vesztergombi bound for unrestricted planar sets and the numerical witness chain. The independent and root Python replays exactly matched the frozen arithmetic output. For another use of the same second-distance estimate on the first two layers, see Clemen, Dumitrescu and Liu, proof of Theorem 1.3, section 2.2 (https://arxiv.org/pdf/2505.04283#page=5). The new argument is classical, not Lean-verified.
