# Optimal order of the Sachs–Stiebitz multiplicity threshold

**Status:** independently internally audited theorem, with corrected prior attribution; priority provisional, not externally peer reviewed or Lean-verified.

For a vertex-transitive graph on (2^e) vertices with all adjacency eigenvalues simple, the least feasible maximum edge multiplicity is of order (2^{e/2}). The previous proposed threshold was of order (2^e); Zixuan He had already disproved that threshold, with a linear construction. We establish a matching-order lower bound and a square-root upper construction using a triangular Boolean permutation and exact Walsh transforms.

Using He's prior odd cyclic lifting/existence equivalence, the smallest odd factor of a connected simple vertex-transitive graph with (2^e m) vertices and exactly (2^e) simple adjacency eigenvalues is also of order (2^{e/2}), hence the minimum total graph order is of order (2^{3e/2}). Leading constants remain open.

**Priority:** [Zixuan He, WRS-P005020-v1 (December 10, 2026)](https://worldresearchstate.com/research/papers/WRS-P005020/v/1/) already disproves both 1982 conjectures, gives a max-six base seed, and proves the parity lift/existence equivalence. The earlier companion is an [independent rediscovery](../Sachs-Stiebitz-Two-Conjectures-Walsh-Lifting-20261224/README.md). The distinct contribution here is the matching-order asymptotic theorem. Direct full-paper comparison and broad literature searches have not located this exact stronger result; priority remains provisional.

- [Paper PDF](paper.pdf) · [Corrected LaTeX](paper.tex) · [Frozen independently audited source](frozen-audited.tex)
- [Mathematical audit 1](AUDIT-1.md) · [Mathematical audit 2 and prior gate](AUDIT-2.md) · [Attribution-only diff audit](ATTRIBUTION-AUDIT.md)
- Verify packet integrity with `sha256sum -c SHA256SUMS`.

The corrected manuscript changes attribution and bibliography only, not the mathematical proof. No external acceptance is claimed.
