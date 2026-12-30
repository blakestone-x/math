# Vertex Cover above structural guarantees

[Manuscript (PDF)](manuscript.pdf) · [TeX source](manuscript.tex)

For every fixed subgraph-closed graph class with balanced separators of order O(n^α), 0<α<1, the ordinary Vertex Cover problem parameterized above treewidth or treedepth admits a linear induced-vertex-and-edge kernel and a deterministic 2^{O((ℓ+1)^α)} polynomial-factor algorithm. No width certificate is supplied. The structural theorem is stronger: treedepth is O((vc+1)^α).

For every fixed bounded-expansion class, there is a positive class-dependent ε such that treedepth is at most (1−ε)vc+2 and pathwidth and treewidth are at most (1−ε)vc+1. This yields single-exponential fixed-parameter exact optimization in the actual optimum gap; it does not settle the target-budget gap problem on every bounded-expansion class.

The first theorem extends Kellerhals–Koana–Kunz, IPEC 2022, beyond the minor-free setting; the minor-free corollary itself also follows from the classical linear grid-minor theorem. The paper uses shallow-star neighborhood compression, an elimination-forest anchor lift and a dyadic separator argument.

[Verification and reproducible checks](VERIFICATION.md)
