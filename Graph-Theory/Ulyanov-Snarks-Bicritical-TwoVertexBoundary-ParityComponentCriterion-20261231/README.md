# Bicritical snarks and prescribed four-group boundaries

[Four-page manuscript](manuscript.pdf) · [LaTeX](manuscript.tex) · [Exact diagnostic](check.cpp)

Ulyanov's 2025 [Problem 7.1](https://arxiv.org/abs/2511.02892) asks whether every bicritical snark admits every nonzero zero-sum boundary over both four-element groups.

- The reverse implication holds: for a class-2 cubic graph, bicriticality is exactly equivalent to admissibility of every boundary supported on two vertices, over either group.
- All arbitrary boundaries have an exact parity-subgraph characterization through component residue sums.
- On parity slices with at most two odd positions, admissibility is preserved by an explicit bijection between the two groups, even for arbitrarily large total support.
- The criterion can be checked by enumerating a binary cycle-space coset, reducing single-boundary exhaustive search to at most 2^(n/2+1) subgraphs for connected cubic graphs.

The forward conjecture for unrestricted supports remains open.
