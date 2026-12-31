# Rooted density determines isolation cost: critical blocks and sharp relative Turán thresholds

This paper gives a complete formula, up to constants depending only on the forbidden hypergraph, for the expected number of other edges that must be deleted to isolate one present edge from all forbidden copies. The formula works at every random-edge density, not only at the threshold.

At the critical relative Turán scale it yields an exact characterization: **bounded average isolation cost holds if and only if every edge of the forbidden template belongs to a maximum-density subgraph.** Such templates need not be globally balanced. Their maximal critical blocks form a canonical sparse-gluing structure with an exact polynomial-time recognition algorithm.

Four independently reviewed mathematical contributions:
1. All-density isolation-cost and existence probability formulas, with conditional typical growth where the cost diverges.
2. Canonical maximal balanced blocks, exact overlap constraints, and min-cut recognition and exponent computation.
3. Sharp relative Turán thresholds with a polynomial relative window for every critical-edge-covered template and for a larger class of rooted hyperedge extensions, including unbalanced forest attachments.
4. An exact local isolation-cost coupling to the rooted-block hitting problem, and a Poisson law with explicit mean when all maximal blocks are strictly balanced.

Source: [Lee–Lee–Seo arXiv:2612.48913v1](https://arxiv.org/abs/2612.48913v1), especially its quantitative thinning lemma and balanced-template sharp threshold. Schacht and Conlon–Gowers supply prior threshold-scale results; Spencer, Šileikis–Warnke and Ruciński–Vince provide adjacent rooted-extension/count methods; Picard and Goldberg supply classical maximum closure/min-cut.

The iff statement characterizes the *bounded-isolation hypothesis*, not necessity for sharp thresholds. We do not solve all unbalanced templates, claim an optimal window, or claim original homogeneous rooted Poisson-count theory. Both independent analytical reviews passed; exact finite structural diagnostics also passed. External priority and review remain provisional.

[Compiled manuscript (PDF)](paper.pdf)

Exact diagnostic scripts: [graphs](graph-checker.js), [hypergraphs](hypergraph-checker.js), [sampled three-uniform hypergraphs](three-uniform-checker.js).
