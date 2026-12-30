# Lean core: the superroot depot-pair reduction

The formal module proves the exact equivalence between all original connected components containing a depot, with the component set injecting into Fin k, and the existence of at most k distinct selected depot slots making the graph augmented with a superroot connected. It also proves exact parity, support, capacity and cost preservation when edge multiplicities are capped at two, and degree parity when depot pairs are added.

The main theorem is `VRPRoot.superroot_reduction`. Euler tour extraction and the rank-compressed dynamic programming complexity theorem remain in the [mathematical manuscript](../../README.md).

With Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a:

```sh
LEAN_BIN=/path/to/lean bash build.sh
```

No Mathlib dependency. Independent source/import build passed 21 declarations and 42 matching axiom reports, standard axioms or fewer. [Root build log](root-build.log).
