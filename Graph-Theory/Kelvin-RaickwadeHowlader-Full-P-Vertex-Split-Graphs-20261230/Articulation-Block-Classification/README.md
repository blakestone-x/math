# Exact articulation and block decomposition of full P-vertex realizability

A graph has property (P) if it admits a nonsingular real symmetric graph matrix with zero-diagonal inverse. This companion establishes:

- **Exact articulation rule:** at a deleted vertex v, precisely one component is active in each matrix witness. Realizability holds iff one corresponding branch with v retained has P, and all other components have P without v.
- **Block ownership:** each cutvertex can be assigned to one incident block, and each induced block on its assigned vertices must have P. This gives a finite-table algorithm for fixed bounded block order.
- **Unbounded mixed-block class:** graphs whose blocks are cliques or have cyclomatic number ≤2 have P iff they admit a fractional perfect matching, equivalently a spanning disjoint edge/odd-cycle cover. In the bipartite subclass this is exactly a perfect matching. The global cycle rank need not be bounded.

Prior work is explicit: [Howlader et al. v1](https://arxiv.org/abs/2612.45455) Theorem 4.2 narrower two-branch case and Theorem 6.16 theta classification; [Schubr edition 2](https://research.luminaryoddities.org/LO-2026-0657/v/2/files/full_p_vertex_problem_two_independent_cycles_ed2.pdf) Lemma 5 already gives the arbitrary rank-one gluing sufficiency, Theorem 1 global cycle-rank≤2 classification; [Arunkumar–Samanta](https://arxiv.org/abs/2512.10590) clique property. All these are credited, together with the earlier cycle theorem. The new scope is the exact converse, ownership and unbounded mixed-class theorem. No unrestricted graph P classification or new split-graph result.

Two independent internal analytic reviews passed. Exact finite graph checks are described in VERIFICATION.md. No external peer review or absolute priority assertion.

[Compiled manuscript](manuscript.pdf).
