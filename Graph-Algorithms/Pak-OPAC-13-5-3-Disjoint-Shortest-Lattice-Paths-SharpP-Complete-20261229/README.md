# Counting disjoint shortest lattice paths in five layers

**Result:** proposed complete affirmative answer to Igor Pak's OPAC 2024 §13.5(3), [author PDF](https://math.ucla.edu/~pak/papers/Polemic6-OPAC.pdf), p.48. Counting collections of pairwise vertex-disjoint shortest paths joining specified terminal pairs in the empty three-dimensional integer lattice, with unary coordinate input, is #P-complete under polynomial-time Turing reductions.

**Why it matters:** the problem remains computationally difficult even when all terminals occupy only five consecutive z-levels, every terminal is distinct, and all pairs have nonnegative coordinate displacement. The proof gives an exact counting bridge between planar bipartite independent sets and empty-lattice routing. It uses a parsimonious reduction with two routes per graph vertex; forced unit paths are genuinely part of the input, not extra obstacles. Two main routes intersect exactly when both are selected and their represented graph vertices are adjacent.

**Prior work:** Vadhan (SIAM J. Comput. 31(2), 2001) supplies planar bipartite independent-set #P-completeness; de Fraysseix–Ossona de Mendez–Pach (DCG 13, 1995) supply constructive orthogonal contact representations. Their theorems are explicitly credited.

**Scope:** no parsimonious #SAT-hardness, binary-coordinate membership, two-dimensional or edge-disjoint-only theorem, decision-existence hardness, or optimal minimum number of layers is claimed. Independent internal cold audits passed; external review and priority remain provisional.
[Four-page manuscript PDF](manuscript.pdf) · [LaTeX](manuscript.tex). SHA-256 `9d10f3a1197d8f9510dba01654a6fcca39b4e5042d15b348891613fe36a18ac9`.


[Actual Lean five-layer path-counting bijection](Lean-Actual-Five-Layer-Counting-Bijection/README.md): 170 declarations/340 reports; fully formal combinatorial reduction with literal paths and exact count, prior graph representation and #P inference remain prose.
