# Verification ledger

The [rank-uniform structural proof](rank-uniform-structural-reduction.md) identifies every mathematical ingredient and pins old source and replay paths. The [unrestricted proof](README.md) substitutes the [analytic high-girth theorem](../high-girth-marking-transfer/README.md) for the formerly conditional step H.

## Independently rerun for this manuscript

- [Small even constructive bases](base-replay-summary.txt): native C++ checker at its pinned revision, all prescribed ordinary orders and represented ranks 4, 6, 8, 10 and 12, for **304,758** legal seed/chain orbits with **zero** failures. Orders not tested by this finite base are treated analytically exactly as indicated in the base theorem.
- [Local transfers](port-replay-summary.txt): native two-port and three-port verifiers; Node marked-triangle, square, pentagon and hexagon verifiers. The four-side verifier has 186 rank-two rows and six bare rank-one rows. The proof instead gives a direct rank-two repair for the bare rows and the alternate rank-one lift. The zero-mark triangle is handled by the sterile same-rank absorption. The other scopes are exactly the port rows and endpoint-state counts reported there; they are not host graph enumerations.
- High-girth mixed transfer, canonical cactus accounting, short-shore bound and quarter-band inequalities were audited independently, including the child simplicity and bridgelessness, all nontrivial skeleton types, and the no-two-cut case. The primary cactus reference is [Mehlhorn, Neumann and Schmidt, Lemma 11](https://arxiv.org/pdf/1211.6553#page=16).
- The arbitrary-root audit checked the transformation to the forest **relaxation**, separator parity, loop-completed block ranks, lift from unit graphs, and the odd-rank square congruence. The old scalar base proofs for even ranks 2–12 are cited as published in the repository; the constructive bases, not a converse inferred from scalar values, were rerun above.

## Review status

This is an assembled proof manuscript with analytic reductions and finite exact certificates for fixed local interfaces and base cases. It does not require a census at every rank. It has been checked internally along separate structural and high-girth lines and is ready for independent external review. There is no claim of external refereeing or a Lean formalization. The equality family is due to the original authors.
