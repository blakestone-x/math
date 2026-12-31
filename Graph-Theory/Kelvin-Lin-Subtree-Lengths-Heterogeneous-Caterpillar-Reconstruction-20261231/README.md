# Heterogeneous caterpillar core reconstruction
A partial resolution of Fangyuan Lin's [fixed-core Conjecture 4.4](https://arxiv.org/abs/2612.02091v1).

**Theorem.** For every known unit-edge caterpillar core with at least two terminal vertices adjacent to every spine hub, the full random subtree-length law determines the new-leaf attachment counts up to a core automorphism. The numbers of terminals at the hubs may vary arbitrarily. Hub attachment counts may be zero and all counts may repeat. The result covers fully mirror-symmetric heterogeneous profiles, such as (3,2,4,2,3).

**Method.** Mark a terminal at every range expansion in a nested terminal flag, then cancel unsaturated choices by alternating over tight extensions. This preserves the marked counts, producing an observable noisy endpoint-peeling experiment for all hubs, with a correction for their variable group sizes.

**Prior and scope.** Lin's Corollary 4.6, Theorem G.4, AFTD's December 5 noisy-word/terminal-flag lemmas, December 6 equal-group theorem, and December 19 tight-extension selector and unique-peripheral-group theorem are cited precisely. The equal-group case and peeling theorem are already prior results. This extends to arbitrary heterogeneous groups of sizes at least two, not to arbitrary caterpillars with zero or one terminal at a hub or arbitrary core trees. No full Conjecture 4.4 claim.

See manuscript.tex for the proof. Run `node checker.js` for small exact integer diagnostics of the marked cancellation.
