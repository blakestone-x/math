# Akbari–Oboudi Conjecture 1: complete bipartite edge-cover uniqueness

**Full candidate theorem; two independent internal cold audits passed.** For every p,q≥2, equality of the edge-cover polynomial of a finite simple graph with that of K_{p,q} implies its nonisolated graph is K_{p,q}, under the source convention of no isolated vertices. This closes the q>2p range of the final published Conjecture 1 (2013, [DOI](https://doi.org/10.1016/j.ejc.2012.05.005)). The prior q≤2p theorem is credited. The bipartite finishing mechanism identifies minimum degree from the leading deficit of one-sided edge covers; the p=2 case uses exact Tutte–Berge equality and local cover counts. No claim of external peer review or formalization of the full theorem.

[PDF](paper.pdf) · [LaTeX](paper.tex) · [audited source](audited.tex) · [audit 1](audit1.md) · [audit 2](audit2.md).

**Formal update:** actual Lean checks for the full bipartite finishing step and critical counting bounds are now in [formal](formal/README.md). The full arbitrary-graph structural reduction is not formalized.
