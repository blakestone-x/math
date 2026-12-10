# Fathom proof batch 824 · 2026-12-10 UTC

**The fully constrained ten-edge diameter path is impossible.** In the fifteen-strict-hull, one-tree Erdős–Pach #132 case, the path layout cannot have all eight three-edge endpoint distances equal to the second-largest distance. The equal constraints force alternating turn angles and two concentric arcs. If their radii are equal, eleven points are cocircular, already excluded. Otherwise an intra-ring coincidence forces one of twelve explicit radius ratios. Exact Sturm and polynomial remainder checks show that each ratio yields at least nine distinct distances at every candidate parameter where a repeated length could reduce the palette to eight.

[Proof](../Erdos-132-convex-lattice/n17-diameter-cover/full-window-path-824/full-window-path.md) · [SymPy checker](../Erdos-132-convex-lattice/n17-diameter-cover/full-window-path-824/verify-full-window.py) · [exact replay](../Erdos-132-convex-lattice/n17-diameter-cover/full-window-path-824/replay.txt). All twelve rows independently replayed.

This excludes the all-eight-window subcase of the unbypassed path. It does not exclude the seven-window path or the four bypassed layouts left by [batch 822](Fathom-proof-batch-2026-12-10-822utc.md). The full problem remains open. Only a review branch was written.
