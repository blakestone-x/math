# Allred–Mudrock Conjecture 6: eventual enumerative chromatic choosability of clique joins

**Status:** candidate full resolution of the original unrestricted conjecture, passed two independent internal mathematical cold audits and director reconstruction. Not externally peer-reviewed or Lean-verified. Priority provisional.

For every finite simple graph G, there exists p₀(G) such that the ordinary chromatic function and list-color function of the join Kₚ ∨ G agree at **every positive color count**, for every p ≥ p₀(G). Thus the original conjecture's existence requirement is met without restricting the core graph, and an explicit (coarse) threshold is supplied.

- [Paper PDF](proof.pdf) · [Typeset source](proof.tex) · [Exact audited original](audited.tex)
- [Cold audit 1](audit-taranenko2.md) · [Cold audit 2](audit-taranenko3.md)
- [Original Conjecture 6, page 4](https://arxiv.org/abs/2505.05662)
- [Recent restricted results, Theorem 3](https://arxiv.org/abs/2611.28340)

The proof combines the prior list-trimming inequality (Lemma 25) with a new harmonic multiplicative gain for unequal clique lists and a random residual-palette estimate for identical clique lists. Ohba/Noel–Reed–Wu and Donner's eventual list-color equality are credited. Typesetting adds only a missing probability macro to the independently audited source.
